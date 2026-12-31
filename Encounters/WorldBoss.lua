-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-WorldBoss", kind = "RAID",
  name = ru and "Мировые боссы и боссы категорий" or "Categories",
  mapId = {946, 914},
  zone = ru and {"Тол'Гарод", "Кошмар Наяву"} or {"Tol'Garod", "A Waking Nightmare"},
  subTabs = ru and {"Тол'Гарод", "Кошмар наяву"} or {"Tol'Garod", "A Waking Nightmare"},
  zonesEN = {"Tol'Garod", "A Waking Nightmare"}, zonesRU = {"Тол'Гарод", "Кошмар Наяву"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Norigorn")

L:SetGeneralLocalization({
	name = "Norigorn"
})

L = DBM:GetModLocalization("Zort")

L:SetGeneralLocalization({
	name = "Zort"
})

L:SetWarningLocalization({
	KnopSv = "Break the chain now!"
})

L:SetMiscLocalization({
	Flame = "Nightmare Flame {rt%d} on %s",
	Razr = "Breaking the chain",
	Sveaz = "Nightmare Chain {rt%d} on %s",
	Zort = "Zort"
})

L:SetOptionLocalization({
	SetIconOnSveazTarget = "Mark chain targets",
	SetIconOnFlameTarget = "Mark flame targets",
	AnnounceFlame = "Announce flame targets",
	RangeFrame = "Show range frame",
	AnnounceKnopk = "Announce when to break the chain",
	AnnounceOFF = "Announce chain removal",
	AnnounceSveaz = "Announce chain targets",
	Testicepi = "Show chain warnings"
})

L = DBM:GetModLocalization("Zort")
L:SetWarningLocalization({
	Cowardice = "Seal of Cowardice - attack the boss and spread 6 yards!"
})
L:SetOptionLocalization({
	Cowardice = "Seal of Cowardice - attack the boss and spread 6 yards!"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Norigorn")

L:SetGeneralLocalization {
	name = "Норигорн"
}

L = DBM:GetModLocalization("Zort")

L:SetGeneralLocalization {
	name = "Зорт (Вне категории)"
}

L:SetWarningLocalization {
	KnopSv = "Нажмите кнопку (Разорвать связь!)",
	Hp1    = "ХП БОССА МЕНЬШЕ 73%",
	Hp2    = "ХП БОССА МЕНЬШЕ 43%",
	Hp3    = "4 ФАЗА 4 ФАЗА"
}

L:SetMiscLocalization {
	Pechat = "Печать: Предательство {rt%d} установлена на %s",
	Flame  = "Пламя Кошмаров {rt%d} установлена на %s",
	Razr   = "Разрываю цепь",
	Sveaz  = "Кошмарная цепь {rt%d} установлена на %s",
	Lic    = "Лик Зорта",
	Shup   = "Щупальце-плеть Зорта",
	Cudo   = "Чудовищное щупальце Зорта",
	Zort   = "Зорт",
	Tree   = "Чудовищные деревья"
}
L:SetOptionLocalization {
	SetIconOnSveazTarget = "Устанавливать метки на цели заклинания $spell:314606",
	SetIconOnFlameTarget = "Устанавливать метки на цели заклинания $spell:307839",
	AnnounceFlame        = "Объявлять игроков, на кого установлена метка $spell:307839, в рейд чат",
	RangeFrame           = "Показывать окно проверки дистанции(6/12/20)",
	AnnounceKnopk        = "Сказать в белый чат об нажитии кнопки",
	AnnounceOFF          = "Отключить оповещение о нажатии",
	AnnounceSveaz        = "Объявить игрока на которого установлена метка $spell:314606, в рейд чат",
	Testicepi            = "Тест цепей"
}

L = DBM:GetModLocalization("Zort")
L:SetWarningLocalization({
	Cowardice = "|cff71d5ff|Hspell:307834|hПечать: Трусость|h|r Бей босcа - Держи радиус 6 метров!"
})
L:SetOptionLocalization({
	Cowardice = "|cff71d5ff|Hspell:307834|hПечать: Трусость|h|r Бей босcа - Держи радиус 6 метров!"
})
end
loadModule(pack.modId, pack.private)
end

-- TolGarodeNorigorn/Norigorn.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Norigorn", addon, 1)
local L   = mod:GetLocalizedStrings()
local CL  = DBM_COMMON_L

mod:SetRevision("20261220000000")
mod:SetCreatureID(70010)
mod:SetMinCombatTime(10)

mod:RegisterCombat("combat", 70010)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317274 317624 317275",
	"SPELL_CAST_SUCCESS 317266 317278 317279",
	"SPELL_AURA_APPLIED 317624 317273",
	"SPELL_SUMMON 317267"
)

mod:AddTimerLine(L.name)
local timerCDseti    = mod:NewCDTimer(10, 317274, nil, nil, nil, 3)
local timerseti      = mod:NewCastTimer(2, 317274)
local timerStaktimer = mod:NewBuffActiveTimer(30, 317273, nil, "Healer|Tank", nil, 5, nil, CL.TANK_ICON)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local warnseti    = mod:NewCastAnnounce(317274, 2)

local warnzemlea  = mod:NewCastAnnounce(317624, 1.5)

local timerShpili = mod:NewCDTimer(60, 317267, nil, nil, nil, 3)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))

