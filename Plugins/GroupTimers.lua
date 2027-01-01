-- Reborn has no Blizzard countdown service. Use DBM_For_Sirus group
-- prefixes for timed commands. Dispatch locally once, ignoring self echoes.
local _, ns = ...
local C = ns.compat
local codes = {Pull="DBMv4-PT", Break="DBMv4-BT", CBar="DBMv4-Pizza"}
local names = {}
for key, tag in pairs(codes) do names[tag] = key end

local function allowed(key, unit)
	if not IsInGroup() then return unit == "player" end
	if UnitIsGroupLeader(unit) or UnitIsGroupAssistant(unit) then return true end
	if key == "Pull" and not IsInRaid() then
		return not (LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE))
			or UnitGroupRolesAssigned(unit) == "TANK"
	end
	return false
end

local function valid(key, seconds, label)
	if not seconds or seconds ~= math.floor(seconds) or seconds < 0 or seconds > 86400 then return end
	if key == "CBar" then
		return label and #label <= 180 and label:find("%S") and not label:find("[|%c]")
	end
	if key == "Break" then return seconds == 0 or seconds >= 60 and seconds <= 3600 end
	return key == "Pull"
end

local function deliver(key, seconds, label, sender)
	if key == "Pull" then
		BigWigs:SendMessage(seconds == 0 and "Blizz_StopCountdown" or "Blizz_StartCountdown", sender, seconds)
	elseif key == "Break" then
		BigWigs:SendMessage("BigWigs_PluginComm", key, seconds, sender)
	else
		BigWigs:SendMessage("BigWigs_PluginComm", key, seconds.." "..label, sender)
	end
end

function C.SendGroupTimer(key, seconds, label)
	local L = BigWigsAPI:GetLocale("BigWigs")
	if not valid(key, seconds, label) then BigWigs:Print(L.wrongTime) return end
	if not allowed(key, "player") then BigWigs:Print(L.requiresLeadOrAssist) return end
	if key ~= "CBar" and seconds > 0 and C.IsEncounterInProgress() then BigWigs:Print(L.encounterRestricted) return end
	deliver(key, seconds, label, UnitName("player"))
	if IsInGroup() then
		local channel = IsInRaid() and "RAID" or "PARTY"
		if LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then channel = "INSTANCE_CHAT" end
		C.SendAddonMessage(codes[key], tostring(seconds)..(label and "\t"..label or ""), channel)
	end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event, prefix, data, channel, sender)
	if event == "PLAYER_LOGIN" then
		if not C.RegisterAddonMessagePrefix then return end
		for tag in pairs(names) do C.RegisterAddonMessagePrefix(tag) end
		self:RegisterEvent("CHAT_MSG_ADDON")
		return
	end
	local key = names[prefix]
	if not key or not IsInGroup() or not sender or not data or #data > 250 then return end
	if channel ~= "PARTY" and channel ~= "RAID" and channel ~= "INSTANCE_CHAT" then return end
	local unit = BigWigs.Sirus:GetRaidUnitId(sender)
	if not unit or UnitIsUnit(unit, "player") or not allowed(key, unit) then return end
	local time, label = strsplit("\t", data)
	local seconds = tonumber(time)
	if valid(key, seconds, label) then deliver(key, seconds, label, sender) end
end)
