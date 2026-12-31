-- Client adapters are private. Other addons keep the original MoP globals.
local _, ns = ...
local C = {
	GetInstanceInfo = GetInstanceInfo, GetBestMapForUnit = GetCurrentMapAreaID,
	GetSpellLink = GetSpellLink, UnitGUID = UnitGUID, UnitIsDeadOrGhost = UnitIsDeadOrGhost,
	IsItemInRange = IsItemInRange, IsSpellKnown = IsSpellKnown, IsPlayerSpell = IsPlayerSpell or IsSpellKnown,
	RegisterAddonMessagePrefix = RegisterAddonMessagePrefix, SendAddonMessage = SendAddonMessage,
	SendChatMessage = SendChatMessage, Ambiguate = Ambiguate or function(n) return n end,
	SetRaidTarget = SetRaidTarget, PlaySoundFile = PlaySoundFile,
	IsEncounterInProgress = IsEncounterInProgress or function() return false end,
	UnitPosition = UnitPosition or function() return nil, nil, nil, select(8, GetInstanceInfo()) end,
	GetSpellDescription = GetSpellDescription or function() return "" end,
	Legacy = {}, Specialization = {},
}
ns.compat = C
function C.Call(func, ...)
	if securecallfunction then return securecallfunction(func, ...) end
	local ok, err = pcall(func, ...)
	if not ok then geterrorhandler()(err) end
end

-- Adapt InnK AceTimer handles to the interface used by the current core.
local timer = LibStub("AceTimer-3.0")
local function cancel(self)
	if self.id then timer:CancelTimer(self.id) end
	self.id = nil
end
local function cancelled(self) return not self.id end
local function schedule(delay, fn, repeatDelay, count)
	local t = {Cancel=cancel, IsCancelled=cancelled}
	local function fire()
		if not repeatDelay or count == 1 then cancel(t) end
		if count then count = count - 1 end
		fn(t)
	end
	local method = repeatDelay and timer.ScheduleRepeatingTimer or timer.ScheduleTimer
	t.id = method(timer, fire, delay)
	return t
end
function C.CTimerAfter(delay, fn) timer:ScheduleTimer(fn, delay) end
function C.CTimerNewTimer(delay, fn) return schedule(delay, fn) end
function C.CTimerNewTicker(delay, fn, count) return schedule(delay, fn, delay, count) end

function C.GetSpellName(id)
	return GetSpellInfo(id) or ("#"..tostring(id))
end
function C.GetSpellTexture(id)
	return select(3, GetSpellInfo(id)) or "Interface\\Icons\\INV_Misc_QuestionMark"
end
function C.GetSpellCooldown(id)
	local start, duration = GetSpellCooldown(id)
	if start then return {startTime=start, duration=duration} end
end
function C.IsSpellKnownOrInSpellBook(id, pet)
	return IsSpellKnown(id, pet == 1 or pet == true)
end
function C.GetCreatureID(guid)
	if type(guid) ~= "string" then return end
	if C_GUID and C_GUID.GetObjectID then
		local id = C_GUID.GetObjectID(guid)
		if id and id > 0 then return id end
	end
	if guid:find("^0[xX][fF]1[35]") then return tonumber(guid:sub(6,10),16) end
	if guid:match("^Creature%-") or guid:match("^Vehicle%-") then
		return tonumber(guid:match("^%a+%-%d+%-%d+%-%d+%-%d+%-(%d+)"))
	end
end
local targets = {"player","target","focus","mouseover","targettarget","focustarget"}
for i=1,5 do targets[#targets+1] = "boss"..i end
for i=1,40 do
	if i <= 4 then targets[#targets+1] = "party"..i.."target" end
	targets[#targets+1] = "raid"..i.."target"
end
C.targetUnits = targets
function C.UnitTokenFromGUID(guid)
	if not guid then return end
	for _,unit in ipairs(targets) do
		if UnitGUID(unit) == guid then return unit end
	end
end
function C.Specialization.MySpecialization()
	local spec = GetSpecialization and GetSpecialization()
	local role = UnitGroupRolesAssigned("player")
	if type(role) ~= "string" or role == "NONE" then
		role = spec and GetSpecializationRole(spec) or "DAMAGER"
	end
	local class = select(2,UnitClass("player"))
	local ranged = class == "HUNTER" or class == "MAGE" or class == "PRIEST" or class == "WARLOCK"
		or (class == "SHAMAN" or class == "DRUID") and spec == 1
	return spec, role, ranged and "RANGED" or "MELEE"
end
function C.Specialization.RegisterPlayerSpecChange(_, fn)
	local frame = CreateFrame("Frame")
	frame:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED")
	frame:RegisterEvent("PLAYER_ROLES_ASSIGNED")
	frame:SetScript("OnEvent", fn)
end
function C.Legacy.GetItemInfoInstant(item)
	local _, _, _, _, _, class, subClass, _, equip = GetItemInfo(item)
	return item, class, subClass, equip, nil, equip == "INVTYPE_SHIELD" and 4, equip == "INVTYPE_SHIELD" and 6
end
function C.Legacy.GetAuraDataByIndex(unit, index, filter)
	local name, _, icon, stacks, kind, duration, expires, source, _, _, id = UnitAura(unit, index, filter)
	if name then
		return {name=name, icon=icon, applications=stacks, dispelName=kind, duration=duration,
			expirationTime=expires, sourceUnit=source, spellId=id}
	end
end
function C.GetUnitAuraBySpellID(unit, id, filter)
	for i=1,40 do
		local aura = C.Legacy.GetAuraDataByIndex(unit, i, filter)
		if not aura or aura.spellId == id then return aura end
	end
end
function C.GetPlayerAuraBySpellID(id) return C.GetUnitAuraBySpellID("player", id) end