local warnEarthSoon              = mod:NewSoonAnnounce(317266, 2)
local warnCreatSoon              = mod:NewSoonAnnounce(317278, 2)
local warnDistruptSoon           = mod:NewSoonAnnounce(317279, 2)

local specWarnCrushingEarthquake = mod:NewSpecialWarningMove(317624, nil, nil, nil, 1, 2)
local specWarnEarth              = mod:NewSpecialWarningSwitch(317266, "-Healer", nil, nil, 1, 2)
local specWarnCreat              = mod:NewSpecialWarningSwitch(317278, "-Healer", nil, nil, 1, 2)
local specWarnDistrupt           = mod:NewSpecialWarningSwitch(317279, "-Healer", nil, nil, 1, 2)

local timerCDEarth               = mod:NewCDTimer(90, 317266, nil, nil, nil, 2)
local timerCDCreat               = mod:NewCDTimer(90, 317278, nil, nil, nil, 5)
local timerCDDistrupt            = mod:NewCDTimer(90, 317279, nil, nil, nil, 3)
local timerzemio                 = mod:NewCDTimer(100, 317624, nil, nil, nil, 4)

mod:AddTimerLine(DBM_COMMON_L.INTERMISSION)

local timerAcceptanceNature = mod:NewCastTimer(62, 317275)

function mod:OnCombatStart(_)
	DBM:FireCustomEvent("DBM_EncounterStart", 70010, "Norigorn")
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(10)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 70010, "Norigorn", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	warnEarthSoon:Cancel()
	timerCDEarth:Stop()
	warnCreatSoon:Cancel()
	timerCDCreat:Stop()
	warnDistruptSoon:Cancel()
	timerCDDistrupt:Stop()
	timerzemio:Stop()
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(317274) then
		warnseti:Show()
		timerseti:Start()
		timerCDseti:Start()
	elseif args:IsSpellID(317624) then
		warnzemlea:Show()
		timerzemio:Start()
	elseif args:IsSpellID(317275) then
		timerAcceptanceNature:Start()
		warnEarthSoon:Cancel()
		timerCDEarth:Stop()
		warnCreatSoon:Cancel()
		timerCDCreat:Stop()
		warnDistruptSoon:Cancel()
		timerCDDistrupt:Stop()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(317266) then
		specWarnEarth:Show()
		warnEarthSoon:Schedule(55)
		timerCDEarth:Start()
	elseif args:IsSpellID(317278) then
		specWarnCreat:Show()
		warnCreatSoon:Schedule(55)
		timerCDCreat:Start()
	elseif args:IsSpellID(317279) then
		specWarnDistrupt:Show()
		warnDistruptSoon:Schedule(55)
		timerCDDistrupt:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(317624) then
		if args:IsPlayer() then
			specWarnCrushingEarthquake:Show()
		end
	elseif args:IsSpellID(317273) then
		timerStaktimer:Start(args.destName)
	end
