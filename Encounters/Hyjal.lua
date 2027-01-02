-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Hyjal", kind = "RAID",
  name = ru and "Битва за гору Хиджал" or "The Battle for Mount Hyjal",
  mapId = {864},
  zone = ru and {"Вершина Хиджала"} or {"Hyjal Summit"},
  subTabs = ru and {} or {},
  zonesEN = {"Hyjal Summit"}, zonesRU = {"Вершина Хиджала"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Rage")

L:SetGeneralLocalization({
	name = "Rage Winterchill"
})

L = DBM:GetModLocalization("Anetheron")

L:SetGeneralLocalization({
	name = "Anetheron"
})

L = DBM:GetModLocalization("Kazrogal")

L:SetGeneralLocalization({
	name = "Kaz'rogal"
})

L:SetOptionLocalization({
	HpOff = "Disable the custom health display",
	SetAbbIcon = "Mark infernals during stage one",
})

L = DBM:GetModLocalization("Azgalor")

L:SetGeneralLocalization({
	name = "Azgalor"
})

L = DBM:GetModLocalization("Archimonde")

L:SetGeneralLocalization({
	name = "Archimonde"
})

L = DBM:GetModLocalization("HyjalWaveTimers")

L:SetGeneralLocalization({
	name 		= "Wave Features"
})

L:SetWarningLocalization({
	WarnWave	= "%s",
})

L:SetTimerLocalization({
	TimerWave	= "Next wave"
})

L:SetOptionLocalization({
	WarnWave		= "Warn when a new wave is incoming",
	DetailedWave	= "Detailed warning when a new wave is incoming (which mobs)",
	TimerWave		= "Show a timer for next wave"
})

L:SetMiscLocalization({
	HyjalZoneName	= "Hyjal Summit",
	Thrall			= "Thrall",
	Jaina			= "Lady Jaina Proudmoore",
	GeneralBoss		= "Boss incoming",
	RageWinterchill	= "Rage Winterchill incoming",
	Anetheron		= "Anetheron incoming",
	Kazrogal		= "Kazrogal incoming",
	Azgalor			= "Azgalor incoming",
	WaveCheck		= "Current Wave.-(%d+)",
	WarnWave_0		= "Wave %s/5",
	WarnWave_1		= "Wave %s/5 - %s %s",
	WarnWave_2		= "Wave %s/5 - %s %s and %s %s",
	WarnWave_3		= "Wave %s/5 - %s %s, %s %s and %s %s",
	WarnWave_4		= "Wave %s/5 - %s %s, %s %s, %s %s and %s %s",
	WarnWave_5		= "Wave %s/5 - %s %s, %s %s, %s %s, %s %s and %s %s",
	RageGossip		= "My companions and I are with you, Lady Proudmoore.",
	AnetheronGossip	= "We are ready for whatever Archimonde might send our way, Lady Proudmoore.",
	KazrogalGossip	= "I am with you, Thrall.",
	AzgalorGossip	= "We have nothing to fear.",
	Ghoul			= "Ghouls",
	Abomination		= "Abominations",
	Necromancer		= "Necromancers",
	Banshee			= "Banshees",
	Fiend			= "Crypt Fiends",
	Gargoyle		= "Gargoyles",
	Wyrm			= "Frost Wyrm",
	Stalker			= "Fel Stalkers",
	Infernal		= "Infernals"
})

L = DBM:GetModLocalization("Anetheron")

L:SetOptionLocalization({
	AnnounceFails = "Report players hit by $spell:317873 to the raid"
})

L:SetMiscLocalization({
	FearOn = "Fear on %s",
	Fear = "Players feared during this encounter: %s"
})

L = DBM:GetModLocalization("Archimonde")

L:SetOptionLocalization({
	Boom = "Show timer for Geyser explosion"
})

L:SetTimerLocalization({
	Boom = "Geyser explosion"
})

L = DBM:GetModLocalization("HyjalWaveTimers")

L:SetMiscLocalization({
	Pudge1 = "Sludge Belcher",
	Pudge2 = "Monstrous Abomination"
})

L = DBM:GetModLocalization("Rage")
L:SetWarningLocalization({
	NoDispel = "Curse of Deception - do not dispel!"
})
L:SetOptionLocalization({
	NoDispel = "Curse of Deception - do not dispel!"
})

L = DBM:GetModLocalization("Anetheron")
L:SetWarningLocalization({
	FearDelayed = "Fear delayed by 3 seconds"
})
L:SetOptionLocalization({
	FearDelayed = "Fear delayed by 3 seconds"
})

L = DBM:GetModLocalization("Kazrogal")
L:SetWarningLocalization({
	InterruptAgain = "Onslaught ended - interrupt now!"
})
L:SetOptionLocalization({
	InterruptAgain = "Onslaught ended - interrupt now!"
})

L = DBM:GetModLocalization("Azgalor")
L:SetWarningLocalization({
	TotemProtected = "Protective Shroud on the totem!",
	MarkRun = "Mark of Doom - run to Thrall!"
})
L:SetOptionLocalization({
	TotemProtected = "Protective Shroud on the totem!",
	MarkRun = "Mark of Doom - run to Thrall!"
})

L = DBM:GetModLocalization("Azgalor")
L:SetMiscLocalization({
	Totem = "the totem"
})

L = DBM:GetModLocalization("Archimonde")
L:SetMiscLocalization({
	Water = "water"
})

L = DBM:GetModLocalization("HyjalWaveTimers")
L:SetMiscLocalization({
	NecromancerName = "Necromancer"
})

L = DBM:GetModLocalization("Kazrogal")
L:SetMiscLocalization({
	UnstableAbyssal = "Unstable Abyssal"
})

L = DBM:GetModLocalization("HyjalWaveTimers")
L:SetOptionLocalization({SetNecromancerIcon = "Mark necromancers"})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Rage")

L:SetGeneralLocalization({
	name = "Лютый Хлад"
})

L = DBM:GetModLocalization("Anetheron")

L:SetGeneralLocalization({
	name = "Анетерон"
})

L:SetOptionLocalization {
	AnnounceFails = "Объявлять игроков, попавших под $spell:317873, в рейд-чат\n(требуются права лидера или помощника)",
}

L:SetMiscLocalization {
	FearOn = "Фир на: %s",
	Fear   = "Кто попал под Фир (в этом бою): %s"
}

L = DBM:GetModLocalization("Kazrogal")

L:SetGeneralLocalization({
	name = "Каз'рогал"
})

L:SetOptionLocalization({
	HpOff = "Если выбивает ошибки отключите данную функцию",
	SetAbbIcon = "Ставить метки на инферналов(1 фаза)",
})

L = DBM:GetModLocalization("Azgalor")

L:SetGeneralLocalization({
	name = "Азгалор"
})

L = DBM:GetModLocalization("Archimonde")

L:SetGeneralLocalization({
	name = "Архимонд"
})

L:SetOptionLocalization {
	Boom = "Таймер Взрыва гейзера"
}

L:SetTimerLocalization({
	Boom = "Взрыв гейзера"
})

L = DBM:GetModLocalization("HyjalWaveTimers")

L:SetGeneralLocalization({
	name = "Треш-мобы"
})

L:SetWarningLocalization({
	WarnWave = "%s",
	WarnWaveSoon = "Скоро следующая волна"
})

L:SetTimerLocalization({
	TimerWave = "Следующая волна"
})

L:SetOptionLocalization({
	WarnWave     = "Warn when a new wave is incoming",
	WarnWaveSoon = "Warn when a new wave is incoming soon",
	DetailedWave = "Detailed warning when a new wave is incoming (which mobs)",
	TimerWave    = "Show a timer for next wave"
})

L:SetMiscLocalization({
	HyjalZoneName    = "Вершина Хиджала",
	Thrall           = "Тралл",
	Jaina            = "Леди Джайна Праудмур",
	RageWinterchill  = "Лютый Хлад",
	Anetheron        = "Анетерон",
	Kazrogal         = "Каз'рогал",
	Azgalor          = "Азгалор",
	WaveCheck        = "Текущая атака: (%d+) из 5",
	WarnWave_0       = "Волна %s/5",
	GeneralBoss = "Скоро босс",
	WarnWave_1 = "Волна %s/5 - %s %s",
	WarnWave_2       = "Волна %s/5 - %s %s и %s %s",
	WarnWave_3       = "Волна %s/5 - %s %s, %s %s и %s %s",
	WarnWave_4       = "Волна %s/5 - %s %s, %s %s, %s %s и %s %s",
	WarnWave_5       = "Волна %s/5 - %s %s, %s %s, %s %s, %s %s и %s %s",
	WarnWave__1      = "Волна %s/5 - %s %s, %s %s",
	RageGossip       =
	"Леди Праудмур, мертвецы построили еще один лагерь. В скором времени они начнут атаковать нас. Мы готовы помочь!",
	AnetheronGossip  = "Мы готовы встретить любого, кого пошлет Архимонд, леди Праудмур.",
	KazrogalGossip   = "Я с тобой, Тралл.",
	AzgalorGossip    = "Нам нечего бояться.",
	JainaFirst       = "Держитесь! Мы должны победить!",
	Boss1GossipStart =
	"Леди Праудмур, мы отразили натиск нежити, но разведчики докладывают о прибытии могущественного лича. Помогите нам!",
	Pudge1           = "Изрыгатель слизи",
	Pudge2           = "Монструозное поганище",
	Fiend            = "Могильщика",
	Necromancer      = "Некроманта",
	Ghoul            = "Вурдалака",
	Abomination      = "Поганища",
	Banshee          = "Банши",
	Gargoyle         = "Горгульи",
	Wyrm             = "Ледяной змей",
	Stalker          = "Ловчих Скверны",
	Infernal         = "Инфернала"
})

L = DBM:GetModLocalization("Rage")
L:SetWarningLocalization({
	NoDispel = "|cff71d5ff|Hspell:317799|hПроклятие обмана|h|r НЕ ДИСПЕЛИТЬ!"
})
L:SetOptionLocalization({
	NoDispel = "|cff71d5ff|Hspell:317799|hПроклятие обмана|h|r НЕ ДИСПЕЛИТЬ!"
})

L = DBM:GetModLocalization("Anetheron")
L:SetWarningLocalization({
	FearDelayed = "|cff71d5ff|Hspell:317873|hФир|h|r СМЕСТИЛСЯ НА 3 СЕК!"
})
L:SetOptionLocalization({
	FearDelayed = "|cff71d5ff|Hspell:317873|hФир|h|r СМЕСТИЛСЯ НА 3 СЕК!"
})

L = DBM:GetModLocalization("Kazrogal")
L:SetWarningLocalization({
	InterruptAgain = "|cff71d5ff|Hspell:318822|hНеудержимый натиск|h|r Закончился можно сбивать касты!"
})
L:SetOptionLocalization({
	InterruptAgain = "|cff71d5ff|Hspell:318822|hНеудержимый натиск|h|r Закончился можно сбивать касты!"
})

L = DBM:GetModLocalization("Azgalor")
L:SetWarningLocalization({
	TotemProtected = "|cff71d5ff|Hspell:319010|hПокров Охраны|h|r На тотеме!",
	MarkRun = "|cff71d5ff|Hspell:319029|hМетка Рока|h|r Беги к тралу чтобы не умереть!"
})
L:SetOptionLocalization({
	TotemProtected = "|cff71d5ff|Hspell:319010|hПокров Охраны|h|r На тотеме!",
	MarkRun = "|cff71d5ff|Hspell:319029|hМетка Рока|h|r Беги к тралу чтобы не умереть!"
})

L = DBM:GetModLocalization("Azgalor")
L:SetMiscLocalization({
	Totem = "Тотему"
})

L = DBM:GetModLocalization("Archimonde")
L:SetMiscLocalization({
	Water = "Беги в воду!"
})

L = DBM:GetModLocalization("HyjalWaveTimers")
L:SetMiscLocalization({
	NecromancerName = "Некромант"
})

L = DBM:GetModLocalization("Kazrogal")
L:SetMiscLocalization({
	UnstableAbyssal = "Нестабильный абиссал"
})

L = DBM:GetModLocalization("HyjalWaveTimers")
L:SetOptionLocalization({SetNecromancerIcon = "Отмечать некромантов"})
end
loadModule(pack.modId, pack.private)
end

-- RageWinterchill.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Rage", addon)
local L   = mod:GetLocalizedStrings()
local CL  = DBM_COMMON_L

mod:SetRevision("20261220000000")
mod:SetCreatureID(17767)

mod:SetUsedIcons(7)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317788 317801 317784 317807",

	"SPELL_AURA_APPLIED 317807 317785 317799 317793 317796 317788",
	"SPELL_AURA_APPLIED_DOSE 317807 317785 317799 317793 317796 317788",
	"UNIT_HEALTH"

)

