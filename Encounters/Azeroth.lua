-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Azeroth", kind = "RAID",
  name = ru and "Азерот (классический)" or "Azeroth (Classic)",
  mapId = {182, 35, 44, 27, 122},
  zone = ru and {} or {},
  subTabs = ru and {} or {},
  zonesEN = {}, zonesRU = {},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Azuregos")

L:SetGeneralLocalization({
	name = "Azuregos"
})

L:SetMiscLocalization({
	Pull		= "This place is under my protection. The mysteries of the arcane shall remain inviolate."
})

L = DBM:GetModLocalization("Taerar")

L:SetGeneralLocalization({
	name = "Taerar"
})

L:SetMiscLocalization({
	Pull		= "Peace is but a fleeting dream! Let the NIGHTMARE reign!"
})

L = DBM:GetModLocalization("Ysondre")

L:SetGeneralLocalization({
	name = "Ysondre"
})

L:SetMiscLocalization({
	Pull		= "The strands of LIFE have been severed! The Dreamers must be avenged!"
})

L = DBM:GetModLocalization("Lethon")

L:SetGeneralLocalization({
	name = "Lethon"
})

L:SetMiscLocalization({
	Pull		= "I can sense the SHADOW on your hearts. There can be no rest for the wicked!"
})

L = DBM:GetModLocalization("Emeriss")

L:SetGeneralLocalization({
	name = "Emeriss"
})

