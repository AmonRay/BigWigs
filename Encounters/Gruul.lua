-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Gruul", kind = "RAID",
  name = ru and "Груул" or "Gruul",
  mapId = {865},
  zone = ru and {"Логово Груула"} or {"Gruul's Lair"},
  subTabs = ru and {} or {},
  zonesEN = {"Gruul's Lair"}, zonesRU = {"Логово Груула"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Maulgar")

L:SetGeneralLocalization{
	name = "High King Maulgar"
}

L:SetTimerLocalization{
	TimerWhirl = "Whirlwind",
	timerActive = "%s active"
}

L:SetWarningLocalization{
	WarnMight = "%s active",
	Move = "%s - move away!",
	KickNow = "Interrupt %s"
}

L:SetOptionLocalization{
	WarnMight = "Announce active council members",
	Move = "Warn melee players",
	AnnounceToChat = "Report the active council member to the raid",
	KickNow = "Warn when a cast can be interrupted",
	TimerWhirl = "Show time until Whirlwind ends"
}

L = DBM:GetModLocalization("Gruul")

L:SetGeneralLocalization{
	name = "Gruul the Dragonkiller"
}

L:SetTimerLocalization{
	Strike = "Stone Call impact",
	TimerFurnaceActive = "Furnace active",
	TimerFurnaceInactive = "Furnace inactive",
	TimerBurnedFlesh = "Burned Flesh (double damage)"
}

L:SetOptionLocalization{
	Strike = "Show time until Stone Call hits",
	TimerFurnaceActive = "Show active furnace duration",
	TimerFurnaceInactive = "Show inactive furnace duration",
	TimerBurnedFlesh = "Show remaining double damage duration"
}
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Maulgar")

L:SetGeneralLocalization{
	name = "Король Молгар"
}

L:SetTimerLocalization{
	TimerWhirl = "Вихрь!",
	timerActive = "%s активен"
}

L:SetWarningLocalization{
	WarnMight = "%s активен",
	Move = "%s отойдите!",
	KickNow = "Прерывание %s"
}

L:SetOptionLocalization{
	WarnMight = "Объявлять активацию минибоссов",
	Move = "Объявлять опасные способности для милизоны",
	AnnounceToChat = "Анонсировать об активации в чат",
	KickNow = "Объявлять прерывание заклинания",
	TimerWhirl = "Отсчитывать время до окончания вихря"
}

L = DBM:GetModLocalization("Gruul")

L:SetGeneralLocalization{
	name = "Груул Драконобой"
}

L:SetTimerLocalization{
	Strike = "Удар «Зова камня»",
	TimerFurnaceActive = "Печь активна",
	TimerFurnaceInactive = "Печь не активна",
	TimerBurnedFlesh = "Обожженная плоть (х2 урон)"

}

L:SetOptionLocalization{
	Strike = "Отсчёт до удара «Зова камня»",
	TimerFurnaceActive = "Отсчет времени пока печь активна",
	TimerFurnaceInactive = "Отсчет времени пока печь не активна",
	TimerBurnedFlesh = "Отсчет времени пока длится х2 урон по боссу",
	Blow = "Отсчет до Ошеломляющего удара",
	Hate = "Отсчет до Удара ненависти"
}
end
loadModule(pack.modId, pack.private)
end

-- Maulgar.lua
do
local function loadModule(...)
local addon = ...
local mod 	= 	DBM:NewMod("Maulgar", addon);
local L		= 	mod:GetLocalizedStrings()

mod:SetRevision("20261221000000")
mod:SetCreatureID(18831)
mod:SetUsedIcons(8,7,6,5,4)

mod:RegisterCombat("combat", 18831)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305221 305231",
	"SPELL_CAST_SUCCESS 16508",
	"SPELL_AURA_APPLIED 305216 305247 305248 33238 33054 305236",
	"SPELL_AURA_REMOVED 305216 305215",
	"UNIT_DIED"
)

local isDispeller = select(2, UnitClass("player")) == "PRIEST" or select(2, UnitClass("player")) == "SHAMAN" or select(2, UnitClass("player")) == "MAGE"

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local specWarnMelee                  = mod:NewSpecialWarningMove(33238, "Melee")