mod:AddTimerLine(L.name)
local warnOskvCast         = mod:NewCastAnnounce(317788, nil, 2)
local warnFingerofPain     = mod:NewTargetAnnounce(317801)
local warnCursingBlowStack = mod:NewStackAnnounce(317807, 5, nil, "Tank|Healer")
local warn2plaseSoon       = mod:NewPrePhaseAnnounce(2, nil, nil, nil, nil, nil, 2)
local warnPhase            = mod:NewPhaseChangeAnnounce(2, nil, nil, nil, nil, nil, 2)

local warnOskvSoon              = mod:NewSpecialWarningMoveAway(317788, nil, nil, nil, 4, 5)
local specwarnCurseofDeception  = mod:NewSpecialWarning("NoDispel"
	, "RemoveCurse")
local specWarnOscv              = mod:NewSpecialWarningGTFO(317788, nil, nil, nil, 1, 5)
local specWarnCurseofImpotence  = mod:NewSpecialWarningDispel(317793, "RemoveCurse", nil, nil, 1, 5)
local specWarnCurseofFever      = mod:NewSpecialWarningDispel(317796, "RemoveCurse", nil, nil, 1, 5)
local specWarnVoltageofCircuits = mod:NewSpecialWarningStack(317785, nil, 18, nil, nil, 1, 6)

local timerOskvCast          = mod:NewCastTimer(10, 317788, nil, nil, nil, 3)

