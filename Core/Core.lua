-------------------------------------------------------------------------------
-- BigWigs API
-- @module BigWigs
-- @alias core

local core, plugins, bossPrototype, pluginPrototype
do
	local _, tbl =...
	core = tbl.core
	plugins = tbl.plugins
	bossPrototype = tbl.bossPrototype
	pluginPrototype = tbl.pluginPrototype

	core.name = "BigWigs"
end

local CL = BigWigsAPI:GetLocale("BigWigs: Common")
local loader = BigWigsLoader
core.SendMessage = loader.SendMessage

local mod, bosses = {}, {}
local coreEnabled = false

-- Try to grab unhooked copies of critical loading funcs (hooked by some crappy addons)
local GetBestMapForUnit = loader.GetBestMapForUnit
local GetInstanceInfo = loader.GetInstanceInfo
local UnitGUID = loader.UnitGUID
local UnitIsDeadOrGhost = loader.UnitIsDeadOrGhost

-- Upvalues
local next, type, error, setmetatable = next, type, error, setmetatable

-------------------------------------------------------------------------------
-- Event handling
--

do
	local noEvent = "Module %q tried to register/unregister an event without specifying which event."
	local noFunc = "Module %q tried to register event %q to the function %q which doesn't exist in the module."
	local curEvent = "Module %q tried to register event %q to the function %q but the event is in the middle of dispatching."

	local eventMap = {}
	local bwUtilityFrame = CreateFrame("Frame")
	local currentEvent = nil
	bwUtilityFrame:SetScript("OnEvent", function(_, event, ...)
		currentEvent = event
		for k,v in next, eventMap[event] do
			if type(v) == "function" then
				v(event, ...)
			else
				k[v](k, event, ...)
			end
		end
		currentEvent = nil
	end)

	function core:RegisterEvent(event, func)
		if type(event) ~= "string" then error((noEvent):format(self.moduleName)) end
		local functionType = type(func)
		if (not func and not self[event]) or (functionType == "string" and not self[func]) then error((noFunc):format(self.moduleName or "?", event, func or event)) end
		if not eventMap[event] then eventMap[event] = {} end

		if eventMap[event][self] then -- Event is already registered to this specific module, just change the assigned function
			eventMap[event][self] = func or event
		else -- Event has not been previously registered to this specific module
			if event == currentEvent then
				core:Error(curEvent:format(self.moduleName or "?", event, functionType == "function" and "<local func>" or func or event))
			end
			eventMap[event][self] = func or event
			bwUtilityFrame:RegisterEvent(event)
		end
	end
	function core:UnregisterEvent(event)
		if type(event) ~= "string" then error((noEvent):format(self.moduleName)) end
		if not eventMap[event] then return end
		eventMap[event][self] = nil
		if not next(eventMap[event]) then
			bwUtilityFrame:UnregisterEvent(event)
			eventMap[event] = nil
		end
	end

	local function UnregisterAllEvents(_, module)
		for k,v in next, eventMap do
			for j in next, v do
				if j == module then
					module:UnregisterEvent(k)
				end
			end
		end
	end
	loader.RegisterMessage(mod, "BigWigs_OnBossDisable", UnregisterAllEvents)
	loader.RegisterMessage(mod, "BigWigs_OnBossWipe", UnregisterAllEvents)
	loader.RegisterMessage(mod, "BigWigs_OnPluginDisable", UnregisterAllEvents)
end

-------------------------------------------------------------------------------
-- Initialization
--

local initModules = {}
do
	local function InitializeModules()
		local count = #initModules
		if count > 0 then
			for i = 1, count do
				initModules[i]:Initialize()
			end
			initModules = {}
		end
	end

	local addonName = ...
	function mod:ADDON_LOADED(_, name)
		if name ~= addonName then return end

		loader.InitializeDB()
		mod.ADDON_LOADED = InitializeModules
		InitializeModules()
	end
	core.RegisterEvent(mod, "ADDON_LOADED")
end

-- Sirus/Events.lua owns encounter selection and zone cleanup.
function core:Enable()
	if coreEnabled then return end
	coreEnabled = true
	for i = 1, #plugins do plugins[i]:Enable() end
	core:SendMessage("BigWigs_CoreEnabled")
end

function core:IsEnabled()
	return coreEnabled
end