L:SetMiscLocalization({
	Pull		= "Hope is a DISEASE of the soul! This land shall wither and die!"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end
 local L

L = DBM:GetModLocalization("Azuregos")

L:SetGeneralLocalization({
	name = "Азурегос"
})

L:SetMiscLocalization({
	Pull		= "Это место под моей защитой. Тайные мистерии останутся неоскверненными."
})

L = DBM:GetModLocalization("Taerar")

L:SetGeneralLocalization({
	name = "Таэрар"
})

L:SetMiscLocalization({
	Pull		= "Мир – это всего лишь мимолетный сон. Пусть правит КОШМАР!"
})

L = DBM:GetModLocalization("Ysondre")

L:SetGeneralLocalization({
	name = "Исондра"
})

L:SetMiscLocalization({
	Pull		= "Нити ЖИЗНИ разорваны! Отомстим за Спящих!"
})

L = DBM:GetModLocalization("Lethon")

L:SetGeneralLocalization({
	name = "Летон"
})

L:SetMiscLocalization({
	Pull		= "Я чувствую ТЕНЬ, нависшую над вашими сердцами. Нечестивцам не будет покоя!"
})

L = DBM:GetModLocalization("Emeriss")

L:SetGeneralLocalization({
	name = "Эмерисс"
})

L:SetMiscLocalization({
	Pull		= "Надежда – это БОЛЕЗНЬ души! Эта земля зачахнет и умрет!"
})
end
loadModule(pack.modId, pack.private)
end

-- Azuregos.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Azuregos", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(6109)

mod:EnableWBEngageSync()

mod:RegisterCombat("yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 21099",
	"SPELL_CAST_SUCCESS 22067 21147"
)

local warningFrostBreath		= mod:NewSpellAnnounce(21099, 3)

local specWarnArcaneVacuum		= mod:NewSpecialWarningSpell(21147, nil, nil, nil, 2, 5)
local specWarnReflection		= mod:NewSpecialWarningSpell(22067, "CasterDps", nil, nil, 1, 2)

function mod:OnCombatStart(_, yellTriggered)
	if yellTriggered then

	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 21099 and self:AntiSpam(3, 2) then
		warningFrostBreath:Show()

	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 22067 then
		specWarnReflection:Show()
		specWarnReflection:Play("stilldanger")

	elseif args.spellId == 21147 and self:AntiSpam(5, 1) then
		specWarnArcaneVacuum:Show()
		specWarnArcaneVacuum:Play("teleyou")

	end
end
end
loadModule(pack.modId, pack.private)
end

-- Taerar.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Taerar", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(14890)

mod:EnableWBEngageSync()

mod:RegisterCombat("yell", L.Pull)

mod:RegisterEventsInCombat(

	"SPELL_CAST_SUCCESS 24814 24813",
	"SPELL_AURA_APPLIED 24818",
	"SPELL_AURA_APPLIED_DOSE 24818"
)

local warnNoxiousBreath			= mod:NewStackAnnounce(24818, 2, nil, "Tank", 2)

local specWarnSleepingFog		= mod:NewSpecialWarningDodge(24814, nil, nil, nil, 2, 2)

local timerSleepingFogCD		= mod:NewCDTimer(21.9, 24814, nil, nil, nil, 3)

function mod:OnCombatStart(delay, yellTriggered)
	if yellTriggered then

		timerSleepingFogCD:Start(21.5-delay)
	end
end

function mod:SPELL_CAST_SUCCESS(args)

	if args.spellId == 24814 then
		specWarnSleepingFog:Show()
		specWarnSleepingFog:Play("watchstep")
		timerSleepingFogCD:Start()

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 24818 then
		if self:IsTanking(nil, nil, args.destName, nil, args.sourceGUID) then
			warnNoxiousBreath:Show(args.destName, args.amount or 1)
		end
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Ysondre.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Ysondre", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(14887)

mod:EnableWBEngageSync()

mod:RegisterCombat("yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 24814 24813 24818",
	"SPELL_AURA_APPLIED 24818",
	"SPELL_AURA_APPLIED_DOSE 24818",
	"UNIT_SPELLCAST_SUCCEEDED"
)

local warnNoxiousBreath			= mod:NewStackAnnounce(24818, 2, nil, "Tank", 2)
local warningLightningWave		= mod:NewSpellAnnounce(24819, 3)

local specWarnSleepingFog		= mod:NewSpecialWarningDodge(24814, nil, nil, nil, 2, 2)

local timerSleepingFogCD		= mod:NewCDTimer(16.0, 24814, nil, nil, nil, 3)
local timerLightningWaveCD		= mod:NewCDTimer(13.4, 24819, nil, nil, nil, 3)

function mod:OnCombatStart(delay, yellTriggered)
	if yellTriggered then

		timerSleepingFogCD:Start(18.4-delay)

	end
end

function mod:SPELL_CAST_SUCCESS(args)

	if args.spellId == 24814 then
		specWarnSleepingFog:Show()
		specWarnSleepingFog:Play("watchstep")
		timerSleepingFogCD:Start()

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 24818 then
		if self:IsTanking(nil, nil, args.destName, nil, args.sourceGUID) then
			warnNoxiousBreath:Show(args.destName, args.amount or 1)
		end
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:UNIT_SPELLCAST_SUCCEEDED(_, spellName)
	if spellName == GetSpellInfo(24819) and self:AntiSpam(5, 2) then
		warningLightningWave:Show()
		timerLightningWaveCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Lethon.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Lethon", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(14888)

mod:EnableWBEngageSync()

mod:RegisterCombat("yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 24814 24813",
	"SPELL_AURA_APPLIED 24818",
	"SPELL_AURA_APPLIED_DOSE 24818"
)

local warnNoxiousBreath			= mod:NewStackAnnounce(24818, 2, nil, "Tank", 2)

local specWarnSleepingFog		= mod:NewSpecialWarningDodge(24814, nil, nil, nil, 2, 2)

local timerSleepingFogCD		= mod:NewCDTimer(16.8, 24814, nil, nil, nil, 3)

function mod:OnCombatStart(_, yellTriggered)
	if yellTriggered then

	end
end

function mod:SPELL_CAST_SUCCESS(args)

	if args.spellId == 24814 then
		specWarnSleepingFog:Show()
		specWarnSleepingFog:Play("watchstep")
		timerSleepingFogCD:Start()

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 24818 then
		if self:IsTanking(nil, nil, args.destName, nil, args.sourceGUID) then
			warnNoxiousBreath:Show(args.destName, args.amount or 1)
		end
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Emeriss.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Emeriss", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(14889)

mod:EnableWBEngageSync()

mod:RegisterCombat("yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 24814 24813 24818",
	"SPELL_AURA_APPLIED 24818",
	"SPELL_AURA_APPLIED_DOSE 24818"
)

local warnNoxiousBreath			= mod:NewStackAnnounce(24818, 2, nil, "Tank", 2)

local specWarnSleepingFog		= mod:NewSpecialWarningDodge(24814, nil, nil, nil, 2, 2)

local timerSleepingFogCD		= mod:NewCDTimer(15.8, 24814, nil, nil, nil, 3)

function mod:OnCombatStart(delay, yellTriggered)
	if yellTriggered then

		timerSleepingFogCD:Start(18.4-delay)
	end
end

function mod:SPELL_CAST_SUCCESS(args)

	if args.spellId == 24814 then
		specWarnSleepingFog:Show()
		specWarnSleepingFog:Play("watchstep")
		timerSleepingFogCD:Start()

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 24818 then
		if self:IsTanking(nil, nil, args.destName, nil, args.sourceGUID) then
			warnNoxiousBreath:Show(args.destName, args.amount or 1)
		end

	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end