local timerCursingBlowBuff   = mod:NewBuffActiveTimer(60, 317807, nil, "Tank|Healer", nil, 6, nil, CL.TANK_ICON)
local timerCursingBlowCD     = mod:NewCDTimer(14, 317807, nil, "Tank|Healer", nil, 3, nil, CL.TANK_ICON)
local timerCurce             = mod:NewCDTimer(25, 301332, nil, nil, nil, 5, nil, CL.CURSE_ICON)
local timerCurce2            = mod:NewCDTimer(53.5, 317806, nil, nil, nil, 5, nil, CL.CURSE_ICON)
local timerFingerofPainCD    = mod:NewCDTimer(9, 317801, nil, nil, nil, 4, nil, CL.IMPORTANT_ICON)
local timerChainsofDestinies = mod:NewCDTimer(10, 317784, nil, nil, nil, 4, nil, CL.IMPORTANT_ICON)
local timerOskvCD            = mod:NewNextTimer(72, 317788, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local timerVipe              = mod:NewNextTimer(90, 317805, nil, nil, nil, 3, nil, CL.DEADLY_ICON)

mod:AddInfoFrameOption(317785, true)
local RangeBuff = DBM:GetSpellInfoNew(317785)
mod:AddRangeFrameOption(6, nil, true)

mod:AddSetIconOption("SetIconOnFinger", 317801, true, false, { 7 })

local warned_p2 = false

function mod:FingerTarget(targetname)
	if not targetname then return end
	if self.Options.SetIconOnFinger then
		self:SetIcon(targetname, 7, 2)
	end
	warnFingerofPain:Show(targetname)
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17767, "Rage Winterchill")
	self:SetStage(1)
	warned_p2 = false
	timerChainsofDestinies:Start()
	timerOskvCD:Start(60)
	timerFingerofPainCD:Start(20)
	timerCursingBlowCD:Start(15)
	warnOskvSoon:Schedule(55)
	timerCurce:Start()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(6)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17767, "Rage Winterchill", wipe)
	timerChainsofDestinies:Stop()
	timerOskvCD:Stop()
	timerFingerofPainCD:Stop()
	timerCursingBlowCD:Stop()
	timerCurce:Stop()

	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	local stage = mod:GetStage()
	if args:IsSpellID(317788) then
		warnOskvCast:Show()
		timerOskvCD:Start(stage == 2 and 42 or 72)
		timerOskvCast:Start(2)
		timerOskvCast:Schedule(2)
		warnOskvSoon:Schedule(stage == 2 and 41 or 65)
	elseif args:IsSpellID(317801) then
		self:BossTargetScanner(17767, "FingerTarget", 0.05, 3)

		timerFingerofPainCD:Start(stage == 2 and 5 or 9)
	elseif args:IsSpellID(317784) then
		if self.Options.InfoFrame then
			DBM.InfoFrame:SetHeader(RangeBuff)
			DBM.InfoFrame:Show(30, "playerdebuffstacks", RangeBuff, 2)
		end
	elseif args:IsSpellID(317807) then
		timerCursingBlowCD:Start(stage == 2 and 9 or 15)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local amount = args.amount or 1
	if args:IsSpellID(317788) then
		if args:IsPlayer() then
			specWarnOscv:Show(args.spellName)
		end
	elseif args:IsSpellID(317807) then
		warnCursingBlowStack:Show(args.destName, amount)
		timerCursingBlowBuff:Start()
	elseif args:IsSpellID(317785) then
		if args:IsPlayer() and amount >= 18 then
			specWarnVoltageofCircuits:Show(args.amount)
		end
	elseif args:IsSpellID(317799) and self:AntiSpam(2) then
		specwarnCurseofDeception:Show()
		timerCurce:Start()
	elseif args:IsSpellID(317793) and self:AntiSpam(2) then
		specWarnCurseofImpotence:Show(args.destName)
		timerCurce:Start()
	elseif args:IsSpellID(317796) and self:AntiSpam(2) then
		specWarnCurseofFever:Show(args.destName)
		timerCurce:Start()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:UNIT_HEALTH(uId)
	local stage = mod:GetStage()
	local hp = DBM:GetBossHPByUnitID("boss1")
	if not hp then
		if self:GetUnitCreatureId(uId) == 17767 then
			hp = DBM:GetBossHPByUnitID(uId)
		end
	end
	if hp and hp <= 37 and not warned_p2 then
		warned_p2 = true
		warn2plaseSoon:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.prestage:format(2))
	end
	if hp and hp <= 35 and stage == 1 then
		self:SetStage(2)

		warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(2))
		if self.Options.InfoFrame then
			DBM.InfoFrame:Hide()
		end
		timerVipe:Start()
		timerCurce:Stop()
		timerCurce2:Start()
		timerOskvCD:Start(30)
		timerCursingBlowCD:Start(10)
		timerFingerofPainCD:Start(20)
		warnOskvSoon:Cancel()
		warnOskvSoon:Schedule(30)
	end

end
end
loadModule(pack.modId, pack.private)
end

-- Anetheron.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Anetheron", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(17808)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317870 317872 317873 317884",

	"SPELL_AURA_APPLIED 317876 317872 317873",
	"SPELL_AURA_REFRESH 317876 317872",

	"SPELL_SUMMON 317870",
	"UNIT_HEALTH"
)

local warnInferno            = mod:NewTargetNoFilterAnnounce(317870, 4)
local warnFingerofDeath      = mod:NewTargetNoFilterAnnounce(317876, 4)
local warnManaAbsorptionCast = mod:NewCastAnnounce(317884, 5, 1.5)
local warnWaveHorrorSoon     = mod:NewSoonAnnounce(317873, 3)

local specWarnTimerMoved     = mod:NewSpecialWarning("FearDelayed")
local warnwarnInfernoSoon    = mod:NewSpecialWarningSoon(317870, "Melee", nil, nil, 4, 2)
local specWarnInfernoDeff    = mod:NewSpecialWarningDefensive(317870, "Tank", nil, nil, 1, 2)
local specWarnInferno        = mod:NewSpecialWarningMoveAway(317870, nil, nil, nil, 4, 2)
local specWarnCrimsonBarrier = mod:NewSpecialWarningDispel(317872, "MagicDispeller", nil, nil, 1, 2)
local specWarnManaAbsorption = mod:NewSpecialWarningInterrupt(317884, "HasInterrupt", nil, nil, 1, 2)
local yellFear               = mod:NewYell(317884)

local timerCrimsonBarrierNext = mod:NewNextTimer(30, 317872, nil, nil, nil, 4)
local timerManaAbsorptionNext = mod:NewNextTimer(20, 317884, nil, nil, nil, 4)
local timerWaveHorror         = mod:NewCDTimer(20, 317873, nil, nil, nil, 5, nil, nil, nil, 1)
local timerFingerofDeathCD    = mod:NewCDTimer(7, 317876, nil, nil, nil, 4)
local timerInfernoCast        = mod:NewCastTimer(3, 317870, nil, nil, nil, 3)
local berserkTimer            = mod:NewBerserkTimer(600)

local warned_Inferno = false

mod:AddBoolOption("AnnounceFails", false, "announce")
local FearTargets = {}

function mod:InfernoTarget(targetname)
	if not targetname then return end
	warnInferno:Show(targetname)
	if targetname == UnitName("player") then
		specWarnInfernoDeff:Show()
	elseif self:CheckNearby(20, targetname) then
		specWarnInferno:Show()
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17808, "Anetheron")
	self:SetStage(1)
	timerWaveHorror:Start()
	timerCrimsonBarrierNext:Start(60)
	berserkTimer:Start()
	warned_Inferno = false
	table.wipe(FearTargets)
end

