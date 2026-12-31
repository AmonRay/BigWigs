-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-TolGarodePrison", kind = "RAID",
  name = ru and "Тол'Гародская тюрьма" or "Tol'Garod Prison",
  mapId = {955},
  zone = ru and {"Тол'Гародская тюрьма"} or {"Tol'Garod Prison"},
  subTabs = ru and {} or {},
  zonesEN = {"Tol'Garod Prison"}, zonesRU = {"Тол'Гародская тюрьма"},
})

-- localization.en.lua
do
local function loadModule(...)
local L = DBM:GetModLocalization("Gogonash")
L:SetGeneralLocalization { name = "Gogonash" }
L:SetOptionLocalization {
	SetIconMarkofFilthTargets = "Set icons on $spell:317544 targets",
	AnnounceMarkofFilth = "Announce targets of $spell:317544",
	BossHealthFrame = "Show boss health"
}
L:SetMiscLocalization { MarkofFilthIcon = "Mark of Filth {rt%d} on %s" }

L = DBM:GetModLocalization("Ctrax")
L:SetGeneralLocalization { name = "Ctrax the Mind Devourer" }
L:SetWarningLocalization { Immersion = "Run into the shadow well!" }
L:SetOptionLocalization {
	BossHealthFrame = "Show boss health",
	PowerPercent = "Boss energy",
	Immersion = "Warn to enter the shadow well for $spell:317604"
}
L:SetMiscLocalization { PowerPercent = "Boss energy" }

L = DBM:GetModLocalization("MagicEater")
L:SetGeneralLocalization { name = "Magic Devourer" }
L:SetMiscLocalization { Puk = "The Devourer snaps its jaws furiously!" }
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Gogonash")

L:SetGeneralLocalization {
	name = "Гогонаш"
}

L:SetOptionLocalization({
	AnnounceMarkofFilth = "Объявлять цели $spell:317544 в рейде",
	SetIconMarkofFilthTargets = "Устанавливать иконки на цели $spell:317544",
	BossHealthFrame           = "Показывать здоровье босса"
})

L:SetMiscLocalization {
	MarkofFilthIcon = "Метка скверны {rt%d} установлена на: %s"
}

L = DBM:GetModLocalization("Ctrax")

L:SetGeneralLocalization {
	name = "Поглотитель разума Ктракс"
}

L:SetWarningLocalization {
	Immersion = "Бегите в теневой колодец!"
}

L:SetOptionLocalization {
	BossHealthFrame = "Показывать здоровье босса",
	PowerPercent    = "Энергия босса",
	Immersion       = "Спец-предупреждение 'Бегите в теневой колодец' при $spell:317604"
}

L:SetMiscLocalization {
	PowerPercent = "Энергия босса"
}

L = DBM:GetModLocalization("MagicEater")

L:SetGeneralLocalization {
	name = "Пожиратель магии"
}

L:SetMiscLocalization {
	Puk = "Пожиратель яростно клацает пастями!"
}
end
loadModule(pack.modId, pack.private)
end

-- Ctrax.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Ctrax", addon)

local CL = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(84002)
mod:RegisterCombat("combat", 84002)
mod:SetUsedIcons(4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317579 317596 317571 317604",

	"SPELL_AURA_APPLIED 317593 317594 317737 317738 317595 317565",
	"SPELL_AURA_APPLIED_DOSE 317594 317595 317565",
	"SPELL_AURA_REMOVED 317593 317594 317737 317738 317565",
	"SPELL_SUMMON 317567",
	"UNIT_HEALTH"
)

local warnPhase2Soon   = mod:NewPrePhaseAnnounce(2)
local warnPhase2       = mod:NewPhaseAnnounce(2)
local warnAncientCurse = mod:NewTargetAnnounce(317594, 3)
local warnSphere       = mod:NewSpellAnnounce(317567, 2)
local warnBreath       = mod:NewSpellAnnounce(317571, 2, nil, "Healer")

local specwarnEscapingDarkness = mod:NewSpecialWarningCast(317579, nil, nil, nil, 2, 2)
local specWarnAncientCurseYou  = mod:NewSpecialWarningMoveAway(317594, nil, nil, nil, 3, 2)
local specWarnWell             = mod:NewSpecialWarningMove(317595, nil, nil, nil, 2, 1)
local yellAncientCurse         = mod:NewYell(317594)
local yellAncientCurseFade     = mod:NewShortFadesYell(317594)
local specWarnImmersion        = mod:NewSpecialWarning("Immersion", nil, nil, nil, 2, 1)

