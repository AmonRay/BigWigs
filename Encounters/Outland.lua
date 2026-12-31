-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Outland", kind = "RAID",
  name = ru and "Запределье" or "Outland",
  mapId = {474, 466, 482, 162},
  zone = ru and {} or {},
  subTabs = ru and {} or {},
  zonesEN = {}, zonesRU = {},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Kazzak")

L:SetGeneralLocalization({
	name = "Doom Lord Kazzak"
})

L:SetMiscLocalization({
	DBM_KAZZAK_EMOTE_ENRAGE		= "%s becomes enraged!"
})

L = DBM:GetModLocalization("Doomwalker")

L:SetGeneralLocalization({
	name = "Doomwalker"
})

L:SetMiscLocalization({
	DBM_DOOMW_EMOTE_ENRAGE	= "%s becomes enraged!"
})

L = DBM:GetModLocalization("Quest")

L:SetGeneralLocalization({
	name = "Quest",
})

L:SetOptionLocalization({
	Timers = "Show timers for some escort quests"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Kazzak")

L:SetGeneralLocalization({
	name = "Владыка судеб Каззак"
})

L:SetMiscLocalization({
	DBM_KAZZAK_EMOTE_ENRAGE		= "%s впадает в бешенство!"
})

L = DBM:GetModLocalization("Doomwalker")

L:SetGeneralLocalization({
	name = "Судьболом"
})

L:SetMiscLocalization({
	DBM_DOOMW_EMOTE_ENRAGE	= "%s впадает в бешенство!"
})

L = DBM:GetModLocalization("Quest")

L:SetGeneralLocalization({
	name = "Квест",
})

L:SetOptionLocalization({
	Timers = "Показывать таймеры для некоторых квестов сопровождений"
})
end
loadModule(pack.modId, pack.private)
end

-- Kazzak.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Kazzak", addon)

mod:SetRevision("20261220000000")
mod:SetCreatureID(18728)
mod:SetUsedIcons(8)
mod:EnableWBEngageSync()

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 32960 32964 21063",
	"SPELL_AURA_REMOVED 32960"
)

local warningFrenzy		= mod:NewSpellAnnounce(32964, 3)
local warningMark		= mod:NewTargetNoFilterAnnounce(32960, 4)
local warningTwisted	= mod:NewTargetAnnounce(21063, 4)

local specWarnMark		= mod:NewSpecialWarningYou(32960, nil, nil, nil, 1, 2)
local specWarnTwisted	= mod:NewSpecialWarningDispel(21063, "Healer", nil, nil, 1, 2)

local timerFrenzy		= mod:NewBuffActiveTimer(10, 32964)
local timerFrenzyCD		= mod:NewCDTimer(60, 32964, nil, nil, nil, 3)

local timerMark			= mod:NewTargetTimer(10, 32960, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnMark", 32960, true, false, {8})

function mod:OnCombatStart(delay)
	timerFrenzyCD:Start(-delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 32960 then
		timerMark:Start(args.destName)
		if args:IsPlayer() then
			specWarnMark:Show()
			specWarnMark:Play("targetyou")
		else
			warningMark:Show(args.destName)
		end
		if self.Options.SetIconOnMark then
			self:SetIcon(args.destName, 8)
		end
	elseif args.spellId == 32964 then
		warningFrenzy:Show()
		timerFrenzy:Show()
		timerFrenzyCD:Start()
	elseif args.spellId == 21063 then
		if self.Options.SpecWarn21063dispel then
			specWarnTwisted:Show(args.destName)
			specWarnTwisted:Play("dispelnow")
		else
			warningTwisted:Show(args.destName)
		end

	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 32960 then
		timerMark:Cancel(args.destName)
		if self.Options.SetIconOnMark then
			self:RemoveIcon(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Doomwalker.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Doomwalker", addon)

mod:SetRevision("20261220000000")
mod:SetCreatureID(17711)
mod:EnableWBEngageSync()

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 32637",
	"SPELL_AURA_APPLIED 32686"
)

local warnCharge			= mod:NewSpellAnnounce(32637, 3)
local warnQuake				= mod:NewSpellAnnounce(32686, 3)

local timerChargeCD			= mod:NewCDTimer(42, 32637, nil, nil, nil, 3)
local timerQuakeCD			= mod:NewCDTimer(52, 32686, nil, nil, nil, 2)
local timerQuake			= mod:NewBuffActiveTimer(8, 32686, nil, nil, nil, 2)

mod:AddRangeFrameOption("10")

function mod:OnCombatStart()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(10)
	end
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 32637 and self:AntiSpam(10, 1) then
		warnCharge:Show()
		timerChargeCD:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 32686 and self:AntiSpam(30, 2) then
		warnQuake:Show()
		timerQuake:Start()
		timerQuakeCD:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Quest.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Quest", addon)

mod:SetRevision("20261220000000")
mod:AddBoolOption("Timers", true)

local frame
local questTimers = {
	[10277] = 427,
	[10211] = 533,
}
local bars = {}

frame = CreateFrame("Frame")
frame:RegisterEvent("QUEST_ACCEPTED")

frame:SetScript("OnEvent", function(self, e, id)
	if not mod.Options.Timers then
		frame:UnregisterAllEvents()
		frame = nil
		return
	end
	if e == "QUEST_ACCEPTED" then
		local title, _, _, _, _, _, _, qid = GetQuestLogTitle(id)
		if questTimers[qid] then
			if bars[qid] then
				bars[qid]:Cancel()
			end
			bars[qid] = DBT:CreateBar(questTimers[qid], tostring(title) or tostring(id), "Interface\\Icons\\Spell_Nature_TimeStop")
			frame:RegisterEvent("QUEST_LOG_UPDATE")
		end
	elseif e == "QUEST_LOG_UPDATE" then

		local quests = {}
		for i = 1, 25 do
			local _, _, _, _, _, complete, _, qid = GetQuestLogTitle(i)

			if qid and not complete then
				quests[qid] = true
			end
		end
		local nbars = 0
		for qid, bar in pairs(bars) do
			if bar and not quests[qid] then
				bar:Cancel()
				bars[qid] = nil
			elseif bar ~= nil then
				nbars = nbars + 1
			end
		end
		if nbars == 0 then
			frame:UnregisterEvent("QUEST_LOG_UPDATE")
		end
	end
end)
end
loadModule(pack.modId, pack.private)
end