end

function mod:SPELL_SUMMON(args)
	local spellId = args.spellId
	if spellId == 317267 then
		timerShpili:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AWakingNightmare/Zort.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Zort", addon, 2)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(50702)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat", 50702)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 307829 307820 307818 307817 308520 307852 308512 307845 307844",
	"SPELL_CAST_SUCCESS 308520 307834 318956",
	"SPELL_AURA_APPLIED 307815 307839 307842 308512 307861 308517 308620 308515 307834 307833",
	"SPELL_AURA_APPLIED_DOSE 307815 307839 307842 308512 308517 307861 308620 308515 307834 307833",
	"SPELL_AURA_REMOVED 307839 308516 308517 318956 307861",
	"SPELL_INTERRUPT 307829",
	"CHAT_MSG_SAY",
	"UNIT_HEALTH"
)

mod:AddTimerLine(L.name)

local warnFlame               = mod:NewTargetAnnounce(307839, 2)
local warnFlame2              = mod:NewTargetAnnounce(307861, 2)
local warnSveaz               = mod:NewTargetAnnounce(308620, 3)

local warnInternalbleeding    = mod:NewStackAnnounce(307833, 2, nil, "Tank|Healer")

local specWarnBreathNightmare = mod:NewSpecialWarningDispel(308512, "RemoveDisease", nil, nil, 1, 6)

local specWarnRazrsveaz       = mod:NewSpecialWarning("KnopSv", 3)
local specCowardice           = mod:NewSpecialWarning(
	"Cowardice"
	, 3)

local specWarnshkval          = mod:NewSpecialWarningGTFO(307821, nil, nil, nil, 1, 2)
local specWarnTraitor         = mod:NewSpecialWarningStack(307814, nil, 2, nil, nil, 1, 6)
local specWarnReturnInterrupt = mod:NewSpecialWarningInterrupt(307829, "HasInterrupt", nil, 2, 1, 2)

local specWarnFlame           = mod:NewSpecialWarningMoveAway(307839, nil, nil, nil, 3, 2)
local specWarnFlame2          = mod:NewSpecialWarningMoveAway(307861, nil, nil, nil, 3, 2)
local specWarnSveaz           = mod:NewSpecialWarningYou(308620, nil, nil, nil, 3, 2)
local yellFlame               = mod:NewYell(307839)
local yellFlameFade           = mod:NewShortFadesYell(307839)
local yellFlame2              = mod:NewYell(307861)
local yellFlameFade2          = mod:NewShortFadesYell(307861)
local yellCastsvFade          = mod:NewShortFadesYell(308520)

local timerInternalbleeding   = mod:NewCDTimer(26, 307833)
local timerSveazi             = mod:NewCDTimer(28, 308620, nil, nil, nil, 2)
local timerkik                = mod:NewCDTimer(15, 307829, nil, nil, nil, 3)
local timerShkval             = mod:NewCDTimer(20, 307821, nil, nil, nil, 3)
local timerCowardice          = mod:NewCDTimer(33, 307834)

local timerBreathNightmare    = mod:NewCDTimer(42, 308512, nil, nil, nil, 1, nil, nil, nil, 1)
local timerAmonstrousblow     = mod:NewCDTimer(15, 307845)
local timerCDChep             = mod:NewCDTimer(6, 308520)