local timerWhirlCD                   = mod:NewCDTimer(55, 33238)
local timerWhirl                     = mod:NewTimer(15, "TimerWhirl", 33238)
local timerIntimidateCD              = mod:NewCDTimer(16, 16508)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local warnMight                      = mod:NewAnnounce("WarnMight", 2)

local specWarnShield                 = mod:NewSpecialWarningDispel(33054, isDispeller)
local specWarnKickCleanse            = mod:NewSpecialWarning("KickNow", "-Melee")

local timerMight                     = mod:NewTargetTimer(60, 305216, "timerActive")
local timerMightCD                   = mod:NewCDTimer(60, 305216)

mod:AddBoolOption("WarnMight",true)
mod:AddBoolOption("AnnounceToChat",false)

local warnHeroicShield = mod:NewSpecialWarningDispel(305247, isDispeller)
local warnGreaterShield = mod:NewTargetAnnounce(305248, 3)
local warnSacrifice = mod:NewSpellAnnounce(305231, 3)

local warnBomb = mod:NewTargetAnnounce(305236, 4)
local bombOnYou = mod:NewSpecialWarningYou(305236)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 18831, "High King Maulgar")
	if self:IsHeroic() and delay < 5 then
		timerMightCD:Start(5 - delay)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 18831, "High King Maulgar", wipe)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 305231 then
		warnSacrifice:Show()
	elseif args:IsSpellID(305221) then
		specWarnKickCleanse:Show(args.spellName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(16508) then
		timerIntimidateCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305236 then
		warnBomb:CombinedShow(0.3, args.destName)
		if args:IsPlayer() then bombOnYou:Show() end
	elseif args:IsSpellID(305216) then
		timerMightCD:Start()
		warnMight:Show(args.destName)
		timerMight:Start(args.destName)
		if self.Options.AnnounceToChat and IsInRaid() then
			local unit = DBM:GetUnitIdFromGUID(args.destGUID)
			local activeIcon = unit and GetRaidTargetIndex(unit)
			SendChatMessage((activeIcon and ("{rt" .. activeIcon .. "} ") or "") .. self.localization.warnings.WarnMight:format(args.destName), "RAID")
		end
	elseif args.spellId == 305248 then
		warnGreaterShield:Show(args.destName)
	elseif args:IsSpellID(305247) then
		warnHeroicShield:Show(args.destName)
	elseif args:IsSpellID(33054) then
		specWarnShield:Show(args.destName)
	elseif args:IsSpellID(33238) then
		timerWhirlCD:Start()
		timerWhirl:Start()
		specWarnMelee:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 305216 then
		timerMight:Stop(args.destName)
	elseif args.spellId == 305215 and args:GetDestCreatureID() == 18831 then
		timerMightCD:Stop()
	end
end

function mod:UNIT_DIED(args)
	local cid = args:GetDestCreatureID()
	if (cid == 18832 or cid == 18834 or cid == 18835 or cid == 18836) and self:IsHeroic() then
		timerMightCD:Start(5)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Gruul.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Gruul", addon);

mod:SetRevision("20261221000000")
mod:SetCreatureID(19044)

mod:RegisterCombat("combat", 19044)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 33525 305183 305185",
	"SPELL_DAMAGE 305197",
	"SPELL_MISSED 305197",
	"SPELL_CAST_SUCCESS 305188 36240 305180",
	"SPELL_AURA_APPLIED 305201 305204 36297 36240 305182 305191",
	"SPELL_AURA_REMOVED 305201 305204"
)
mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local specWarnRock                  = mod:NewSpecialWarningMove(36240)