local timerBreathCD         = mod:NewCDTimer(24, 317571, nil, nil, nil, 2)
local timerEscapingDarkness = mod:NewCDTimer(35, 317579, nil, nil, nil, 2, nil, CL.DEADLY_ICON)
local timerdar              = mod:NewCDTimer(8, 317601, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local timerRegionofDarkness = mod:NewCDTimer(35, 317596, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local timerCurse            = mod:NewTargetTimer(5, 317594, nil, nil, nil, 2)
local timerAncientCurse     = mod:NewCDTimer(23, 317594, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local timerMark             = mod:NewTargetTimer(10, 317565, nil, nil, nil, 2)
local timerImmersion        = mod:NewCastTimer(5, 317604, nil, nil, nil, 7)

local warned_P1 = false
local warned_P2 = false
local CurseTargets = {}
mod.vb.CurseIcon = 7

mod:AddInfoFrameOption(317579, false)
mod:AddSetIconOption("SetIconOnMark", 317565, true, true, { 8 })
mod:AddSetIconOption("SetIconOnCurse", 317594, true, true, { 4, 5, 6, 7 })
mod:AddNamePlateOption("Nameplate1", 317594, true)

local function CurseIcons(self)
	table.wipe(CurseTargets)
	self.vb.CurseIcon = 7
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 84002, "Ctrax")
	warned_P1, warned_P2 = false, false
	CurseIcons(self)
	timerEscapingDarkness:Start(35 - delay)
	if self.Options.InfoFrame then DBM.InfoFrame:Show(1, "enemypower", 1) end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 84002, "Ctrax", wipe)
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(317579) then
		specwarnEscapingDarkness:Show()
		timerEscapingDarkness:Start()
	elseif args:IsSpellID(317596) then
		timerRegionofDarkness:Start()
	elseif args:IsSpellID(317571) then
		warnBreath:Show()
		timerBreathCD:Start()
	elseif args:IsSpellID(317604) then
		specWarnImmersion:Show()
		timerImmersion:Start()
		specWarnImmersion:Play("runaway")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(317593, 317594, 317737, 317738) then
		CurseTargets[#CurseTargets + 1] = args.destName
		if self.Options.SetIconOnCurse and self.vb.CurseIcon > 0 then
			self:SetIcon(args.destName, self.vb.CurseIcon)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 317594)
		end
		warnAncientCurse:Show(args.destName)
		timerAncientCurse:Start()
		if args:IsPlayer() then
			timerCurse:Start(args.destName)
			specWarnAncientCurseYou:Show()
			yellAncientCurse:Yell()
			yellAncientCurseFade:Countdown(spellId)
		end
		self.vb.CurseIcon = self.vb.CurseIcon - 1
		self:Unschedule(CurseIcons)
		self:Schedule(0.1, CurseIcons, self)
	elseif args:IsSpellID(317595) and self:AntiSpam(3) then
		if args:IsPlayer() then
			specWarnWell:Show()
		end
	elseif args:IsSpellID(317565) then
		timerMark:Start(args.destName)
		if self.Options.SetIconOnMark then
			self:SetIcon(args.destName, 8, 10)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(317567) then
		warnSphere:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(317593, 317594, 317737, 317738) then
		if self.Options.SetIconOnCurse then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 317594)
		end
	elseif args:IsSpellID(317565) then
		if self.Options.SetIconOnMark then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not warned_P1 and self:GetUnitCreatureId(uId) == 84002 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.53 and
		mod:IsDifficulty("heroic25") then
		warned_P1 = true
		warnPhase2Soon:Show()
	elseif not warned_P2 and self:GetUnitCreatureId(uId) == 84002 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.50 and
		mod:IsDifficulty("heroic25") then
		warned_P2 = true
		warnPhase2:Show()
		self:SetStage(2)
		timerEscapingDarkness:Cancel()
		timerdar:Start()
		timerRegionofDarkness:Start(15)
		timerAncientCurse:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Gogonash.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Gogonash", addon)

local CL  = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(84000)
mod:SetUsedIcons(7, 8)