local FearFails = {}
local function FearFails1(e1, e2)
	return (FearTargets[e1] or 0) > (FearTargets[e2] or 0)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17808, "Anetheron", wipe)
	if self.Options.AnnounceFails and DBM:GetRaidRank() >= 1 and self:AntiSpam(5) then
		local lFear = ""
		for k, _ in pairs(FearTargets) do
			table.insert(FearFails, k)
		end
		table.sort(FearFails, FearFails1)
		for _, v in ipairs(FearFails) do
			lFear = lFear .. " " .. v .. "(" .. (FearTargets[v] or "") .. ")"
		end
		SendChatMessage(L.Fear:format(lFear), "RAID")
		table.wipe(FearFails)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(317870) then
		if timerWaveHorror:GetRemaining() < 2 then
			specWarnTimerMoved:Show()
			timerWaveHorror:Start(3)
		end
		timerInfernoCast:Start()
		self:BossTargetScanner(17808, "InfernoTarget", 0.05, 10)
		warned_Inferno = false
	elseif args:IsSpellID(317872) then
		specWarnCrimsonBarrier:Show()
		timerCrimsonBarrierNext:Start()
	elseif args:IsSpellID(317873) then
		warnWaveHorrorSoon:Schedule(17)
		timerWaveHorror:Start()
	elseif args:IsSpellID(317884) then
		warnManaAbsorptionCast:Show()
		specWarnManaAbsorption:Show()
		timerManaAbsorptionNext:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(317876) then
		warnFingerofDeath:Show(args.destName)
		timerFingerofDeathCD:Start()
	elseif args:IsSpellID(317872) then
		specWarnCrimsonBarrier:Show()
	elseif args:IsSpellID(317873) and DBM:GetRaidUnitId(args.destName) ~= "none" and args.destName then
		FearTargets[args.destName] = (FearTargets[args.destName] or 0) + 1
		if self.Options.AnnounceFails then
			if args:IsPlayer() then
				yellFear:Yell()
			end
			SendChatMessage(L.FearOn:format(args.destName), "RAID")
		end
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(317870) then
		timerManaAbsorptionNext:Start()
	end
end

function mod:UNIT_HEALTH(uId)

	if self:GetUnitCreatureId(uId) == 17808 and not warned_Inferno and ((DBM:GetBossHPByUnitID(uId) % 10) == 1) then
		warned_Inferno = true
		warnwarnInfernoSoon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Kazrogal.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Kazrogal", addon)
local CL  = DBM_COMMON_L

local L = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(17888)

mod:RegisterCombat("combat")
mod:SetUsedIcons(6, 7, 8)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 318818 318824 318823 318834 318833 318841",
	"SPELL_CAST_SUCCESS 318828 318825 318826 318839",
	"SPELL_AURA_APPLIED 318819 318825 318845 318822 318828 318839",

	"SPELL_AURA_REMOVED 318822",
	"UNIT_TARGET",

	"UNIT_HEALTH"
)

local warnPhase      = mod:NewPhaseChangeAnnounce(2, nil, nil, nil, nil, nil, 2)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local warnMark                      = mod:NewTargetNoFilterAnnounce(318819, 3)
local warnInfernalStrike            = mod:NewCastAnnounce(318823, 4, 1.5)
local warnFatalBlowofFilth          = mod:NewCastAnnounce(318833, 4, 1.5)

local specwarnAbbasSoon             = mod:NewSpecialWarningSoon(318825, nil, nil, nil, 1, 3)
local specWarnBurningSoul           = mod:NewSpecialWarningDispel(318828, "RemoveMagic", nil, nil, 1, 3)
local specWarnHorrorflames          = mod:NewSpecialWarningInterrupt(318822, "HasInterrupt", nil, nil, 1, 2)
local specWarnUnstoppableOnslaught  = mod:NewSpecialWarning("InterruptAgain","HasInterrupt")
local specWarnGTFO                  = mod:NewSpecialWarningGTFO(318825, nil, nil, nil, 4, 8)
local timerMarkCD                   = mod:NewNextCountTimer(24, 318818, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local timerBurningSoulCD            = mod:NewNextCountTimer(20, 318828, nil, "RemoveMagic", nil, 3, nil, CL.HEALER_ICON)
local timerHorrorflamesCD           = mod:NewNextCountTimer(16, 318824, nil, nil, nil, 3)
local timerUnstableAbyssalsCD    	  = mod:NewNextCountTimer(90, 318825, nil, nil, nil, 4, nil, CL.DEADLY_ICON)
local timerInfernalStrikeCD         = mod:NewNextTimer(9, 318823, nil, "Tank|Healer", nil, 4, nil, CL.TANK_ICON)
local timerunstoppableonslaughtBuff = mod:NewBuffActiveTimer(25, 318822, nil, "HasInterrupt", nil, 4, nil, CL.INTERRUPT_ICON)
local timerFatalBlowofFilthCD       = mod:NewNextTimer(17, 318833, nil, "Tank|Healer", nil, 4, nil, CL.TANK_ICON)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local specwarnFallofFilthSoon = mod:NewSpecialWarningSoon(318834, nil, nil, nil, 1, 3)
local specWarnMutilation      = mod:NewSpecialWarningDispel(318839, "RemoveCurse", nil, nil, 1, 3)
local specWarnFallofFilth     = mod:NewSpecialWarningInterrupt(318834, "HasInterrupt", nil, nil, 1, 2)
local timerMutilationlCD      = mod:NewNextTimer(20, 318839, nil, "RemoveCurse", nil, 3, nil, CL.CURSE_ICON)

local timerFallofFilthCD      = mod:NewNextCountTimer(17, 318834, nil, nil, nil, 3)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3))
local warnInfernalStrike3p = mod:NewCastAnnounce(318841, 4, 1.5)

local timerInfernalStrike3pCD = mod:NewNextTimer(6, 318841, nil, "Tank|Healer", nil, 4, nil, CL.TANK_ICON)

local AbbGuids = {}
mod.vb.BurningCount = 0
mod.vb.MarkCount = 0
mod.vb.HorrorflamesCount = 0
mod.vb.AbyssalsCount = 0
mod.vb.FallofFilthCount = 0
local kik = false
mod:AddInfoFrameOption(318819, true)
mod:AddBoolOption("SetAbbIcon", false)
local MarkBuff = DBM:GetSpellInfoNew(318819)

local function Abyssals(self)
	self.vb.AbyssalsCount = self.vb.AbyssalsCount + 1
	timerUnstableAbyssalsCD:Start((mod:GetStage() == 1 and 90) or 20, self.vb.AbyssalsCount + 1)
	specwarnAbbasSoon:Schedule(mod:GetStage() == 1 and 86 or 16)
	specwarnAbbasSoon:Schedule(mod:GetStage() == 1 and 89 or 19)
	self:Schedule((mod:GetStage() == 1 and 90) or 20, Abyssals, self)

