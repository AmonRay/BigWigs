-- Sirus Reborn runs the current BigWigs API in two single-folder addons.
local _, ns = ...
local mod, public = {}, ns.compat
ns.loaderPublic, ns.loaderPrivate = public, mod
ns.version, ns.versionHash, ns.guildVersion = 434, "f4d172ee6-sirus-reborn", 0
public.isClassic, public.isMists, public.season = true, true, 0
public.littlewigsVersion = "sirus-reborn"
public.zoneTbl = {}
public.Print = function(msg) print("|cff33ff99BigWigs|r "..msg) end
function public:IsLittleWigsZone(id) return public.zoneTbl[id] == "LittleWigs" end
function ns.LoadAndEnableCore() BigWigs:Enable() end
ns.LoadCoreAndOptions = ns.LoadAndEnableCore
local CTimerAfter = public.CTimerAfter

-- Callback handler
--

do
	local callbackMap = {}
	local currentEvent = nil
	function public:RegisterMessage(event, func)
		if self == BigWigsLoader then
			error(".RegisterMessage(addon, message, function) attempted to register a function to BigWigsLoader, you might be using : instead of . to register the callback.")
		end

		if type(event) ~= "string" then
			error(":RegisterMessage(message, function) attempted to register invalid message, must be a string!")
		end

		local funcType = type(func)
		if funcType == "string" then
			if not self[func] then error((":RegisterMessage(message, function) attempted to register the function '%s' but it doesn't exist!"):format(func)) end
		elseif funcType == "nil" then
			if not self[event] then error((":RegisterMessage(message, function) attempted to register the function '%s' but it doesn't exist!"):format(event)) end
		elseif funcType ~= "function" then
			error(":RegisterMessage(message, function) attempted to register an invalid function!")
		end

		if not callbackMap[event] then callbackMap[event] = {} end
		if callbackMap[event][self] or event ~= currentEvent then -- Event is already registered to this specific module, just change the assigned function
			callbackMap[event][self] = func or event
		else -- Event has not been previously registered to this specific module and the same event is currently in the middle of dispatching
			CTimerAfter(0, function() callbackMap[event][self] = func or event end)
		end
	end
	function public:UnregisterMessage(event)
		if self == BigWigsLoader then
			error(".UnregisterMessage(addon, message, function) attempted to unregister a function from BigWigsLoader, you might be using : instead of . to register the callback.")
		end

		if type(event) ~= "string" then error(":UnregisterMessage(message) attempted to unregister an invalid message, must be a string!") end
		if not callbackMap[event] then return end
		callbackMap[event][self] = nil
		if not next(callbackMap[event]) then
			callbackMap[event] = nil
		end
	end

	local securecallfunction = public.Call
	function public:SendMessage(event, ...)
		if callbackMap[event] then
			for k,v in next, callbackMap[event] do
				currentEvent = event
				if type(v) == "function" then
					securecallfunction(v, event, ...)
				else
					securecallfunction(k[v], k, event, ...)
				end
			end
			currentEvent = nil
		end
	end

	local function UnregisterAllMessages(_, module)
		for k,v in next, callbackMap do
			for j in next, v do
				if j == module then
					public.UnregisterMessage(module, k)
				end
			end
		end
	end
	public.RegisterMessage(mod, "BigWigs_OnBossDisable", UnregisterAllMessages)
	public.RegisterMessage(mod, "BigWigs_OnBossWipe", UnregisterAllMessages)
	public.RegisterMessage(mod, "BigWigs_OnPluginDisable", UnregisterAllMessages)
end

-----------------------------------------------------------------------

-- Saved variables are restored by the client immediately before ADDON_LOADED.
public.db = {profile = {}}
function public.InitializeDB()
	local db = LibStub("AceDB-3.0"):New("BigWigs3DB", {profile = {roleFilter = true, sound = true, flash = true, raidicon = true}}, true)
	public.db = db
	local function changed() public:SendMessage("BigWigs_ProfileUpdate") end
	db.RegisterCallback(mod, "OnProfileChanged", changed)
	db.RegisterCallback(mod, "OnProfileCopied", changed)
	db.RegisterCallback(mod, "OnProfileReset", changed)
end
BigWigsLoader = setmetatable({}, { __index = public, __newindex = function() end, __metatable = false })