local timerEarthStrikeCD            = mod:NewCDTimer(133, 33525)
local timerEchoCD                   = mod:NewCDTimer(15, 36297)
local timerRockCD                   = mod:NewCDTimer(30, 36240)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local timerHandCD                   = mod:NewCDTimer(32, 305188)
local timerHateStrike               = mod:NewCDTimer(6, 305197)
local timerStunningBlow             = mod:NewCDTimer(16, 305183)
local timerInfernalStrike           = mod:NewCastTimer(2, 305185)
local timerShatter                  = mod:NewCDTimer(6, 305194)
local timerHandStrike               = mod:NewTimer(7,"Strike", 305188)
local timerFurnaceActive            = mod:NewTimer(8,"TimerFurnaceActive", 305201)
local timerFurnaceInactive          = mod:NewTimer("v44-60", "TimerFurnaceInactive", 305201)
local timerBurnedFlesh              = mod:NewTimer(20,"TimerBurnedFlesh", 305204)

local rockCounter = 1

local timerShardCD = mod:NewCDTimer(80, 305181)
local timerBurn = mod:NewBuffActiveTimer(40, 305182)

local moveFromFire = mod:NewSpecialWarningMove(305182)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 19044, "Gruul the Dragonkiller")
	if self:IsHeroic() then
		self.vb.stoneCalls = 0
		self.lastStunningBlow = nil
		if delay < 24 then timerHandCD:Start(24 - delay) end
		if delay < 21 then timerHateStrike:Start(21 - delay) end
		if delay < 15 then timerStunningBlow:Start(15 - delay) end
	elseif self:IsNormal() then
		if delay < 35 then timerEarthStrikeCD:Start(35 - delay) end
		if delay < 28 then timerRockCD:Start(28 - delay) end
		rockCounter = 1
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 19044, "Gruul the Dragonkiller", wipe)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 33525 then
		timerEarthStrikeCD:Start()
		timerEchoCD:Start(25)
		timerRockCD:Start(34 - rockCounter * 2)
		rockCounter = math.min(12, rockCounter + 1)
	elseif args.spellId == 305183 then
		timerStunningBlow:Start()
		timerHandCD:DelayUntilCastEnds(4)
		timerHateStrike:Start(self.lastStunningBlow and 5 or 6)
		self.lastStunningBlow = GetTime()
	elseif args.spellId == 305185 then
		timerInfernalStrike:Start()
		timerStunningBlow:DelayUntilCastEnds(2)
		timerHateStrike:DelayUntilCastEnds(2)
	end
end

function mod:SPELL_DAMAGE(sourceGUID, _, _, _, _, _, spellId)
	if spellId ~= 305197 or DBM:GetCIDFromGUID(sourceGUID) ~= 19044 or not self:AntiSpam(1, "hate") then return end
	local elapsed = self.lastStunningBlow and GetTime() - self.lastStunningBlow
	if not elapsed or elapsed < 9 then
		timerHateStrike:Start()
	elseif elapsed < 21 then
		timerHateStrike:Start(21 - elapsed)
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 305180 then
		timerShardCD:Start()
		timerBurn:Start()
	elseif args:IsSpellID(305188) then
		self.vb.stoneCalls = (self.vb.stoneCalls or 2) + 1
		timerHandCD:Start(self.vb.stoneCalls == 1 and 29 or self.vb.stoneCalls == 2 and 30 or 32)
		timerHandStrike:Start()
	elseif args:IsSpellID(36240) then
		timerRockCD:Start(30 - rockCounter*2)
		if rockCounter <= 11 then rockCounter = rockCounter + 1 end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305182 and args:IsPlayer() and self:AntiSpam(5, "burn") then
		moveFromFire:Show()
	elseif args.spellId == 305191 and self:AntiSpam(1, "shatter") then
		timerHandStrike:Stop()
		timerShatter:Start()
	elseif args:IsSpellID(305201) then
		timerFurnaceInactive:Stop()
		timerFurnaceActive:Start()
	elseif args:IsSpellID(305204) then
		timerBurnedFlesh:Start()
	elseif args:IsSpellID(36297) then
		timerEchoCD:Start()
	elseif args:IsSpellID(36240) and args:IsPlayer() then
		specWarnRock:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(305201) then
		timerFurnaceActive:Stop()
		timerFurnaceInactive:Start()
	elseif args.spellId == 305204 then
		timerBurnedFlesh:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end