mod:AddTimerLine(DBM_COMMON_L.ADDS)
local warnNightmare			  	= mod:NewCastAnnounce(307844, 2, 1, nil,"Tank")
local warnPriziv  				= mod:NewCastAnnounce(307852, 3)

local timerNightmare		  	= mod:NewCDTimer(10, 307844, nil, "Tank")
local timerPriziv 				= mod:NewCDTimer(120, 307852, nil, nil, nil, 4)

mod:AddSetIconOption("SetIconOnSveazTarget", 314606, true, true, { 5, 6, 7 })
mod:AddSetIconOption("SetIconOnFlameTarget", 307839, true, true, { 1, 2 })
mod:AddBoolOption("AnnounceSveaz", false)
mod:AddBoolOption("AnnounceFlame", false)
mod:AddBoolOption("AnnounceKnopk", false)
mod:AddBoolOption("Testicepi", true)
mod:AddBoolOption("AnnounceOFF", false)
mod:AddBoolOption("RangeFrame", true)

mod:AddNamePlateOption("Nameplate1", 307839, true)

local SveazTargets = {}
local FlameTargets = {}
mod.vb.FlameIcons = 2
mod.vb.SveazIcons = 7

local function warnSveazTargets(self)
	warnSveaz:Show(table.concat(SveazTargets, "<, >"))
	table.wipe(SveazTargets)
	self.vb.SveazIcons = 7
end

local function warnFlameTargets(self)
	warnFlame:Show(table.concat(FlameTargets, "<, >"))
	table.wipe(FlameTargets)
end
local function warnFlameTargets2(self)
	warnFlame2:Show(table.concat(FlameTargets, "<, >"))
	table.wipe(FlameTargets)
end

function mod:OnCombatStart(delay)

	DBM:FireCustomEvent("DBM_EncounterStart", 50702, "Zort")
	self:SetStage(1)

	self.vb.SveazIcons = 7
	timerkik:Start(-delay)
	timerShkval:Start(-delay)

	self.AllThreeDead = 0
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 50702, "Zort", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
	DBM.BossHealth:Clear()

end