end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17888, "Kaz'rogal")
	self:SetStage(1)
	table.wipe(AbbGuids)
	self.vb.BurningCount = 0
	self.vb.MarkCount = 0
	self.vb.HorrorflamesCount = 0
	self.vb.AbyssalsCount = 0
	self.vb.FallofFilthCount = 0
	self.vb.AbbIcon = 8
	kik = false

	timerHorrorflamesCD:Start(15, self.vb.HorrorflamesCount)
	timerInfernalStrikeCD:Start(7)
	timerBurningSoulCD:Start(nil, self.vb.BurningCount)
	timerMarkCD:Start(1)
	specwarnAbbasSoon:Schedule(56)
	specwarnAbbasSoon:Schedule(59)
	timerUnstableAbyssalsCD:Start(60, self.vb.AbyssalsCount)
	self:Schedule(60, Abyssals, self)
	if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
		DBM.InfoFrame:SetHeader(MarkBuff)
		DBM.InfoFrame:Show(10, "playerpower", 70, 0, 318819)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17888, "Kaz'rogal", wipe)
	self:Unschedule(Abyssals)
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(318818) then
		self.vb.MarkCount = self.vb.MarkCount + 1
		timerMarkCD:Start(nil, self.vb.MarkCount + 1)
	elseif args:IsSpellID(318824) then
		if self:CheckInterruptFilter(args.sourceGUID, false, true) and not kik then
			specWarnHorrorflames:Show(args.sourceName)
			specWarnHorrorflames:Play("kickcast")
		end
		self.vb.HorrorflamesCount = self.vb.HorrorflamesCount + 1
		timerHorrorflamesCD:Start(nil, self.vb.HorrorflamesCount + 1)
	elseif args:IsSpellID(318834) then
		if self:CheckInterruptFilter(args.sourceGUID, false, true) and not kik then
			specWarnFallofFilth:Show(args.sourceName)
			specWarnFallofFilth:Play("kickcast")
		end
		if timerFallofFilthCD:GetRemaining() < 3 and kik and self:AntiSpam(2) then
			specwarnFallofFilthSoon:Show()
		end
		self.vb.FallofFilthCount = self.vb.FallofFilthCount + 1
		timerFallofFilthCD:Start(nil, self.vb.FallofFilthCount + 1)
	elseif args:IsSpellID(318823) then
		warnInfernalStrike:Show()
		timerInfernalStrikeCD:Start()
	elseif args:IsSpellID(318841) then
		warnInfernalStrike3p:Show()
		timerInfernalStrike3pCD:Start()
	elseif args:IsSpellID(318833) then
		warnFatalBlowofFilth:Show()
		timerFatalBlowofFilthCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(318828) then
		self.vb.BurningCount = self.vb.BurningCount + 1
		timerBurningSoulCD:Start(nil, self.vb.BurningCount + 1)

	elseif args:IsSpellID(318839) then
		timerMutilationlCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(318819) then
		warnMark:Show(args.destName)
	elseif args:IsSpellID(318839) and self:AntiSpam(2) then
		specWarnMutilation:Show(args.destName)

	elseif args:IsSpellID(318825) and self:AntiSpam(4) then
		specWarnGTFO:Show(args.spellName)
	elseif args:IsSpellID(318822) and not kik then
		timerunstoppableonslaughtBuff:Start()
		kik = true
	elseif args:IsSpellID(318828) and self:AntiSpam(2) then
		specWarnBurningSoul:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(318822) and kik then
		specWarnUnstoppableOnslaught:Show()
		kik = false
	end
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) ~= 17888 then return end
	local stage = self:GetStage()
	local hp = DBM:GetBossHPByUnitID(uId)
	if stage and hp then
		if hp < 67 and stage == 1 then
			self:SetStage(2)
			self:Unschedule(Abyssals)
			warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(2))
			timerUnstableAbyssalsCD:Stop()
			timerHorrorflamesCD:Stop()
			timerInfernalStrikeCD:Stop()
			timerMarkCD:Stop()
			timerBurningSoulCD:Stop()
			specwarnAbbasSoon:Cancel()
			timerMutilationlCD:Start()
			timerFallofFilthCD:Start(16.5, self.vb.BurningCount)
			timerFatalBlowofFilthCD:Start(15)
		elseif hp < 33 and stage == 2 then
			self.vb.AbyssalsCount = 0
			self:SetStage(3)
			warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(3))
			timerMutilationlCD:Stop()
			timerFallofFilthCD:Stop()
			timerUnstableAbyssalsCD:Start(20)
			self:Schedule(20, Abyssals, self)
			timerHorrorflamesCD:Start(10)
			specwarnAbbasSoon:Schedule(8)
		end
	end
end

local function ScanWhitName(name)
	local target
	for i = 1, GetNumRaidMembers() do
		local unit = "raid" .. i .. "target"
		local guid = UnitGUID(unit)

		if guid and UnitName(unit) == name and not AbbGuids[guid] then
			target = unit
			AbbGuids[guid] = true
			return target
		end

	end
	return nil
end

function mod:UNIT_TARGET()
	if self.Options.SetAbbIcon then
		local uid = ScanWhitName(L.UnstableAbyssal)
		if uid then
			if self:GetStage() == 1 then
				self:SetIcon(uid, self.vb.AbbIcon)
				mod.vb.AbbIcon = mod.vb.AbbIcon - 1
				if mod.vb.AbbIcon < 6 then
					mod.vb.AbbIcon = 8
				end
			end
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Azgalor.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Azgalor", addon)

local L = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(17842)
mod:SetUsedIcons(1, 2, 3, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 319026 320374 319029 319006 319011",
	"SPELL_CAST_START 319021 319024",
	"SPELL_AURA_REMOVED 319026 320374 319029 319011",
	"SPELL_INSTAKILL 319023",
	"SPELL_CAST_SUCCESS 320374 319010 319029",
	"SPELL_HEAL 319012"
)

local warnPersecutionbytheflameofFilth = mod:NewTargetNoFilterAnnounce(320374, 3)
local warnMarkofRock                   = mod:NewTargetNoFilterAnnounce(319029, 3)
local warnPhase                        = mod:NewPhaseChangeAnnounce(2, nil, nil, nil, nil, nil, 2, 1)
local warnLohTrall                     = mod:NewSpellAnnounce(319006, 3)

local specWarnLohTral          = mod:NewSpecialWarning("TotemProtected")
local specWarnMarkofRock       = mod:NewSpecialWarning("MarkRun")
local specWarnInfernalDownpour = mod:NewSpecialWarningMoveTo(319021, nil, nil, nil, 2, 2)
local specWarnFlameofFilthYou  = mod:NewSpecialWarningYou(320374, nil, nil, nil, 4, 2)
local yellFlame                = mod:NewYell(320374)
local yellMark                 = mod:NewYell(319029)
local yellMarkFade             = mod:NewShortFadesYell(319029)

local timerProtectionCoverBuff = mod:NewBuffFadesTimer(10, 319010, nil, nil, nil, 5, nil, DBM_COMMON_L.IMPORTANT_ICON)
local timerFlameofFilthBuff    = mod:NewBuffFadesTimer(10, 320374, nil, nil, nil, 2)
local timerMarkofRockBuff      = mod:NewTargetTimer(30, 319029, nil, nil, nil, 2)

local timerFlameofFilthCD               = mod:NewNextTimer(5, 320374, nil, nil, nil, 3)
local timerEnhancedGlaiveofDefilementCD = mod:NewNextTimer(10, 319026, nil, nil, nil, 3)
local timerMarkofRockCD                 = mod:NewNextCountTimer(40, 319029, nil, nil, nil, 3)
local timerguardianofthespiritCD        = mod:NewTargetTimer(60, 319012, nil, nil, nil, 5)
local timerInfernalDownpourCast         = mod:NewCastTimer(5, 320374, nil, nil, nil, 3)
local timerInfernalDownpourCD           = mod:NewNextCountTimer(40, 319021, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)