mod:RegisterCombat("combat", 84000)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317549 317548 317541",
	"SPELL_CAST_SUCCESS 317543 317540",
	"SPELL_AURA_APPLIED 317544 317542",
	"SPELL_AURA_APPLIED_DOSE 317544 317542",
	"SPELL_AURA_REMOVED 317544"
)

local warnLightningofFilth = mod:NewSpellAnnounce(317549, 2)
local warnMarkofFilth      = mod:NewTargetAnnounce(317544, 2)
local warnFlesh            = mod:NewStackAnnounce(317542, 3, nil, "Tank")

local specwarnPrimalHorror        = mod:NewSpecialWarningLookAway(317548, nil, nil, nil, 2, 2)
local specWarnMarkofFilthRun      = mod:NewSpecialWarningRun(317544, nil, nil, nil, 1, 2)
local yellMarkofFilth             = mod:NewYell(317544)
local yellMarkofFilthFade         = mod:NewShortFadesYell(317544)
local specWarnEndlessflameofFilth = mod:NewSpecialWarningDispel(317540, "MagicDispeller", nil, nil, 1, 2)

local LightningofFilthCast = mod:NewCastTimer(1, 317549, nil, nil, nil, 2)
local PrimalHorrorCast     = mod:NewCastTimer(1.84, 317548, nil, nil, nil, 2)
local CrushingBlowCast     = mod:NewCastTimer(2.5, 317541, nil, nil, nil, 2)
local MarkofFilthBuff      = mod:NewBuffActiveTimer(5, 317544, nil, nil, nil, 2)

local timerFleshCD             = mod:NewCDTimer(35, 317542, nil, nil, nil, 5)
local timerLightningofFilth    = mod:NewCDTimer(15, 317549, nil, nil, nil, 3)
local timerPrimalHorror        = mod:NewCDTimer(30, 317548, nil, nil, nil, 4, nil, CL.IMPORTANT_ICON, nil, 1)
local timerCrushingBlowCD      = mod:NewCDTimer(30, 317541, nil, nil, nil, 2, nil, CL.DEADLY_ICON)
local timerStrikingBlow        = mod:NewCDTimer(10, 317543, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerMarkofFilth         = mod:NewCDTimer(19, 317544, nil, nil, nil, 4, nil, CL.IMPORTANT_ICON)
local timerEndlessflameofFilth = mod:NewCDTimer(18.5, 317540, nil, nil, nil, 4, nil, CL.MAGIC_ICON)

mod:AddSetIconOption("SetIconMarkofFilthTargets", 317544, true, true, { 7, 8 })
mod:AddBoolOption("AnnounceMarkofFilth", false)
mod:AddBoolOption("BossHealthFrame", true, "misc")

local MarkTargets = {}
local MarkofFilthIcon = 8

local function SetMarkIcons(self)
	warnMarkofFilth:Show(table.concat(MarkTargets, "<, >"))
	table.wipe(MarkTargets)
	MarkofFilthIcon = 8
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 84000, "Gogonash")
	table.wipe(MarkTargets)
	MarkofFilthIcon = 8
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 84000, "Gogonash", wipe)
	timerStrikingBlow:Stop()
	timerLightningofFilth:Stop()
	timerMarkofFilth:Stop()
	timerPrimalHorror:Stop()
	timerCrushingBlowCD:Stop()
	timerFleshCD:Stop()
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(317549) then
		warnLightningofFilth:Show()
		LightningofFilthCast:Start()
		timerLightningofFilth:Start()
	elseif args:IsSpellID(317548) then
		specwarnPrimalHorror:Show()
		PrimalHorrorCast:Start()
		timerPrimalHorror:Start()
	elseif args:IsSpellID(317541) then
		CrushingBlowCast:Start()
		timerCrushingBlowCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(317543) then
		timerStrikingBlow:Start()
	elseif args:IsSpellID(317540) then
		specWarnEndlessflameofFilth:Show()
		timerEndlessflameofFilth:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)

	if args:IsSpellID(317544) then
		MarkTargets[#MarkTargets + 1] = args.destName
		if self.Options.SetIconMarkofFilthTargets and MarkofFilthIcon > 0 then
			self:SetIcon(args.destName, MarkofFilthIcon)
		end
		MarkofFilthBuff:Start()
		timerMarkofFilth:Start()
		if args:IsPlayer() then
			specWarnMarkofFilthRun:Show()
			yellMarkofFilth:Yell()
			yellMarkofFilthFade:Countdown(317544)
		end
		MarkofFilthIcon = MarkofFilthIcon - 1
		self:Unschedule(SetMarkIcons)
		self:Schedule(0.1, SetMarkIcons, self)
	elseif args:IsSpellID(317542) then
		local amount = args.amount or 1
		warnFlesh:Show(args.destName, amount)
		timerFleshCD:Start()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)

	if args:IsSpellID(317544) then
		if self.Options.SetIconMarkofFilthTargets then
			self:RemoveIcon(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MagicEater.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("MagicEater", addon)

mod:SetRevision("20261219000000")
mod:SetCreatureID(84017)
mod:SetUsedIcons(6, 7, 8)

mod:RegisterCombat("combat", 84017)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317673 317674 317743 317657 317660 317741 317742 317685",
	"SPELL_AURA_APPLIED 317641 317645 317681 317683 317662 317666 317650 317653",
	"SPELL_AURA_REMOVED 317662 317666",
	"SPELL_SUMMON 317685"
)