function mod:SPELL_CAST_START(args)
	local stage = mod:GetStage()
	if args:IsSpellID(307829) then

		timerkik:Start()
		specWarnReturnInterrupt:Show()
	elseif args:IsSpellID(307820, 307818, 307817) then

		timerShkval:Start()
		specWarnshkval:Show(args.spellName)
	elseif args:IsSpellID(308520) then
		yellCastsvFade:Countdown(308520)
	elseif args:IsSpellID(307852) and self:AntiSpam(2) then
		warnPriziv:Show()
		timerPriziv:Start()
	elseif args:IsSpellID(308512) then
		specWarnBreathNightmare:Show(args.destName)
		timerBreathNightmare:Start(stage == 5 and 30 or 42)
	elseif args:IsSpellID(307845) then
		timerAmonstrousblow:Start()
		elseif args:IsSpellID(307844) and self:AntiSpam(2) then
			warnNightmare:Show()
            timerNightmare:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(308520) then
		timerCDChep:Start()
		if mod.Options.AnnounceKnopk then
			SendChatMessage(L.Razr, "SAY")
		end
	elseif args:IsSpellID(307834) then
		timerCowardice:Start()
	elseif args:IsSpellID(318956) then
		mod:SetStage(3)
		self:NewPhaseAnnounce(3)
		timerCowardice:Cancel()
		timerPriziv:Start(10)
		timerSveazi:Start(20)
		timerAmonstrousblow:Start(24)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local amount = args.amount or 1
	if args:IsSpellID(307815) and amount >= 2 then
		if args:IsPlayer() then
			specWarnTraitor:Show(args.amount)
			specWarnTraitor:Play("stackhigh")
		end
	elseif args:IsSpellID(307839, 307842) then
		FlameTargets[#FlameTargets + 1] = args.destName
		if self.Options.SetIconOnFlameTarget and self.vb.FlameIcons > 0 then
			self:SetIcon(args.destName, self.vb.FlameIcons, 10)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 307839)
		end
		self.vb.FlameIcons = self.vb.FlameIcons - 1
		self:Unschedule(warnFlameTargets)
		self:Schedule(0.3, warnFlameTargets, self)
		if args:IsPlayer() then
			specWarnFlame:Show()
			yellFlame:Yell()
			yellFlameFade:Countdown(307839)
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(12)
			end
		end
	elseif args:IsSpellID(308512) and self:AntiSpam(3) then
		specWarnBreathNightmare:Show()
	elseif args:IsSpellID(307861) then
		FlameTargets[#FlameTargets + 1] = args.destName
		if self.Options.SetIconOnFlameTarget and self.vb.FlameIcons > 0 then
			self:SetIcon(args.destName, self.vb.FlameIcons, 10)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 307839)
		end
		self.vb.FlameIcons = self.vb.FlameIcons - 1
		self:Unschedule(warnFlameTargets2)
		self:Schedule(0.3, warnFlameTargets2, self)
		if args:IsPlayer() then
			specWarnFlame2:Show()
			yellFlame2:Yell()
			yellFlameFade2:Countdown(307861)
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(20)
			end
		end
	elseif args:IsSpellID(308517, 308620, 308515) then
		SveazTargets[#SveazTargets + 1] = args.destName
		if self.Options.SetIconOnSveazTarget and self.vb.SveazIcons > 0 then
			self:SetIcon(args.destName, self.vb.SveazIcons, 10)
		end
		self.vb.SveazIcons = self.vb.SveazIcons - 1
		self:Unschedule(warnSveazTargets)
		self:Schedule(0.3, warnSveazTargets, self)
		timerSveazi:Start()
		if args:IsPlayer() then
			specWarnSveaz:Show()
		end
	elseif args:IsSpellID(307834) then
		if args:IsPlayer() then
			specCowardice:Show()
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(6)
			end
		end
	elseif args:IsSpellID(307833) then
		timerInternalbleeding:Start()
		warnInternalbleeding:Show(args.destName, amount)
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(307839, 307861) then
		self.vb.FlameIcons = 2
		if self.Options.SetIconOnFlameTarget then
			self:SetSortedIcon("roster", args.destName, 7, 8)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 307839)
		end
	elseif args:IsSpellID(308516, 308517) then
		if self.Options.SetIconOnSveazTarget then
			self:SetSortedIcon("roster", args.destName, 6, 8)
		end
	end
end

function mod:CHAT_MSG_SAY(msg)
	if strmatch(msg, L.Razr) and mod.Options.AnnounceOFF then
		specWarnRazrsveaz:Show()
	end
end

function mod:SPELL_INTERRUPT(args)
	if args:IsSpellID(307829) then
		timerkik:Start()
		specWarnReturnInterrupt:Show()
	end
end

function mod:UNIT_HEALTH()
	local stage = mod:GetStage()
	if stage == 0 then
		mod:SetStage(1)
	elseif stage and stage ~= 0 and UnitAffectingCombat("player") then
		if stage == 1 then
			local hp = DBM:GetBossHPByUnitID("boss3")
			if hp and hp <= 1 then
				self:NextStage()
			end
		elseif stage == 2 then
			local hp = DBM:GetBossHPByUnitID("boss2")
			if hp and hp <= 1 then
				self:NextStage()
			end
		elseif stage == 3 then
			local hp = DBM:GetBossHPByUnitID("boss4")
			if hp and hp <= 1 then
				self:NextStage()
			end
		elseif stage == 4 then
			if UnitExists("boss2") then
				if DBM:GetBossHPByUnitID("boss2") < 1 and DBM:GetBossHPByUnitID("boss3") < 1 and DBM:GetBossHPByUnitID("boss4") < 1 then
					self:NextStage()
				end
			end
		end

	end
end
end
loadModule(pack.modId, pack.private)
end