mod:AddSetIconOption("SetIconFlameTargets", 320374, true, false, { 1, 2, 3 })
mod:AddSetIconOption("SetIconMarkTarget", 319029, true, false, { 8 })
mod:AddNamePlateOption("Nameplate1", 320374, true)
mod:AddNamePlateOption("Nameplate2", 319029, true)
mod.vb.NecromancerIcon = 7
mod.vb.FlameIcons = 3
mod.vb.MarkIcon = 8
mod.vb.MarkCount = 0
mod.vb.TotemCount = 0
mod.vb.TotemKill = 0

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17888, "Azgalor")
	self:SetStage(1)
	self.vb.NecromancerIcon = 7
	self.vb.TotemCount = 0
	self.vb.FlameIcons = 3
	self.vb.MarkIcon = 8
	self.vb.TotemKill = 0
	self.vb.MarkCount = 0
	timerInfernalDownpourCD:Start(30, self.vb.TotemCount)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17888, "Azgalor")
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(319021) then
		self.vb.TotemCount = self.vb.TotemCount + 1
		specWarnInfernalDownpour:Show(L.Totem)
		timerInfernalDownpourCast:Start()
		timerInfernalDownpourCD:Start(nil, self.vb.TotemCount + 1)
	elseif args:IsSpellID(319024) then
		timerMarkofRockCD:Start(30, self.vb.MarkCount)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(320374) then
		timerFlameofFilthCD:Start()
	elseif args:IsSpellID(319010) then
		timerProtectionCoverBuff:Start()
	elseif args:IsSpellID(319029) then
		self.vb.MarkCount = self.vb.MarkCount + 1
		timerMarkofRockCD:Start(nil, self.vb.MarkCount + 1)
	end
end

function mod:SPELL_INSTAKILL(args)
	if args:IsSpellID(319023) then
		self.vb.TotemKill = self.vb.TotemKill + 1
		if self.vb.TotemKill == 4 then
			self:SetStage(2)

			warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(2))
			timerInfernalDownpourCD:Stop()
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(319026) then

	elseif args:IsSpellID(320374) then
		if args:IsPlayer() then
			yellFlame:Yell()
			specWarnFlameofFilthYou:Show()
			timerFlameofFilthBuff:Start()
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 320374)
		end
		if self.Options.SetIconFlameTargets then
			self:SetIcon(args.destName, self.vb.FlameIcons, 10)
			self.vb.FlameIcons = self.vb.FlameIcons - 1
			if self.vb.FlameIcons < 2 then
				self.vb.FlameIcons = 3
			end
		end
		warnPersecutionbytheflameofFilth:Show(args.destName)
	elseif args:IsSpellID(319029) then
		if self.Options.SetIconMarkTarget then
			self:SetIcon(args.destName, self.vb.MarkIcon)
		end
		warnMarkofRock:Show(args.destName)
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 319029)
		end
		if args:IsPlayer() then
			specWarnMarkofRock:Show()
			yellMark:Yell()
			yellMarkFade:Countdown(319029)
		end
		timerMarkofRockBuff:Start(args.destName)
	elseif args:IsSpellID(319006) then
		warnLohTrall:Show()
		specWarnLohTral:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(319026) then
		timerEnhancedGlaiveofDefilementCD:Start()
	elseif args:IsSpellID(320374) then
		if self.Options.SetIconFlameTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 320374)
		end
	elseif args:IsSpellID(319029) then
		if self.Options.SetIconMarkTarget then
			self:RemoveIcon(args.destName)
			self.vb.MarkIcon = 8
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 319029)
		end
		if args:IsPlayer() then
			yellMarkFade:Cancel()
		end
		if self.vb.MarkCount <= 9 and self.vb.MarkCount % 2 == 1 then
			timerguardianofthespiritCD:Start(args.destName)
		end
	elseif args:IsSpellID(319006) then
		specWarnLohTral:Show()
	end
end

function mod:SPELL_HEAL(_, _, _, _, destName, _, spellId)

	if spellId == 319012 then
		timerguardianofthespiritCD:Start(destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Archimonde.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Archimonde", addon)

local L = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(17968)
mod:SetZone()

mod:SetUsedIcons(1, 2, 3, 4, 5, 7, 8)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 319910 319906 319917 319922 319920",
	"SPELL_AURA_APPLIED 319907 319917 319931",
	"SPELL_AURA_REMOVED 319907 319917 319931",

	"UNIT_HEALTH"
)

local warnLeg                 = mod:NewTargetNoFilterAnnounce(319907, 3)
local warnSoulAbductionTarget = mod:NewTargetAnnounce(319917, 1)
local warnHarassmentTarget    = mod:NewTargetAnnounce(319931, 1)
local warnPhase               = mod:NewPhaseChangeAnnounce(2, nil, nil, nil, nil, nil, 2)

local specWarnSoulAbduction   = mod:NewSpecialWarningMoveTo(319917, nil, nil, nil, 2, 4)
local specWarnMarkofLegion    = mod:NewSpecialWarningYou(319907, nil, nil, nil, 2, 2)
local specWarnHarassment      = mod:NewSpecialWarningMoveAway(319931, nil, nil, nil, 4, 4)
local specWarnGeyser          = mod:NewSpecialWarningGTFO(319922, nil, nil, nil, 1, 2)