function core:Print(msg, isLittleWigs)
	if isLittleWigs then
		print("|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_party:0:0|t|cFF33FF99LittleWigs|r: |cffffff00"..msg.."|r")
	else
		print("|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t|cFF33FF99BigWigs|r: |cffffff00"..msg.."|r")
	end
end

function core:Error(msg, noPrint, isLittleWigs)
	if not noPrint then
		core:Print(msg, isLittleWigs)
	end
	geterrorhandler()((isLittleWigs and "LittleWigs: " or "BigWigs: ").. msg)
end

-------------------------------------------------------------------------------
-- Module handling
--

do
	local bossesPendingInit, pluginsPendingInit = {}, {}

	do
		local bossAlreadyRegistered = "%q already exists as a boss module in BigWigs, but something is trying to register it again."
		local errorJournalIdInvalid = "%q is using the invalid journal id of %q."
		local bossMeta = { __index = bossPrototype, __metatable = false }
		local EJ_GetEncounterInfo = (loader.isCata or loader.isMists) and function(key)
			return EJ_GetEncounterInfo(key) or BigWigsAPI:GetLocale("BigWigs: Encounters")[key]
		end or loader.isRetail and EJ_GetEncounterInfo or function(key)
			return BigWigsAPI:GetLocale("BigWigs: Encounters")[key]
		end
		function core:NewBoss(moduleName, zoneId, journalId)
			if bosses[moduleName] or bossesPendingInit[moduleName] then
				core:Error(bossAlreadyRegistered:format(moduleName))
			else
				local m = setmetatable({
					name = "BigWigs_Bosses_"..moduleName, -- XXX AceAddon/AceDB backwards compat
					moduleName = moduleName,
					enableMobs = {},

					-- Embed callback handler
					RegisterMessage = loader.RegisterMessage,
					UnregisterMessage = loader.UnregisterMessage,
					SendMessage = loader.SendMessage,

					-- Embed event handler
					RegisterEvent = core.RegisterEvent,
					UnregisterEvent = core.UnregisterEvent,
				}, bossMeta)
				initModules[#initModules+1] = m
				bossesPendingInit[moduleName] = m

				if journalId then
					local name = EJ_GetEncounterInfo(journalId)
					if name or journalId < 0 then
						m.journalId = journalId
						m.displayName = name or moduleName
					else
						m.displayName = moduleName
						core:Print(errorJournalIdInvalid:format(moduleName, journalId))
					end
				else
					m.displayName = moduleName
				end

				if type(zoneId) == "table" or zoneId > 0 then
					m.instanceId = zoneId
				else
					m.mapId = -zoneId
				end
				return m, CL
			end
		end
	end

	do
		local pluginAlreadyRegistered = "%q already exists as a plugin in BigWigs, but something is trying to register it again."
		local L = BigWigsAPI:GetLocale("BigWigs")
		local pluginMeta = { __index = pluginPrototype, __metatable = false }
		function core:NewPlugin(moduleName, globalFuncs)
			if plugins[moduleName] or pluginsPendingInit[moduleName] then
				core:Error(pluginAlreadyRegistered:format(moduleName))
			else
				local m = setmetatable({
					name = "BigWigs_Plugins_"..moduleName, -- XXX AceAddon/AceDB backwards compat
					moduleName = moduleName,
					globalFuncs = globalFuncs or {"db"},

					-- Embed callback handler
					RegisterMessage = loader.RegisterMessage,
					UnregisterMessage = loader.UnregisterMessage,
					SendMessage = loader.SendMessage,

					-- Embed event handler
					RegisterEvent = core.RegisterEvent,
					UnregisterEvent = core.UnregisterEvent,
				}, pluginMeta)
				initModules[#initModules+1] = m
				pluginsPendingInit[moduleName] = m

				return m, L
			end
		end
	end

	do
		local moduleOptions
		do
			local C_EncounterJournal_GetSectionInfo = (loader.isCata or loader.isMists) and function(key)
				return C_EncounterJournal.GetSectionInfo(key) or BigWigsAPI:GetLocale("BigWigs: Encounter Info")[key]
			end or loader.isRetail and C_EncounterJournal.GetSectionInfo or function(key)
				return BigWigsAPI:GetLocale("BigWigs: Encounter Info")[key]
			end
			local C = core.C -- Set from Constants.lua
			local standardFlag = C.BAR + C.CASTBAR + C.ICON + C.SOUND
				+ (loader.db.profile.bossModMessagesDisabled and 0 or C.MESSAGE)
				+ (loader.db.profile.bossModNameplatesDisabled and 0 or C.NAMEPLATE)
				+ (loader.db.profile.bossModVoiceDisabled and 0 or C.VOICE)
				+ C.SAY + C.SAY_COUNTDOWN + C.PROXIMITY
				+ C.FLASH + C.ALTPOWER + C.INFOBOX
			local defaultToggles = setmetatable({
				berserk = C.BAR + C.MESSAGE + C.SOUND,
				proximity = C.PROXIMITY,
				altpower = C.ALTPOWER,
				infobox = C.INFOBOX,
			}, {__index = function()
				return standardFlag
			end})
			function moduleOptions(module)
				if module.GetOptions then
					local toggles, headers, notes = module:GetOptions(CL) -- XXX stop passing CL at some point
					if toggles then module.toggleOptions = toggles end
					if headers then module.optionHeaders = headers end
					if notes then module.notes = notes end
					module.GetOptions = nil
				end

				if module.optionHeaders then
					for k, v in next, module.optionHeaders do
						if type(v) == "string" then
							if CL[v] then
								module.optionHeaders[k] = CL[v]
							end
						elseif type(v) == "number" then
							if v > 0 then
								local n = loader.GetSpellName(v)
								if not n then core:Error(("Invalid spell ID %d in the optionHeaders for module %s."):format(v, module.name)) end
								module.optionHeaders[k] = n or v
							else
								local tbl = C_EncounterJournal_GetSectionInfo(-v)
								if not tbl then core:Error(("Invalid journal ID (-)%d in the optionHeaders for module %s."):format(-v, module.name)) end
								module.optionHeaders[k] = tbl and tbl.title or v
							end
						end
					end
				end

				local toggleDefaults, renames = {}, {}
				if module.toggleOptions then
					module.toggleDefaults = toggleDefaults
					for _, v in next, module.toggleOptions do
						local bitflags = 0
						local disabled = false
						local t = type(v)
						if t == "table" then
							for i = 2, #v do
								local flagName = v[i]
								if flagName == "NAMEPLATE" and loader.db.profile.bossModNameplatesDisabled then
									bitflags = bitflags -- Don't add the NAMEPLATE flag
								elseif C[flagName] then
									bitflags = bitflags + C[flagName]
								elseif flagName == "OFF" then
									disabled = true
									break
								else
									error(("%q tried to register '%q' as a bitflag for toggleoption '%q'"):format(module.moduleName, flagName, v[1]))
								end
							end
							v = v[1]
							t = type(v)
						end
						-- mix in default toggles for keys we know
						-- this allows for mod.toggleOptions = {{1234, "bar", "message"}}
						-- while option keys don't usually specify common features such as bar or message
						for _, b in next, C do
							if bit.band(defaultToggles[v], b) == b and bit.band(bitflags, b) ~= b then
								bitflags = bitflags + b
							end
						end
						if disabled then
							if not module.toggleDisabled then
								module.toggleDisabled = {}
							end
							module.toggleDisabled[v] = bitflags
							bitflags = 0
						end
						if t == "string" then
							local custom = v:match("^custom_(o[nf]f?)_.*")
							if custom then
								toggleDefaults[v] = custom == "on" and true or false
							elseif v:find("custom_select", nil, true) then
								toggleDefaults[v] = 1
							else
								toggleDefaults[v] = bitflags
							end
						elseif t == "number" then
							if v > 0 then
								local n = loader.GetSpellName(v)
								if not n then core:Error(("Invalid spell ID %d in the toggleOptions for module %s."):format(v, module.name)) end
								toggleDefaults[v] = bitflags
							else
								local tbl = C_EncounterJournal_GetSectionInfo(-v)
								if not tbl then core:Error(("Invalid journal ID (-)%d in the toggleOptions for module %s."):format(-v, module.name)) end
								toggleDefaults[v] = bitflags
							end
						end
					end

					-- Set up renames storage DB
					if module:HasRenames() then
						for optionKey in next, toggleDefaults do
							if module:IsRenameAvailable(optionKey) then
								renames[optionKey] = {}
								for i = 1, module:GetRenameCount(optionKey) do
									renames[optionKey][i] = module:GetRenameDefault(optionKey, i)
								end
							end
						end
					end
				end

				-- Set up aura data storage DB
				local auras = {}
				if module:HasAuraData() then
					local count = module:GetAuraCount()
					for i = 1, count do
						local spellID = module:GetAuraPrimarySpellIDByIndex(i)
						auras[spellID] = {}
					end
				end

				module.db = loader.db:RegisterNamespace(module.name, { profile = {renames = renames, toggles = toggleDefaults, auras = auras} })

				-- Option validation
				for tableName, storageTable in next, module.db.profile do
					if tableName ~= "renames" and tableName ~= "toggles" and tableName ~= "auras" then
						module.db.profile[tableName] = nil
					elseif type(storageTable) ~= "table" then
						module.db:ResetProfile() -- Panic reset
						break
					end
				end
				-- Option validation for renames
				for renamesKey, renamesTable in next, module.db.profile.renames do
					if not module:IsRenameAvailable(renamesKey) then
						module.db.profile.renames[renamesKey] = nil
					elseif type(renamesTable) ~= "table" or #renamesTable ~= module:GetRenameCount(renamesKey) then
						module.db.profile.renames[renamesKey] = {}
						for renameCount = 1, module:GetRenameCount(renamesKey) do
							module.db.profile.renames[renamesKey][renameCount] = module:GetRenameDefault(renamesKey, renameCount)
						end
					else
						for entryCount = 1, #renamesTable do
							local renameType = type(renamesTable[entryCount])
							if renameType ~= "string" and renameType ~= "number" then
								module.db.profile.renames[renamesKey] = {}
								for renameCount = 1, module:GetRenameCount(renamesKey) do
									module.db.profile.renames[renamesKey][renameCount] = module:GetRenameDefault(renamesKey, renameCount)
								end
								break
							end
						end
					end
				end
				-- Option validation for toggles
				for toggleName, toggleValue in next, module.db.profile.toggles do
					local defaultType = type(module.toggleDefaults[toggleName])
					if defaultType == "nil" then
						module.db.profile.toggles[toggleName] = nil
					elseif type(toggleValue) ~= defaultType then
						module.db.profile.toggles[toggleName] = module.toggleDefaults[toggleName]
					end
				end
				-- Option validation for auras
				for auraSpellID, auraTable in next, module.db.profile.auras do
					if not module:IsAuraDataAvailable(auraSpellID) or module:GetAuraPrimarySpellIDBySpellID(auraSpellID) ~= auraSpellID then
						module.db.profile.auras[auraSpellID] = nil
					elseif type(auraTable) ~= "table" then
						module.db.profile.auras[auraSpellID] = {}
					else
						for auraDataTableName, auraDataTableValue in next, auraTable do
							if auraDataTableName ~= "soundOnApplied" and auraDataTableName ~= "soundOnAppliedDose" and auraDataTableName ~= "soundOnRemoved" then
								module.db.profile.auras[auraSpellID][auraDataTableName] = nil
							elseif auraDataTableName == "soundOnApplied" and type(auraDataTableValue) ~= "string" then
								module.db.profile.auras[auraSpellID].soundOnApplied = nil
							elseif auraDataTableName == "soundOnAppliedDose" and type(auraDataTableValue) ~= "string" then
								module.db.profile.auras[auraSpellID].soundOnAppliedDose = nil
							elseif auraDataTableName == "soundOnRemoved" and type(auraDataTableValue) ~= "string" then
								module.db.profile.auras[auraSpellID].soundOnRemoved = nil
							end
						end
					end
				end

				module.SetupOptions = nil
			end
		end

		function core:RegisterBossModule(moduleName)
			local module = bossesPendingInit[moduleName]
			if not module then
				core:Error(("RegisterBossModule failed, no boss module named '%s' is ready to be registered."):format(tostring(moduleName)))
			else
				bossesPendingInit[moduleName] = nil
				bosses[moduleName] = module
				if module._enableMobsTemp then
					module.enableMobs = module._enableMobsTemp
				end
				module._enableMobsTemp = nil
				module.SetupOptions = moduleOptions
				module:SetupOptions()

				-- Call the module's OnRegister (which is our OnInitialize replacement)
				if type(module.OnRegister) == "function" then
					module:OnRegister()
					module.OnRegister = nil
				end

				local _, _, _, _, _, _, _, currentInstanceID = GetInstanceInfo()
				core:SendMessage("BigWigs_BossModuleRegistered", module, currentInstanceID)

				-- For repo users, a boss module can register prior to the core enabling, and trying to register sounds before the core/plugins is enabled would error
				-- Since we need to run this same code on core enabled, we don't need to run it here unless the code is already enabled
				if coreEnabled and loader.isModern then
					if module:IsZoneID(currentInstanceID) then
						-- Automatically enable modules if we're in the relevant zone at module registration
						if module:IsTrashModule() or module:IsEnabledOnInstanceEntry() then
							module:Enable()
						end
					end
				end
			end
		end
	end

	function core:AddColors(moduleName, options)
		local module = bosses[moduleName] or bossesPendingInit[moduleName]
		if not module then
			-- Can't do errors as some modules purposely don't load for alliance/horde but will still be in !Options
			--core:Error(("AddColors: Invalid module %q."):format(moduleName))
			return
		end
		module.colorOptions = options
	end

	function core:AddSounds(moduleName, options)
		local module = bosses[moduleName] or bossesPendingInit[moduleName]
		if not module then
			-- Can't do errors as some modules purposely don't load for alliance/horde but will still be in !Options
			--core:Error(("AddSounds: Invalid module %q."):format(moduleName))
			return
		end
		module.soundOptions = options
	end

	do
		local currentLocale = GetLocale()
		if currentLocale == "enGB" then currentLocale = "enUS" end
		function core:NewBossLocale(moduleName, locale)
			local module = bosses[moduleName] or bossesPendingInit[moduleName]
			if module and currentLocale == locale then
				return module:GetLocale()
			end
		end
	end

	function core:RegisterPlugin(moduleName)
		local module = pluginsPendingInit[moduleName]
		if not module then
			core:Error(("RegisterPlugin failed, no plugin named '%s' is ready to be registered."):format(tostring(moduleName)))
		else
			pluginsPendingInit[moduleName] = nil
			plugins[#plugins+1] = module
			plugins[moduleName] = module
			local defaultDB, defaultGlobalDB = nil, nil
			if type(module.defaultDB) == "table" then
				defaultDB = module.defaultDB
			end
			if type(module.defaultGlobalDB) == "table" then
				defaultGlobalDB = module.defaultGlobalDB
			end
			if defaultDB or defaultGlobalDB then
				module.db = loader.db:RegisterNamespace(module.name, {profile = defaultDB, global = defaultGlobalDB})
			end

			-- Call the module's OnRegister (which is our OnInitialize replacement)
			if type(module.OnRegister) == "function" then
				module:OnRegister()
				module.OnRegister = nil
			end

			if coreEnabled then
				module:Enable() -- Support LoD plugins that load after we're enabled (e.g. zone based)
			end

			core:SendMessage("BigWigs_PluginOptionsReady", module.moduleName, module.pluginOptions, module.subPanelOptions)
		end
	end
end

function core:IterateBossModules()
	return next, bosses
end

function core:GetBossModule(moduleName, silent)
	if not silent and not bosses[moduleName] then
		error(("No boss module named '%s' found."):format(moduleName))
	else
		return bosses[moduleName]
	end
end

function core:GetBossModulesForInstanceID(instanceID)
	local tbl = {}
	for _, module in next, bosses do
		if module:IsZoneID(instanceID) then
			tbl[#tbl+1] = module
		end
	end
	if tbl[1] then
		return tbl
	end
end

function core:GetPluginOptions()
	local tbl = {}
	for i = 1, #plugins do
		local module = plugins[i]
		tbl[module.moduleName] = {module.pluginOptions, module.subPanelOptions}
	end
	return tbl
end

function core:GetPlugin(moduleName, silent)
	if not plugins[moduleName] then
		if not silent then
			error(("No plugin named '%s' found."):format(moduleName))
		else
			return
		end
	else
		local moduleTbl = {}
		for i = 1, #plugins[moduleName].globalFuncs do
			local entry = plugins[moduleName].globalFuncs[i]
			moduleTbl[entry] = plugins[moduleName][entry]
		end
		return moduleTbl
	end
end

-------------------------------------------------------------------------------
-- Global
--

BigWigs = setmetatable({}, { __index = core, __newindex = function() end, __metatable = false })