local warnActivationDark   = mod:NewSpellAnnounce(317650, 3)
local warnShelling         = mod:NewSpellAnnounce(317685, 3)
local warnActivationFel    = mod:NewSpellAnnounce(317653, 3)
local warnOverloadDark     = mod:NewTargetAnnounce(317662, 2)
local warnOverloadFel      = mod:NewTargetAnnounce(317666, 2)
local warnShocking         = mod:NewSpellAnnounce(317673, 3)
local warnMagic            = mod:NewTargetAnnounce(317675, 1)
local warnFlashDark        = mod:NewSpellAnnounce(317657, 2)
local warnFlashFel         = mod:NewSpellAnnounce(317660, 2)

local specShockingMoveAway = mod:NewSpecialWarningMoveAway(317673, "Melee", nil, nil, 4, 1)
local specWarnFelYou       = mod:NewSpecialWarningYou(317666, nil, nil, nil, 4, 1)
local specWarnFelMoveTo    = mod:NewSpecialWarningMoveTo(317666, nil, nil, nil, 3, 1)
local specWarnDarkYou      = mod:NewSpecialWarningYou(317662, nil, nil, nil, 4, 1)
local specWarnDarkMoveTo   = mod:NewSpecialWarningMoveTo(317662, nil, nil, nil, 3, 1)
local specWarnEnveloping   = mod:NewSpecialWarningKeepMove(317641, nil, nil, nil, 1, 1)
local specWarnSpilling     = mod:NewSpecialWarningStopMove(317645, nil, nil, nil, 1, 1)
local specWarnShadow       = mod:NewSpecialWarningCast(317674, nil, nil, nil, 2, 2)
local specWarnShelling     = mod:NewSpecialWarningDodge(317685, nil, nil, nil, 1, 1)

local timerShockingCD      = mod:NewCDTimer(35, 317673, nil, nil, nil, 3)
local timerDarkCD          = mod:NewCDTimer(20, 317650, nil, nil, nil, 4)
local timerFelCD           = mod:NewCDTimer(20, 317653, nil, nil, nil, 4)
local timerShadowCD        = mod:NewCDTimer(39, 317674, nil, nil, nil, 2)
local timerMagicCD         = mod:NewCDTimer(50, 317675, nil, "Tank", nil, 5)
local timerOverloadDark    = mod:NewBuffActiveTimer(8, 317650, nil, nil, nil, 7)
local timerOverloadFel     = mod:NewBuffActiveTimer(8, 317653, nil, nil, nil, 7)
local timerShellingCast    = mod:NewCastTimer(2, 317685, nil, nil, nil, 7)
local timerShellingCD      = mod:NewCDTimer(83, 317685, nil, nil, nil, 7)
local timerDarkFlashCD     = mod:NewCDTimer(32, 317657, nil, nil, nil, 7)
local timerFelFlashCD      = mod:NewCDTimer(32, 317660, nil, nil, nil, 7)

local DarkTargets          = {}
local FelTargets           = {}
local DarkIcons            = 8
local FelIcons             = 8

mod:AddSetIconOption("SetIconOnDarkTargets", 317662, true, true, { 6, 7, 8 })
mod:AddSetIconOption("SetIconOnFelTargets", 317666, true, true, { 6, 7, 8 })