local markOfRockCD            = mod:NewCDCountTimer(40, 319910, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)
local markOfLegDur            = mod:NewTargetTimer(10, 319907, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local sosCD                   = mod:NewCDTimer(40, 319917, nil, nil, nil, 3)
local markOfLegCD             = mod:NewCDTimer(22, 319907, nil, nil, nil, 2)
local ShadowGeyserCD          = mod:NewCDTimer(20, 319922, nil, nil, nil, 4)
local ShadowGeyserBoom        = mod:NewCastTimer(6, 319922, nil, nil, nil, 1, nil, DBM_COMMON_L.TANK_ICON)
local perstCD                 = mod:NewNextTimer(8, 319906, nil, "Tank", nil, 4, nil, DBM_COMMON_L.TANK_ICON)
local StageTimer              = mod:NewPhaseTimer(120, nil, nil, nil, nil, 4)
local AddsTimer               = mod:NewNextTimer(70, 319915, nil, "-Healer", nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
local berserkTimer            = mod:NewBerserkTimer(600)
local yellMark                = mod:NewYell(319907)
local yellMarkFade            = mod:NewShortFadesYell(319907)
local yellHaras               = mod:NewYell(319931)
local markOfRockBuffFade      = mod:NewBuffFadesTimer(20, 319931)

mod:AddNamePlateOption("markOfLegPlate", 319907, true)
mod:AddNamePlateOption("SoulAbductionPlate", 319917, true)
mod:AddNamePlateOption("HarassmentPlate", 319931, true)
mod:AddSetIconOption("SetIconOnLegTarget", 319907, true, true, { 7, 8 })
mod:AddSetIconOption("SetIconOnSos", 319917, true, true, { 1, 2, 3, 4, 5 })

local SoulTargets = {}
local HarasmTargets = {}
local warned_F1 = false
local warned_F2 = false
mod.vb.markLegion = 8
mod.vb.markSos = 5
mod.vb.FlameCount = 0
mod.vb.MarkCount = 0

local function warnHarasmTargets(self)
	warnHarassmentTarget:Show(table.concat(HarasmTargets, "<, >"))
	table.wipe(HarasmTargets)
end

local function warnSoulTargets(self)
	warnSoulAbductionTarget:Show(table.concat(SoulTargets, "<, >"))
	table.wipe(SoulTargets)
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17968, "Archimonde")
	self:SetStage(1)
	warned_F1 = false
	warned_F2 = false
	perstCD:Start(16)
	markOfLegCD:Start()
	AddsTimer:Start(22)
	AddsTimer:Schedule(22)
	markOfRockCD:Start(40, self.vb.FlameCount)
	StageTimer:Start(nil, 2)
	self.vb.markLegion = 8
	self.vb.markSos = 5
	self.vb.FlameCount = 0
	berserkTimer:Start()
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17968, "Archimonde")
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(perstCD.spellId) then
		perstCD:Start()
	elseif args:IsSpellID(markOfRockCD.spellId) then
		self.vb.FlameCount = self.vb.FlameCount + 1
		markOfRockCD:Start(nil, self.vb.FlameCount + 1)
		markOfRockBuffFade:Schedule(2)
	elseif args:IsSpellID(sosCD.spellId) then
		sosCD:Start()
	elseif args:IsSpellID(319922) then
		ShadowGeyserCD:Start()
		ShadowGeyserBoom:Schedule(1)
		specWarnGeyser:Show(args.spellName)
	elseif not warned_F1 and args:IsSpellID(319920) then
		self:SetStage(2)
		if self.Options.HarassmentPlate then
			DBM.Nameplate:Hide(args.destGUID, 319931)
		end
		markOfRockCD:Stop()
		warned_F1 = true
		warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(2))
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(markOfLegDur.spellId) then
		markOfLegDur:Start(args.destName)
		if self.Options.markOfLegPlate then
			DBM.Nameplate:Show(args.destGUID, 319907)
		end
		if args:IsPlayer() then
			specWarnMarkofLegion:Show()
			yellMark:Yell()
			yellMarkFade:Countdown(319907)
		end
		if self.Options.SetIconOnLegTarget then
			self:SetIcon(args.destName, self.vb.markLegion)
			self.vb.markLegion = self.vb.markLegion - 1
			if self.vb.markLegion < 7 then
				self.vb.markLegion = 8
			end
		end
		warnLeg:Show(args.destName)
	elseif args:IsSpellID(319917) then
		SoulTargets[#SoulTargets + 1] = args.destName
		self:Unschedule(warnSoulTargets)
		self:Schedule(0.1, warnSoulTargets, self)
		if args:IsPlayer() then
			specWarnSoulAbduction:Show(L.Water)
		end
		if self.Options.SoulAbductionPlate then
			DBM.Nameplate:Show(args.destGUID, 319917)
		end
		if self.Options.SetIconOnSos then
			self:SetIcon(args.destName, self.vb.markSos)
			self.vb.markSos = self.vb.markSos - 1
			if self.vb.markSos < 1 then
				self.vb.markSos = 5
			end
		end
	elseif args:IsSpellID(319931) then
		HarasmTargets[#HarasmTargets + 1] = args.destName
		self:Unschedule(warnHarasmTargets)
		self:Schedule(0.1, warnHarasmTargets, self)
		if args:IsPlayer() then
			specWarnHarassment:Show()
			yellHaras:Yell()
		end
		if self.Options.HarassmentPlate then
			DBM.Nameplate:Show(args.destGUID, 319931)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(markOfLegCD.spellId) then
		markOfLegCD:Start()
		if self.Options.markOfLegPlate then
			DBM.Nameplate:Hide(args.destGUID, 319907)
		end
		if self.Options.SetIconOnLegTarget then
			self:RemoveIcon(args.destName)
		end
	elseif args:IsSpellID(319917) then
		if self.Options.SetIconOnSos then
			self:RemoveIcon(args.destName)
		end
		if self.Options.SoulAbductionPlate then
			DBM.Nameplate:Hide(args.destGUID, 319917)
		end
	elseif args:IsSpellID(319931) then
		if self.Options.HarassmentPlate then
			DBM.Nameplate:Hide(args.destGUID, 319931)
		end
		if args:IsPlayer() then
			yellMarkFade:Cancel()
		end
	end
end

function mod:UNIT_HEALTH(uId)
	local hp = self:GetUnitCreatureId(uId) == 17968 and DBM:GetBossHP(17968) or nil
	if hp then
		if not warned_F1 and hp < 67 then
			self:SetStage(2)
			warned_F1 = true
			markOfRockCD:Stop()
			warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(2))
		end
		if not warned_F2 and hp < 50 then
			warned_F2 = true
			self:SetStage(3)
			ShadowGeyserCD:Start()
			AddsTimer:Start(120)
			warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(3))
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- WaveTimers.lua
do
local function loadModule(...)
local GetWorldStateUIInfo = DBM.WorldStateInfo
local addon = ...
local mod = DBM:NewMod("HyjalWaveTimers", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetModelID(17898)
mod:SetUsedIcons(4, 5, 6, 7, 8)
mod:RegisterEvents(
	"GOSSIP_SHOW",
	"QUEST_PROGRESS",
	"UNIT_DIED",
	"UNIT_HEALTH",
	"UPDATE_WORLD_STATES",
	"UNIT_TARGET",
	"SPELL_AURA_APPLIED 319502 319503 31538",
	"SPELL_AURA_REMOVED 319232 319502 319503"
)
mod.noStatistics            = true

local warnWave              = mod:NewAnnounce("WarnWave", 1)
local warnBrandofHorror     = mod:NewTargetNoFilterAnnounce(319502)
local warnCannibalize       = mod:NewSpellAnnounce(31538, 2)

local specWarnSlimeFinal    = mod:NewSpecialWarningMoveAway(319236, nil, nil, nil, 4, 2)
local specWarnBrandofHorror = mod:NewSpecialWarningMoveAway(319502, nil, nil, nil, 4, 2)
local specWarnSlime         = mod:NewSpecialWarningDodge(319230, nil, nil, nil, 1, 2)
local specWarnSlimeNear     = mod:NewSpecialWarningClose(319230, nil, nil, nil, 1, 2)
local yellSlime             = mod:NewYell(319230)
local yellBrandofHorror     = mod:NewYell(319502)
local yellBrandofHorrorFade = mod:NewShortFadesYell(319502)

local timerWave             = mod:NewTimer(125, "TimerWave", nil, nil, nil, 1)

mod:AddSetIconOption("SetIconOnSlime", 319230, true, false, { 7, 8 })
mod:AddBoolOption("SetNecromancerIcon")
mod:AddBoolOption("DetailedWave")

local lastWave = 0
local boss = 0
mod.vb.NecromancerIcon = 6

local NecrGuids = {}
local function ScanWhitName(name)
	local target
	for i = 1, GetNumRaidMembers() do
		local unit = "raid" .. i .. "target"
		local guid = UnitGUID(unit)
		if name == L.NecromancerName then
			if UnitName(unit) == name and guid and not NecrGuids[guid] then
				target = unit
				NecrGuids[guid] = true
				return target
			end
		end
	end
	return nil
end

function mod:Slime(targetname)
	if not targetname then return end
	if self.Options.SetIconOnSlime then
		self:SetIcon(targetname, 8, 5)
	end
	if targetname == UnitName("player") then
		specWarnSlime:Show()
		specWarnSlime:Play("runaway")
		yellSlime:Yell()
	elseif self:CheckNearby(10, targetname) then
		specWarnSlimeNear:Show(targetname)
		specWarnSlimeNear:Play("runaway")
	end
end

function mod:GOSSIP_SHOW()
	if GetRealZoneText() ~= L.HyjalZoneName then return end
	local target = UnitName("target")
	if target == L.Thrall or target == L.Jaina then
		local selection = GetGossipOptions()
		if selection == L.RageGossip then
			boss = 1
			self:SendSync("boss", 1)
			lastWave = 0
		elseif selection == L.AnetheronGossip then
			boss = 2
			self:SendSync("boss", 2)
			lastWave = 0
		elseif selection == L.KazrogalGossip then
			boss = 3
			self:SendSync("boss", 3)
			lastWave = 0
		elseif selection == L.AzgalorGossip then
			boss = 4
			self:SendSync("boss", 4)
			lastWave = 0
		end
	end
end

mod.QUEST_PROGRESS = mod.GOSSIP_SHOW

function mod:UPDATE_WORLD_STATES()
	local text = select(3, GetWorldStateUIInfo(4))
	if not text then return end
	local currentWave = tonumber(text:match(L.WaveCheck) or text:match("(%d+)%s*/%s*5%s*$"))
	if currentWave then self:WaveFunction(currentWave) end
end

function mod:OnSync(msg, arg)
	local id = tonumber(arg)
	if msg == "boss" and id and id >= 1 and id <= 4 and id ~= boss then
		boss = id
		lastWave = 0
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 17852 or cid == 17772 then
		lastWave = 0
		timerWave:Cancel()
	elseif cid == 17767 then
		self:SendSync("boss", 2)
	elseif cid == 17808 then
		self:SendSync("boss", 3)
	elseif cid == 17888 then
		self:SendSync("boss", 4)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31538 then
		warnCannibalize:Show()
	elseif args:IsSpellID(319502, 319503) then
		warnBrandofHorror:Show(args.destName)
		if args:IsPlayer() then
			specWarnBrandofHorror:Show()
			yellBrandofHorror:Yell()
			yellBrandofHorrorFade:Countdown(319502)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(319232) then
		self:BossTargetScanner(50640, "Slime", 0.05, 6)
	elseif args:IsSpellID(319502, 319503) and args:IsPlayer() then
		yellBrandofHorrorFade:Cancel()
	end
end

function mod:WaveFunction(currentWave)
	local timer = 0
	if currentWave < 1 or currentWave > 5 then return end
	if currentWave == 1 and lastWave == 5 then lastWave = 0 end
	if currentWave > lastWave then
		table.wipe(NecrGuids)
		if boss == 0 then
			timer = 125
			if self.Options.DetailedWave and boss == 0 then
				if currentWave == 1 then
					warnWave:Show(L.WarnWave_2:format(currentWave, 5, L.Ghoul, 2, L.Necromancer))
				elseif currentWave == 2 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 5, L.Ghoul, 2, L.Fiend, 2, L.Necromancer))
				elseif currentWave == 3 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 2, L.Fiend, 2, L.Necromancer, 1, L.Pudge1))
				elseif currentWave == 4 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 4, L.Fiend, 2, L.Necromancer, 1, L.Pudge2))
				elseif currentWave == 5 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 4, L.Fiend, 3, L.Necromancer, 1, L.Pudge2))
				end
			end

		elseif boss == 1 or boss == 2 then
			timer = 180
			if currentWave == 5 then
				timer = 210
			end
			if self.Options.DetailedWave and (boss == 1 or boss == 0) then
				if currentWave == 1 then
					warnWave:Show(L.WarnWave_2:format(currentWave, 5, L.Ghoul, 2, L.Necromancer))
				elseif currentWave == 2 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 5, L.Ghoul, 2, L.Fiend, 2, L.Necromancer))
				elseif currentWave == 3 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 2, L.Fiend, 2, L.Necromancer, 1, L.Pudge1))
				elseif currentWave == 4 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 4, L.Fiend, 2, L.Necromancer, 1, L.Pudge2))
				elseif currentWave == 5 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 4, L.Fiend, 3, L.Necromancer, 1, L.Pudge2))
				end
			elseif self.Options.DetailedWave and boss == 2 then
				if currentWave == 1 then
					warnWave:Show(L.WarnWave_1:format(currentWave, 10, L.Ghoul))
				elseif currentWave == 2 then
					warnWave:Show(L.WarnWave_2:format(currentWave, 8, L.Ghoul, 4, L.Abomination))
				elseif currentWave == 3 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 4, L.Ghoul, 4, L.Fiend, 4, L.Necromancer))
				elseif currentWave == 4 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 6, L.Fiend, 4, L.Necromancer, 2, L.Banshee))
				elseif currentWave == 5 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 6, L.Ghoul, 4, L.Banshee, 2, L.Necromancer))
				end

			end
			self:SendSync("boss", boss)
		elseif boss == 3 or boss == 4 then
			timer = 135
			if currentWave == 2 or currentWave == 4 then
				timer = 165
			elseif currentWave == 3 then
				timer = 160
			end
			if self.Options.DetailedWave and boss == 3 then
				if currentWave == 1 then
					warnWave:Show(L.WarnWave_4:format(currentWave, 4, L.Ghoul, 4, L.Abomination, 2, L.Necromancer, 2,
						L.Banshee))
				elseif currentWave == 2 then
					warnWave:Show(L.WarnWave_2:format(currentWave, 4, L.Ghoul, 10, L.Gargoyle))
				elseif currentWave == 3 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 6, L.Ghoul, 6, L.Fiend, 2, L.Necromancer))
				elseif currentWave == 4 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 6, L.Fiend, 2, L.Necromancer, 6, L.Gargoyle))
				elseif currentWave == 5 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 4, L.Ghoul, 6, L.Abomination, 4, L.Necromancer))
				end
			elseif self.Options.DetailedWave and boss == 4 then
				if currentWave == 1 then
					warnWave:Show(L.WarnWave_2:format(currentWave, 6, L.Abomination, 6, L.Necromancer))
				elseif currentWave == 2 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 5, L.Ghoul, 8, L.Gargoyle, 1, L.Wyrm))
				elseif currentWave == 3 then
					warnWave:Show(L.WarnWave_2:format(currentWave, 6, L.Ghoul, 8, L.Infernal))
				elseif currentWave == 4 then
					warnWave:Show(L.WarnWave_2:format(currentWave, 6, L.Stalker, 8, L.Infernal))
				elseif currentWave == 5 then
					warnWave:Show(L.WarnWave_3:format(currentWave, 4, L.Abomination, 4, L.Necromancer, 6, L.Stalker))
				end

			end
			self:SendSync("boss", boss)
		end
		timerWave:Start(timer)
		lastWave = currentWave

	end
end

function mod:UNIT_TARGET()
	if self.Options.SetNecromancerIcon then
		local uid = ScanWhitName(L.NecromancerName)
		if uid then
			self:SetIcon(uid, self.vb.NecromancerIcon)
			mod.vb.NecromancerIcon = mod.vb.NecromancerIcon - 1
			if mod.vb.NecromancerIcon < 4 then
				mod.vb.NecromancerIcon = 6
			end
		end
	end
end

function mod:UNIT_HEALTH(unit)
	if lastWave ~= 3 or boss > 1 or UnitName(unit) ~= L.Pudge1 then return end
	local maximum = UnitHealthMax(unit)
	if maximum <= 0 then return end
	local hp = UnitHealth(unit) / maximum
	if hp > 0.01 and hp < 0.15 and self:AntiSpam(3, 1) then
		specWarnSlimeFinal:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end