mod:AddRangeFrameOption(8, nil, true)
mod:AddNamePlateOption("Nameplate1", 317662, true)
mod:AddNamePlateOption("Nameplate2", 317666, true)

local function DarkWarnIcons(self)
	warnOverloadDark:Show(table.concat(DarkTargets, "<, >"))
	table.wipe(DarkTargets)
	DarkIcons = 8
end

local function FelWarnIcons(self)
	warnOverloadFel:Show(table.concat(FelTargets, "<, >"))
	table.wipe(FelTargets)
	FelIcons = 8
end

mod:SetStage(0)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 84017, "MagicEater")
	table.wipe(DarkTargets)
	table.wipe(FelTargets)
	DarkIcons, FelIcons = 8, 8
	timerShockingCD:Start(34 - delay)
	timerShadowCD:Start(39 - delay)
	timerShellingCD:Start(60 - delay)
	timerMagicCD:Start(49 - delay)
	timerDarkCD:Start(20 - delay)
	timerDarkFlashCD:Start(32 - delay)
	timerFelFlashCD:Start(32 - delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 84017, "MagicEater", wipe)
	timerShockingCD:Stop()
	timerShadowCD:Stop()
	timerMagicCD:Stop()
    timerDarkFlashCD:Stop()
    timerFelFlashCD:Stop()
	DBM.RangeCheck:Hide()
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(317673, 317743) then
		specShockingMoveAway:Show()
		warnShocking:Show()
		timerShockingCD:Start()
	elseif args:IsSpellID(317674) then
		specWarnShadow:Show()
		timerShadowCD:Start()
	elseif args:IsSpellID(317685) then
		warnShelling:Show()
		timerShellingCast:Start()
    elseif args:IsSpellID(317657, 317741) then
        warnFlashDark:Show()
        timerFelFlashCD:Start()
    elseif args:IsSpellID(317660, 317742) then
        warnFlashFel:Show()
        timerDarkFlashCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)

	if args:IsSpellID(317641) then
		if args:IsPlayer() then
			specWarnEnveloping:Show()
		end
	elseif args:IsSpellID(317645) then
		if args:IsPlayer() then
			specWarnSpilling:Show()
		end
	elseif args:IsSpellID(317681, 317683) then
		warnMagic:Show(args.destName)
		timerMagicCD:Start(args.destName)
	elseif args:IsSpellID(317662) then
		DarkTargets[#DarkTargets + 1] = args.destName
		if self.Options.SetIconOnDarkTargets and DarkIcons > 0 then
			self:SetIcon(args.destName, DarkIcons)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 317662)
		end
		if args:IsPlayer() then
			specWarnDarkYou:Show()
		elseif self:CheckNearby(20, args.destName) then
			specWarnDarkMoveTo:Show(args.destName)
		end
		timerOverloadDark:Start(args.destName)
		warnOverloadDark:Show(args.destName)
		DarkIcons = DarkIcons - 1
		self:Unschedule(DarkWarnIcons)
		self:Schedule(0.1, DarkWarnIcons, self)
	elseif args:IsSpellID(317666) then
		FelTargets[#FelTargets + 1] = args.destName
		if self.Options.SetIconOnFelTargets and FelIcons > 0 then
			self:SetIcon(args.destName, FelIcons)
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 317666)
		end
		timerOverloadFel:Start(args.destName)
		if args:IsPlayer() then
			specWarnFelYou:Show()
		elseif self:CheckNearby(20, args.destName) then
			specWarnFelMoveTo:Show(args.destName)
		end
		warnOverloadFel:Show(args.destName)
		FelIcons = FelIcons - 1
		self:Unschedule(FelWarnIcons)
		self:Schedule(0.1, FelWarnIcons, self)
	elseif args:IsSpellID(317650) and self:AntiSpam(3) then
		warnActivationDark:Show()
		timerFelCD:Start()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(8)
		end
	elseif args:IsSpellID(317653) and self:AntiSpam(3) then
		warnActivationFel:Show()
		timerDarkCD:Start()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(8)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(317662) then
		if self.Options.SetIconOnDarkTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 317662)
		end
	elseif args:IsSpellID(317666) then
		if self.Options.SetIconOnFelTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 317666)
		end
	end
end

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(317685) then
		specWarnShelling:Show()
		specWarnShelling:Play("watchstep")
		timerShellingCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end
