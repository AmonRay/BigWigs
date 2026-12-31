-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Sunwell", kind = "RAID",
  name = ru and "Плато Солнечного Колодца" or "Sunwell Plateau",
  mapId = {847},
  zone = ru and {"Плато Солнечного Колодца"} or {"Sunwell Plateau"},
  subTabs = ru and {} or {},
  zonesEN = {"Sunwell Plateau"}, zonesRU = {"Плато Солнечного Колодца"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Kal")

L:SetGeneralLocalization({
	name = "Kalecgos"
})

L:SetWarningLocalization({
	WarnPortal			= "Portal #%d : >%s< (Group %d)",
	SpecWarnWildMagic	= "Wild Magic - %s!"
})

L:SetOptionLocalization({
	WarnPortal			= "Show warning for $spell:46021 target",
	SpecWarnWildMagic	= "Show special warning for Wild Magic",
	ShowRespawn			= "Show boss respawn timer after a wipe",
	ShowFrame			= "Show Spectral Realm frame" ,
	FrameClassColor		= "Use class colors in Spectral Realm frame",
	FrameUpwards		= "Expand Spectral Realm frame upwards",
	FrameLocked			= "Set Spectral Realm frame not movable"
})

L:SetMiscLocalization({
	Demon				= "Sathrovarr the Corruptor",
	Heal				= "Healing + 100%",
	Haste				= "Spell Haste + 100%",
	Hit					= "Melee Hit - 50%",
	Crit				= "Crit Damage + 100%",
	Aggro				= "AGGRO + 100%",
	Mana				= "Cost Reduce 50%",
	FrameTitle			= "Spectral Realm",
	FrameLock			= "Frame Lock",
	FrameClassColor		= "Use Class Colors",
	FrameOrientation	= "Expand upwards",
	FrameHide			= "Hide Frame",
	FrameClose			= "Close",
	FrameGUIMoveMe		= "Move me"
})

L = DBM:GetModLocalization("Brutallus")

L:SetGeneralLocalization({
	name = "Brutallus"
})

L:SetOptionLocalization({
	RangeFrameActivation= "Range frame activation",
	AlwaysOn			= "On encounter start. Ignores filter",
	OnDebuff			= "On debuff. Applies debuff filter"
})

L:SetMiscLocalization({
	Pull			= "Ah, more lambs to the slaughter!"
})

L = DBM:GetModLocalization("Felmyst")

L:SetGeneralLocalization({
	name = "Felmyst"
})

L:SetWarningLocalization({
	WarnPhase		= "%s Phase"
})

L:SetTimerLocalization({
	TimerPhase		= "Next %s Phase"
})

L:SetOptionLocalization({
	WarnPhase		= "Show warning for next phase",
	TimerPhase		= "Show time for next phase"
})

L:SetMiscLocalization({
	Air				= "Air",
	Ground			= "Ground",
	AirPhase		= "I am stronger than ever before!",
	Breath			= "%s takes a deep breath."
})

L = DBM:GetModLocalization("Twins")

L:SetGeneralLocalization({
	name = "Eredar Twins"
})

L:SetMiscLocalization({
	Nova			= "directs Shadow Nova at (.+)%.",
	Conflag			= "directs Conflagration at (.+)%.",
	Sacrolash		= "Lady Sacrolash",
	Alythess		= "Grand Warlock Alythess"
})

L = DBM:GetModLocalization("Muru")

L:SetGeneralLocalization({
	name = "M'uru"
})

L:SetWarningLocalization({
	WarnHuman		= "Humanoids (%d)",
	WarnVoid		= "Void Sentinel (%d)",
	WarnFiend		= "Dark Fiend spawned",
	specWarnVoid	= "Darkness - Scatter skulls!",
	specWarnBH		= "Black Hole - Scatter skulls!",
	specWarnVW		= "Void Sentinels in 5",
	specWarnDarknessSoon = "Darkness soon"
})

L:SetTimerLocalization({
	TimerHuman		= "Next Humanoids (%s)",
	TimerVoid		= "Next Void (%s)",
	TimerPhase		= "Entropius"
})

L:SetOptionLocalization({
	WarnHuman		= "Show warning for Humanoids",
	WarnVoid		= "Show warning for Void Sentinels",
	WarnFiend		= "Show warning for Fiends in phase 2",
	specWarnVoid	= "Show special warning for Gloom (scatter)",
	specWarnBH		= "Show special warning for black hole (scatter)",
	specWarnVW		= "Show special warning for Void Sentinel",
	specWarnDarknessSoon = "Show special warning before Darkness",
	TimerHuman		= "Show timer for Humanoids",
	TimerVoid		= "Show timer for Void Sentinels",
	TimerPhase		= "Show timer for Phase 2 transition"
})

L:SetMiscLocalization({
	Entropius		= "Entropius"
})

L = DBM:GetModLocalization("Kil")

L:SetGeneralLocalization({
	name = "Kil'jaeden"
})

L:SetWarningLocalization({
	WarnDarkOrb		= "Dark Orbs Spawned",
	WarnBlueOrb		= "Dragon Orb activated",
	SpecWarnDarkOrb	= "Dark Orbs Spawned!",
	SpecWarnBlueOrb	= "Dragon Orbs Activated!"
})

L:SetTimerLocalization({
	TimerBlueOrb	= "Dragon Orbs activate"
})

L:SetOptionLocalization({
	WarnDarkOrb		= "Show warning for Dark Orbs",
	WarnBlueOrb		= "Show warning for Dragon Orbs",
	SpecWarnDarkOrb	= "Show special warning for Dark Orbs",
	SpecWarnBlueOrb	= "Show special warning for Dragon Orbs",
	TimerBlueOrb	= "Show timer form Dragon Orbs activate"
})

L:SetMiscLocalization({
	YellPull		= "The expendable have perished. So be it! Now I shall succeed where Sargeras could not! I will bleed this wretched world and secure my place as the true master of the Burning Legion! The end has come! Let the unravelling of this world commence!",
	OrbYell1		= "I will channel my powers into the orbs! Be ready!",
	OrbYell2		= "I have empowered another orb! Use it quickly!",
	OrbYell3		= "Another orb is ready! Make haste!",
	OrbYell4		= "I have channeled all I can! The power is in your hands!"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end
local L

L = DBM:GetModLocalization("Kal")

L:SetGeneralLocalization({
	name = "Калесгос"
})

L:SetWarningLocalization({
	WarnPortal			= "Портал #%d : >%s< (Группа %d)",
	SpecWarnWildMagic	= "Дикая магия - %s!"
})

L:SetOptionLocalization({
	WarnPortal			= "Показывать предупреждение для цели $spell:46021",
	SpecWarnWildMagic	= "Показывать спец-предупреждение для Дикой Магии",
	ShowRespawn			= "Отсчет времени до появления босса после вайпа",
	ShowFrame			= "Показать фрейм Призрачного мира",
	FrameClassColor		= "Использовать цвета классов в фрейме Призрачного мира",
	FrameUpwards		= "Рост фрейма Призрачного мира ВВЕРХ",
	FrameLocked			= "Зафиксировать фрейм Призрачного мира"
})

L:SetMiscLocalization({
	Demon				= "Сатроварр Осквернитель",
	Heal				= "+100% хила",
	Haste				= "+100% касттайм",
	Hit					= "-50% меткости",
	Crit				= "+100% крит урон",
	Aggro				= "+100% угрозы",
	Mana				= "-50% исп маны",
	FrameTitle			= "Призрачный мир",
	FrameLock			= "Закрепить рамку",
	FrameClassColor		= "Использовать цвета классов",
	FrameOrientation	= "Рост вверх",
	FrameHide			= "Скрыть рамку",
	FrameClose			= "Закрыть",
	FrameGUIMoveMe		= "Передвинь меня"
})

L = DBM:GetModLocalization("Brutallus")

L:SetGeneralLocalization({
	name = "Бруталл"
})

L:SetOptionLocalization({
	RangeFrameActivation= "Активация рамки диапазона",
	AlwaysOn			= "В начале встречи. Игнорирует фильтр",
	OnDebuff			= "При дебаффе. Применяет фильтр дебаффа"
})

L:SetMiscLocalization({
	Pull			= "Аа, новые овечки на заклание?"
})

L = DBM:GetModLocalization("Felmyst")

L:SetGeneralLocalization({
	name = "Пророк Скверны"
})

L:SetWarningLocalization({
	WarnPhase		= "%s фаза"
})

L:SetTimerLocalization({
	TimerPhase		= "Следующая %s фаза"
})

L:SetOptionLocalization({
	WarnPhase		= "Показывать предупреждение для следующей фазы",
	TimerPhase		= "Показывать таймер фаз"
})

L:SetMiscLocalization({
	Air				= "воздушная",
	Ground			= "наземная",
	AirPhase		= "Я сильнее, чем когда-либо прежде!",
	Breath			= "%s глубоко вдыхает."
})

L = DBM:GetModLocalization("Twins")

L:SetGeneralLocalization({
	name = "Близнецы"
})

L:SetMiscLocalization({
	NovaWhisper		= "Кольцо тьмы на тебе!",
	ConflagWhisper	= "Воспламенение на тебе!",
	Nova			= "Сакролаш начинает накладывать заклинание Кольцо Тьмы на (.+)%.",
	Conflag			= 'Алайтесс воздействует на (.+)% заклинанием "Воспламенение".'
})

L = DBM:GetModLocalization("Muru")

L:SetGeneralLocalization({
	name = "М'ууру"
})

L:SetWarningLocalization({
	WarnHuman		= "Адды-гуманоиды (%d)",
	WarnHumanSoon	= "Адды-гуманоиды in 5 sec (%d)",
	WarnVoid		= "Часовой Бездны (%d)",
	WarnVoidSoon	= "Часовой Бездны через 5 сек. (%d)",
	WarnFiend		= "Появился череп - рассейте",
	specWarnVoid	= "Мрак - РАССЕЙТЕ ЧЕРЕПА!",
	specWarnBH		= "Черная дыра - РАССЕЙТЕ ЧЕРЕПА!",
	specWarnVW		= "Часовой Бездны через 5",
	specWarnDarknessSoon = "Скоро Мрак"
})

L:SetTimerLocalization({
	TimerHuman		= "Адды-гуманоиды (%s)",
	TimerVoid		= "Часовой Бездны (%s)",
	TimerPhase		= "Энтропий"
})

L:SetOptionLocalization({
	WarnHuman		= "Показывать предупреждение для аддов-гуманоидов",
	WarnHumanSoon	= "Предупреждать заранее(5 сек) об аддах-гуманоидах",
	WarnVoid		= "Показывать предупреждение для Часовых Бездны",
	WarnVoidSoon	= "Предупреждать заранее(5 сек) о Часовых Бездны",
	WarnFiend		= "Показывать предупреждение для рассеивания черепов на 2 фазе",
	specWarnVoid	= "Показывать спец-предупреждение для Мрака(рассеивания)",
	specWarnBH		= "Показывать спец-предупреждение для черной дыры(рассеивания)",
	specWarnVW		= "Показывать спец-предупреждение перед Часовым Бездны",
	specWarnDarknessSoon = "Показывать спец-предупреждение перед Мраком",
	TimerHuman		= "Показывать таймер аддов-гуманоидов",
	TimerVoid		= "Показывать таймер Часовых Бездны",
	TimerPhase		= "Показывать таймер перехода во 2 фазу"
})

L:SetMiscLocalization({
	Entropius		= "Энтропий"
})

L = DBM:GetModLocalization("Kil")

L:SetGeneralLocalization({
	name = "Кил'джеден"
})

L:SetWarningLocalization({
	WarnDarkOrb		= "Появились темные сферы",
	WarnBlueOrb		= "Активировалась сфера дракона",
	SpecWarnDarkOrb	= "Темные сферы!",
	SpecWarnBlueOrb	= "СФера Дракона активировалась!"
})

L:SetTimerLocalization({
	TimerBlueOrb	= "Активация сферы дракона",
	TimerDarkOrb	= "Темные сферы!"
})

L:SetOptionLocalization({
	WarnDarkOrb		= "Показывать предупреждение для Темных Сфер",
	WarnBlueOrb		= "Показывать предупреждение для активации Сфер Дракона",
	SpecWarnDarkOrb	= "Спец-предупреждение для Темных Сфер",
	SpecWarnBlueOrb	= "Спец-предупреждение для активации Сфер Дракона",
	TimerBlueOrb	= "Показать таймер активации Сфер Дракона",
})

L:SetMiscLocalization({
	YellPull		= "Те, кем можно было пожертвовать, мертвы. Так тому и быть! Я добьюсь успеха там, где Саргерас потерпел поражение! Я заставлю этот жалкий мирок истекать кровью и навеки закреплю за собой место повелителя Пылающего Легиона! Пробил последний час этого мира!",
	OrbYell1		= "Я наполню сферы своей энергией! Готовьтесь!",
	OrbYell2		= "Я наполнил энергией еще одну сферу! Быстрее используйте ее!",
	OrbYell3		= "Готова еще одна сфера! Торопитесь!",
	OrbYell4		= "Я отдал все, что мог. Моя энергия в ваших руках!"
})

L = DBM:GetModLocalization("Twins")
L:SetMiscLocalization({Alythess = "Верховная чернокнижница Алитесса", Sacrolash = "Леди Сакролаш"})
end
loadModule(pack.modId, pack.private)
end

-- Kalecgos.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Kal", addon)
local Kal = DBM:GetModByName("Kal")
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(24850)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"INSTANCE_ENCOUNTER_ENGAGE_UNIT"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 44799",
	"SPELL_CAST_SUCCESS 45018",
	"SPELL_AURA_APPLIED 44978 45001 45002 45004 45006 45010 45029 46021 45018",
	"SPELL_AURA_APPLIED_DOSE 45018",
	"UNIT_DIED"
)

local warnPortal  = mod:NewAnnounce("WarnPortal", 4, 46021)
local warnBuffet  = mod:NewSpellAnnounce(45018, 3, nil, false, 2)
local warnBreath  = mod:NewSpellAnnounce(44799, 3, nil, false)
local warnCorrupt = mod:NewTargetAnnounce(45029, 3)

local specWarnBuffet = mod:NewSpecialWarningStack(45018, nil, 10, nil, nil, 1, 6)
local specWarnWildMagic = mod:NewSpecialWarning("SpecWarnWildMagic")

local timerNextPortal = mod:NewNextCountTimer(25, 46021, nil, nil, nil, 5)
local timerBreathCD   = mod:NewCDTimer(15, 44799, nil, false, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerBuffetCD   = mod:NewCDTimer(8, 45018, nil, nil, nil, 2)
local timerPorted     = mod:NewBuffActiveTimer(60, 46021, nil, nil, nil, 6)
local timerExhausted  = mod:NewBuffActiveTimer(60, 44867, nil, nil, nil, 6)

mod:AddRangeFrameOption("12")
mod:AddBoolOption("ShowRespawn", true)
mod:AddBoolOption("ShowFrame", true)
mod:AddBoolOption("FrameLocked", false)
mod:AddBoolOption("FrameClassColor", true, nil, function()
	Kal:UpdateColors()
end)
mod:AddBoolOption("FrameUpwards", false, nil, function()
	Kal:ChangeFrameOrientation()
end)
mod:AddButton(L.FrameGUIMoveMe, function() Kal:CreateFrame() end, nil, 130, 20)

mod.vb.portCount = 1

function mod:OnCombatStart(delay)
	self.vb.portCount = 1

	if self.Options.ShowFrame then
		Kal:CreateFrame()
	end
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show()
	end
	if self.Options.HealthFrame then
		DBM.BossHealth:Clear()
		DBM.BossHealth:AddBoss(24850, L.name)
		DBM.BossHealth:AddBoss(24892, L.Demon)
	end
end

function mod:OnCombatEnd()
	Kal:DestroyFrame()
	DBM.RangeCheck:Hide()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 44978 and args:IsPlayer() and self:IsHealer() then
		specWarnWildMagic:Show(L.Heal)
	elseif args.spellId == 45001 and args:IsPlayer() then
		specWarnWildMagic:Show(L.Haste)
	elseif args.spellId == 45002 and args:IsPlayer() and self:IsMelee() then
		specWarnWildMagic:Show(L.Hit)
	elseif args.spellId == 45004 and args:IsPlayer() and not self:IsHealer() then
		specWarnWildMagic:Show(L.Crit)
	elseif args.spellId == 45006 and args:IsPlayer() and not self:IsHealer() then
		specWarnWildMagic:Show(L.Aggro)
	elseif args.spellId == 45010 and args:IsPlayer() then
		specWarnWildMagic:Show(L.Mana)
	elseif args.spellId == 45029 and self:IsInCombat() then
		warnCorrupt:Show(args.destName)
	elseif args.spellId == 46021 then
		if args:IsPlayer() then
			timerPorted:Start()
			timerExhausted:Schedule(60)
		end
		if self:AntiSpam(20, 2) then
			local grp, class
			if GetNumRaidMembers() > 0 then
				for i = 1, GetNumRaidMembers() do
					local name, _, subgroup, _, _, fileName = GetRaidRosterInfo(i)
					if name == args.destName then
						grp = subgroup
						class = fileName
						break
					end
				end
			else

				grp = 0
				class = select(2, UnitClass("player"))
			end
			Kal:AddEntry(("%s (%d)"):format(args.destName, grp or 0), class)
			warnPortal:Show(self.vb.portCount, args.destName, grp or 0)
			self.vb.portCount = self.vb.portCount + 1
			timerNextPortal:Start(nil, self.vb.portCount)
		end
	elseif args.spellId == 45018 and args:IsPlayer() then
		local amount = args.amount or 1
		if amount >= 10 and amount % 2 == 0 then
			specWarnBuffet:Show(amount)
			specWarnBuffet:Play("stackhigh")
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_START(args)
	if args.spellId == 44799 then
		warnBreath:Show()
		timerBreathCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 45018 and self:AntiSpam(7, 1) then
		warnBuffet:Show()
		timerBuffetCD:Start()
	end
end

function mod:UNIT_DIED(args)
	if self:GetCIDFromGUID(args.destGUID) == 24892 then
		DBM:EndCombat(self)
	end
	if bit.band(args.destFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 then
		local grp
		if GetNumRaidMembers() > 0 then
			for i = 1, GetNumRaidMembers() do
				local name, _, subgroup = GetRaidRosterInfo(i)
				if name == args.destName then
					grp = subgroup
					break
				end
			end
		else
			grp = 0
		end
		Kal:RemoveEntry(("%s (%d)"):format(args.destName, grp or 0))
	end
end

function mod:INSTANCE_ENCOUNTER_ENGAGE_UNIT()
	if self:IsInCombat() and not UnitExists("boss1") and self.Options.ShowRespawn then
		DBT:CreateBar(30, DBM_CORE_L.TIMER_RESPAWN:format(L.name), "Interface\\Icons\\Spell_Holy_BorrowedTime")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- KalecgosFrame.lua
DBM:GetModByName("Kal").targetDuration = 60

-- Brutallus.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Brutallus", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(24882)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("yell", L.Pull)
mod.disableHealthCombat = true

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 45150",
	"SPELL_AURA_APPLIED 46394 45185 45150",
	"SPELL_AURA_APPLIED_DOSE 45150",
	"SPELL_AURA_REMOVED 46394",
	"SPELL_MISSED 46394"
)

local warnMeteor = mod:NewSpellAnnounce(45150, 3)
local warnBurn   = mod:NewTargetAnnounce(46394, 3, nil, false, 2)
local warnStomp  = mod:NewTargetAnnounce(45185, 3, nil, "Tank", 2)

local specwarnStompYou = mod:NewSpecialWarningYou(45185, "Tank")
local specwarnStomp    = mod:NewSpecialWarningTaunt(45185, "Tank")
local specWarnMeteor   = mod:NewSpecialWarningStack(45150, nil, 4, nil, nil, 1, 6)
local specWarnBurn     = mod:NewSpecialWarningYou(46394, nil, nil, nil, 1, 2)
local yellBurn         = mod:NewYell(46394)

local timerMeteorCD = mod:NewCDTimer(12, 45150, nil, nil, nil, 3)
local timerStompCD  = mod:NewCDTimer(31, 45185, nil, nil, nil, 2)
local timerBurn     = mod:NewTargetTimer(60, 46394, nil, "false", 2, 3)
local timerBurnCD   = mod:NewCDTimer(20, 46394, nil, nil, nil, 3)

mod:AddSetIconOption("BurnIcon", 46394, true, false, { 1, 2, 3, 4, 5, 6, 7, 8 })
mod:AddRangeFrameOption(4, 46394)
mod:AddMiscLine(DBM_CORE_L.OPTION_CATEGORY_DROPDOWNS)
mod:AddDropdownOption("RangeFrameActivation", { "AlwaysOn", "OnDebuff" }, "OnDebuff", "misc")

mod.vb.burnIcon = 8
local debuffName = DBM:GetSpellInfo(46394)

local DebuffFilter
do
	DebuffFilter = function(uId)
		return DBM:UnitDebuff(uId, debuffName)
	end
end

function mod:OnCombatStart(delay)
	self.vb.burnIcon = 8
	timerBurnCD:Start(-delay)
	timerStompCD:Start(-delay)

	if self.Options.RangeFrame and self.Options.RangeFrameActivation == "AlwaysOn" then
		DBM.RangeCheck:Show(4)
	end
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 46394 then
		warnBurn:Show(args.destName)
		timerBurn:Start(args.destName)
		if self:AntiSpam(19, 1) then
			timerBurnCD:Start()
		end
		if self.Options.BurnIcon then
			self:SetIcon(args.destName, self.vb.burnIcon)
		end
		if self.vb.burnIcon == 1 then
			self.vb.burnIcon = 8
		else
			self.vb.burnIcon = self.vb.burnIcon - 1
		end
		if args:IsPlayer() then
			specWarnBurn:Show()
			specWarnBurn:Play("targetyou")
			yellBurn:Yell()
		end
		if self.Options.RangeFrame and self.Options.RangeFrameActivation == "OnDebuff" then
			if DBM:UnitDebuff("player", args.spellName) then
				DBM.RangeCheck:Show(4, nil)
			else
				DBM.RangeCheck:Show(4, DebuffFilter)
			end
		end
	elseif args.spellId == 45185 then
		if args:IsPlayer() then
			specwarnStompYou:Show()
		else
			specwarnStomp:Show(args.destName)
			warnStomp:Show(args.destName)
		end
		timerStompCD:Start()
	elseif args.spellId == 45150 and args:IsPlayer() then
		local amount = args.amount or 1
		if amount >= 4 then specWarnMeteor:Show(amount) end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 46394 then
		if self.Options.BurnIcon then
			self:RemoveIcon(args.destName)
		end
		timerBurn:Cancel(args.destName)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 45150 then
		warnMeteor:Show()
		timerMeteorCD:Start()
	end
end

function mod:SPELL_MISSED(_, _, _, _, _, _, spellId)
	if spellId == 46394 then
		warnBurn:Show("MISSED")
		if self:AntiSpam(19, 1) then
			timerBurnCD:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Felmyst.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Felmyst", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(25038)
mod:SetUsedIcons(8, 7)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 45866",
	"SPELL_CAST_START 45855",
	"SPELL_SUMMON 45392",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_SPELLCAST_SUCCEEDED"
)

local warnEncaps = mod:NewTargetAnnounce(45665, 4)
local warnVapor  = mod:NewTargetAnnounce(45402, 3)
local warnPhase  = mod:NewAnnounce("WarnPhase", 1, 31550)

local specWarnGas        = mod:NewSpecialWarningSpell(45855, "Healer", nil, nil, 1, 2)
local specWarnCorrosion  = mod:NewSpecialWarningTaunt(45866, nil, nil, nil, 1, 2)
local specWarnEncaps     = mod:NewSpecialWarningYou(45665, nil, nil, nil, 1, 2)
local yellEncaps         = mod:NewYell(45665)
local specWarnEncapsNear = mod:NewSpecialWarningClose(45665, nil, nil, nil, 1, 2)
local specWarnVapor      = mod:NewSpecialWarningYou(45402, nil, nil, nil, 1, 2)
local specWarnBreath     = mod:NewSpecialWarningCount(45717, nil, nil, nil, 3, 2)

local timerGasCast   = mod:NewCastTimer(1, 45855)
local timerGasCD     = mod:NewCDTimer(19, 45855, nil, nil, nil, 3)
local timerCorrosion = mod:NewTargetTimer(10, 45866, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerEncaps    = mod:NewTargetTimer(7, 45665, nil, nil, nil, 3)
local timerEncapsCD  = mod:NewCDTimer(50, 45665, nil, nil, nil, 3)
local timerBreath    = mod:NewCDCountTimer(17, 45717, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local timerPhase     = mod:NewTimer(60, "TimerPhase", 31550, nil, nil, 6)

mod:AddSetIconOption("EncapsIcon", 45665, true, false, { 7 })
mod:AddSetIconOption("VaporIcon", 45402, true, true, { 8 })

mod.vb.breathCounter = 0

function mod:Groundphase()
	self.vb.breathCounter = 0
	warnPhase:Show(L.Ground)
	timerGasCD:Start(17)
	timerPhase:Start(60, L.Air)
	timerEncapsCD:Start()
end

function mod:EncapsulateTarget(targetname, uId)
	if not targetname then return end
	timerEncapsCD:Cancel()
	timerEncaps:Start(targetname)
	if self.Options.EncapsIcon then
		self:SetIcon(targetname, 7, 6)
	end
	if targetname == UnitName("player") then
		specWarnEncaps:Show()
		specWarnEncaps:Play("targetyou")
		yellEncaps:Yell()
	elseif self:CheckNearby(21, targetname) then
		specWarnEncapsNear:Show(targetname)
		specWarnEncapsNear:Play("runaway")
	else
		warnEncaps:Show(targetname)
	end
end

function mod:OnCombatStart(delay)
	self.vb.breathCounter = 0
	timerGasCD:Start(17 - delay)
	timerPhase:Start(-delay, L.Air)

	timerEncapsCD:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 45866 then
		timerCorrosion:Start(args.destName)
		if not args:IsPlayer() then
			specWarnCorrosion:Show(args.destName)
			specWarnCorrosion:Play("tauntboss")
		end
	end
end

function mod:SPELL_SUMMON(args)
	if args.spellId == 45392 then
		warnVapor:Show(args.sourceName)
		if args.sourceName == UnitName("player") then
			specWarnVapor:Show()
			specWarnVapor:Play("targetyou")
		else
			warnVapor:Show(args.sourceName)
		end
		if self.Options.VaporIcon then
			self:SetIcon(args.sourceName, 8, 10)
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 45855 then
		timerGasCast:Start()
		timerGasCD:Start()
		specWarnGas:Show()
		specWarnGas:Play("helpdispel")
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.AirPhase or msg:find(L.AirPhase) then
		self.vb.breathCounter = 0
		warnPhase:Show(L.Air)
		timerGasCD:Cancel()
		timerBreath:Start(42, 1)
		timerPhase:Start(99, L.Ground)
		self:ScheduleMethod(99, "Groundphase")
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.Breath or msg:find(L.Breath) then
		self.vb.breathCounter = self.vb.breathCounter + 1
		specWarnBreath:Show(self.vb.breathCounter)
		specWarnBreath:Play("breathsoon")
		if self.vb.breathCounter < 3 then
			timerBreath:Start(nil, self.vb.breathCounter + 1)
		end
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(uId, spellName)
	if spellName == GetSpellInfo(45661) and self:AntiSpam(2, 1) then
		self:BossTargetScanner(25038, "EncapsulateTarget", 0.05, 10)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- EredarTwins.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Twins", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(25165, 25166)
mod:SetUsedIcons(7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 45230 45347 45348",
	"SPELL_AURA_APPLIED_DOSE 45347 45348",
	"SPELL_CAST_START 45248 45329 45342",
	"SPELL_DAMAGE 45256",
	"SPELL_MISSED 45256",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_DIED"
)

mod:SetBossHealthInfo(
	25165, L.Sacrolash,
	25166, L.Alythess
)

local warnBlade   = mod:NewSpellAnnounce(45248, 3)
local warnBlow    = mod:NewTargetAnnounce(45256, 3)
local warnConflag = mod:NewTargetAnnounce(45333, 3)
local warnNova    = mod:NewTargetAnnounce(45329, 3)

local specWarnConflag     = mod:NewSpecialWarningYou(45333, nil, nil, nil, 1, 2)
local specWarnConflagNear = mod:NewSpecialWarningClose(45333)
local yellConflag         = mod:NewYell(45333, nil, false)
local specWarnNova        = mod:NewSpecialWarningYou(45329, nil, nil, nil, 1, 2)
local specWarnNovaNear    = mod:NewSpecialWarningClose(45329)
local yellNova            = mod:NewYell(45329)
local specWarnPyro        = mod:NewSpecialWarningDispel(45230, "MagicDispeller", nil, 2, 1, 2)
local specWarnDarkTouch   = mod:NewSpecialWarningStack(45347, nil, 8, nil, nil, 1, 6)
local specWarnFlameTouch  = mod:NewSpecialWarningStack(45348, false, 5, nil, nil, 1, 6)

local timerBladeCD   = mod:NewCDTimer(11.5, 45248, nil, "Melee", 2, 2)
local timerBlowCD    = mod:NewCDTimer(20, 45256, nil, nil, nil, 3)
local timerConflagCD = mod:NewCDTimer(31, 45333, nil, nil, nil, 3, nil, nil, true)
local timerNovaCD    = mod:NewCDTimer(31, 45329, nil, nil, nil, 3)
local timerConflag   = mod:NewCastTimer(3.5, 45333, nil, false, 2)
local timerNova      = mod:NewCastTimer(3.5, 45329, nil, false, 2)

mod:AddRangeFrameOption("12")
mod:AddSetIconOption("ConflagIcon", 45333, false, false, { 7 })
mod:AddSetIconOption("NovaIcon", 45329, false, false, { 8 })

function mod:OnCombatStart(delay)
	self:SetStage(1)

	timerConflagCD:Start(18)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show()
	end
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 45230 and not args:IsDestTypePlayer() then
		specWarnPyro:Show(args.destName)
		specWarnPyro:Play("dispelboss")
	elseif args.spellId == 45347 and args:IsPlayer() then
		if (args.amount or 1) >= 8 then
			specWarnDarkTouch:Show(args.amount)
			specWarnDarkTouch:Play("stackhigh")
		end
	elseif args.spellId == 45348 and args:IsPlayer() then
		if (args.amount or 1) >= 5 then
			specWarnFlameTouch:Show(args.amount)
			specWarnFlameTouch:Play("stackhigh")
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_DAMAGE(_, _, _, _, destName, _, spellId)
	if spellId == 45256 then
		warnBlow:Show(destName)
		timerBlowCD:Start()
	end
end

function mod:SPELL_MISSED(_, _, _, _, _, _, spellId)
	if spellId == 45256 then
		timerBlowCD:Start()
	end
end

function mod:ShadowNovaTarget(targetname, uId)
	if not targetname then return end
	if targetname == UnitName("player") then
		specWarnNova:Show()
		specWarnNova:Play("targetyou")
		yellNova:Yell()
	elseif self:CheckNearby(2, targetname) then
		specWarnNovaNear:Show(targetname)
		specWarnNovaNear:Play("runaway")
	else
		warnNova:Show(targetname)
	end
	if self.Options.NovaIcon then
		self:SetIcon(targetname, 7, 5)
	end
end

function mod:ConflagrationTarget(targetname, uId)
	if not targetname then return end
	if targetname == UnitName("player") then
		specWarnConflag:Show()
		specWarnConflag:Play("targetyou")
		yellConflag:Yell()
	elseif self:CheckNearby(2, targetname) then
		specWarnConflagNear:Show(targetname)
		specWarnConflagNear:Play("runaway")
	else
		warnConflag:Show(targetname)
	end
	if self.Options.ConflagIcon then
		self:SetIcon(targetname, 8, 5)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 45248 then
		warnBlade:Show()
		timerBladeCD:Start()
	elseif args.spellId == 45329 then
		timerNova:Start()
		timerNovaCD:Start()
		self:BossTargetScanner(25165, "ShadowNovaTarget", 0.05, 6)
	elseif args.spellId == 45342 then
		timerConflag:Start()
		timerConflagCD:Start()
		self:BossTargetScanner(self:GetCIDFromGUID(args.sourceGUID), "ConflagrationTarget", 0.05, 6)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
	if (msg == L.Nova or msg:find(L.Nova)) and target then
		target = DBM:GetUnitFullName(target)
		timerNova:Start()
		timerNovaCD:Start()
		if target == UnitName("player") then
			specWarnNova:Show()
			specWarnNova:Play("targetyou")
			yellNova:Yell()
		elseif self:CheckNearby(2, target) then
			specWarnNovaNear:Show(target)
			specWarnNovaNear:Play("runaway")
		else
			warnNova:Show(target)
		end
		if self.Options.NovaIcon then
			self:SetIcon(target, 7, 5)
		end
	elseif (msg == L.Conflag or msg:find(L.Conflag)) and target then
		target = DBM:GetUnitFullName(target)
		timerConflag:Start()
		timerConflagCD:Start()
		if target == UnitName("player") then
			specWarnConflag:Show()
			specWarnConflag:Play("targetyou")
			yellConflag:Yell()
		elseif self:CheckNearby(2, target) then
			specWarnConflagNear:Show(target)
			specWarnConflagNear:Play("runaway")
		else
			warnConflag:Show(target)
		end
		if self.Options.ConflagIcon then
			self:SetIcon(target, 8, 5)
		end
	end
end

function mod:UNIT_DIED(args)
	if self:GetCIDFromGUID(args.destGUID) == 21566 then
		self:SetStage(2)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- M'uru.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Muru", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(25741)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 45996",
	"SPELL_CAST_SUCCESS 46177",
	"SPELL_SUMMON 46268 46282",
	"UNIT_DIED"
)

local warnHuman     = mod:NewAnnounce("WarnHuman", 4, 27778)
local warnVoid      = mod:NewAnnounce("WarnVoid", 4, 46087)
local warnDarkness  = mod:NewSpellAnnounce(45996, 2)
local warnPhase2    = mod:NewPhaseAnnounce(2)
local warnFiend     = mod:NewAnnounce("WarnFiend", 2, 46268)
local warnBlackHole = mod:NewSpellAnnounce(46282, 3)

local specWarnVoid         = mod:NewSpecialWarning("specWarnVoid")
local specWarnBH           = mod:NewSpecialWarning("specWarnBH")
local specWarnVW           = mod:NewSpecialWarning("specWarnVW", "Tank")
local specWarnDarknessSoon = mod:NewSpecialWarning("specWarnDarknessSoon", "Melee|Tank")

local timerHuman        = mod:NewTimer(60, "TimerHuman", 27778, nil, nil, 6)
local timerVoid         = mod:NewTimer(30, "TimerVoid", 46087, nil, nil, 6)
local timerNextDarkness = mod:NewNextTimer(45, 45996, nil, nil, nil, 2)
local timerDarknessDura = mod:NewBuffActiveTimer(20, 45996)
local timerBlackHoleCD  = mod:NewCDTimer(15, 46282)
local timerPhase        = mod:NewTimer(10, "TimerPhase", 46087, nil, nil, 6)
local timerSingularity  = mod:NewNextTimer(3.2, 46238)

mod.vb.humanCount = 1
mod.vb.voidCount = 1

local function HumanSpawn(self)
	warnHuman:Show(self.vb.humanCount)
	self.vb.humanCount = self.vb.humanCount + 1
	timerHuman:Start(nil, self.vb.humanCount)
	self:Schedule(60, HumanSpawn, self)
end

local function VoidSpawn(self)
	warnVoid:Show(self.vb.voidCount)
	self.vb.voidCount = self.vb.voidCount + 1
	timerVoid:Start(nil, self.vb.voidCount)
	specWarnVW:Schedule(25)
	self:Schedule(30, VoidSpawn, self)
end

local function phase2(self)
	self:SetStage(2)
	warnPhase2:Show()
	self:Unschedule(HumanSpawn)
	self:Unschedule(VoidSpawn)
	timerBlackHoleCD:Start(17)
	if self.Options.HealthFrame then
		DBM.BossHealth:Clear()
		DBM.BossHealth:AddBoss(25840, L.Entropius)
	end
end

function mod:OnCombatStart(delay)
	self:SetStage(1)
	self.vb.humanCount = 1
	self.vb.voidCount = 1
	timerHuman:Start(15 - delay, 1)
	timerVoid:Start(36.5 - delay, 1)
	specWarnVW:Schedule(31.5)
	timerNextDarkness:Start(-delay)
	specWarnDarknessSoon:Schedule(42)
	self:Schedule(15, HumanSpawn, self)
	self:Schedule(36.5, VoidSpawn, self)

end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 45996 and args:GetDestCreatureID() == 25741 then
		warnDarkness:Show()
		specWarnVoid:Show()
		timerNextDarkness:Start()
		timerDarknessDura:Start()
		specWarnDarknessSoon:Schedule(40)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 46177 then
		timerNextDarkness:Cancel()
		timerHuman:Cancel()
		timerVoid:Cancel()
		specWarnVW:Cancel()
		timerPhase:Start()
		specWarnDarknessSoon:Cancel()
		self:Schedule(10, phase2, self)
	end
end

function mod:SPELL_SUMMON(args)
	if args.spellId == 46268 then
		warnFiend:Show()
	elseif args.spellId == 46282 then
		warnBlackHole:Show()
		specWarnBH:Show()
		timerBlackHoleCD:Start()
		timerSingularity:Start()
	end
end

function mod:UNIT_DIED(args)
	if self:GetCIDFromGUID(args.destGUID) == 25840 then
		DBM:EndCombat(self)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Kil'jaeden.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Kil", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(25315)
mod:SetUsedIcons(4, 5, 6, 7, 8)

mod:RegisterCombat("yell", L.YellPull)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 45641",
	"SPELL_AURA_REMOVED 45641",
	"SPELL_CAST_START 46605 45737 46680",
	"SPELL_CAST_SUCCESS 45680 45848 45892 46589",
	"CHAT_MSG_MONSTER_YELL"
)

local warnBloom       = mod:NewTargetAnnounce(45641, 2)
local warnDarkOrb     = mod:NewAnnounce("WarnDarkOrb", 4, 45109)
local warnDart        = mod:NewSpellAnnounce(45740, 3)
local warnShield      = mod:NewSpellAnnounce(45848, 1)
local warnBlueOrb     = mod:NewAnnounce("WarnBlueOrb", 1, 45109)
local warnSpikeTarget = mod:NewTargetAnnounce(46589, 3)
local warnPhase2      = mod:NewPhaseAnnounce(2)
local warnPhase3      = mod:NewPhaseAnnounce(3)
local warnPhase4      = mod:NewPhaseAnnounce(4)

local specWarnSpike   = mod:NewSpecialWarningMove(46589)
local yellSpike       = mod:NewYellMe(46589)
local specWarnBloom   = mod:NewSpecialWarningYou(45641, nil, nil, nil, 1, 2)
local yellBloom       = mod:NewYellMe(45641)
local specWarnBomb    = mod:NewSpecialWarningMoveTo(46605, nil, nil, nil, 3, 2)
local specWarnShield  = mod:NewSpecialWarningSpell(45848)
local specWarnDarkOrb = mod:NewSpecialWarning("SpecWarnDarkOrb", false)
local specWarnBlueOrb = mod:NewSpecialWarning("SpecWarnBlueOrb", false)

local timerBloomCD = mod:NewCDTimer(20, 45641, nil, nil, nil, 2)
local timerDartCD  = mod:NewCDTimer(20, 45740, nil, nil, nil, 2)
local timerBomb    = mod:NewCastTimer(9, 46605, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON)
local timerBombCD  = mod:NewCDTimer(45, 46605, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON)
local timerSpike   = mod:NewCastTimer(28, 46680, nil, nil, nil, 3)
local timerBlueOrb = mod:NewTimer(37, "TimerBlueOrb", 45109, nil, nil, 5)

mod:AddRangeFrameOption("12")
mod:AddSetIconOption("BloomIcon", 45641, true, false, { 4, 5, 6, 7, 8 })

local warnBloomTargets = {}
local orbGUIDs = {}
mod.vb.bloomIcon = 8

local function showBloomTargets(self)
	warnBloom:Show(table.concat(warnBloomTargets, "<, >"))
	table.wipe(warnBloomTargets)
	self.vb.bloomIcon = 8
	timerBloomCD:Start()
end

function mod:OnCombatStart(delay)
	table.wipe(warnBloomTargets)
	table.wipe(orbGUIDs)
	self.vb.bloomIcon = 8
	self:SetStage(1)

	if self.Options.RangeFrame then
		DBM.RangeCheck:Show()
	end
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 45641 then
		warnBloomTargets[#warnBloomTargets + 1] = args.destName
		self:Unschedule(showBloomTargets)
		if self.Options.BloomIcon then
			self:SetIcon(args.destName, self.vb.bloomIcon)
		end
		self.vb.bloomIcon = self.vb.bloomIcon - 1
		if args:IsPlayer() then
			specWarnBloom:Show()
			specWarnBloom:Play("targetyou")
			yellBloom:Yell()
		end
		if #warnBloomTargets >= 5 then
			showBloomTargets(self)
		else
			self:Schedule(0.3, showBloomTargets, self)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 45641 then
		if self.Options.BloomIcon then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 46605 then
		specWarnBomb:Show(SHIELDSLOT)
		specWarnBomb:Play("findshield")
		timerBomb:Start()
		if self.vb.phase == 4 then
			timerBombCD:Start(25)
		else
			timerBombCD:Start()
		end
	elseif args.spellId == 45737 then
		warnDart:Show()
		timerDartCD:Start()
	elseif args.spellId == 46680 then
		timerSpike:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 45680 and not orbGUIDs[args.sourceGUID] then
		orbGUIDs[args.sourceGUID] = true
		if self:AntiSpam(5, 1) then
			warnDarkOrb:Show()
			specWarnDarkOrb:Show()
		end
	elseif args.spellId == 45848 then
		warnShield:Show()
		specWarnShield:Show()
	elseif args.spellId == 45892 then
		self:NextStage()
		if self.vb.phase == 2 then
			warnPhase2:Show()
			timerBlueOrb:Start()
			timerDartCD:Start(59)
			timerBombCD:Start(77)
		elseif self.vb.phase == 3 then
			warnPhase3:Show()
			timerBlueOrb:Cancel()
			timerDartCD:Cancel()
			timerBombCD:Cancel()
			timerBlueOrb:Start()
			timerDartCD:Start(48.7)
			timerBombCD:Start(77)
		elseif self.vb.phase == 4 then
			warnPhase4:Show()
			timerBlueOrb:Cancel()
			timerDartCD:Cancel()
			timerBombCD:Cancel()
			timerBlueOrb:Start(45)
			timerDartCD:Start(49)
			timerBombCD:Start(58)
		end
	elseif args.spellId == 46589 and args.destName ~= nil then
		if args.destName == UnitName("player") then
			specWarnSpike:Show()
			yellSpike:Yell()
		else
			warnSpikeTarget:Show(args.destName)
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.OrbYell1 or msg:find(L.OrbYell1) or msg == L.OrbYell2 or msg:find(L.OrbYell2) or msg == L.OrbYell3 or
		msg:find(L.OrbYell3) or msg == L.OrbYell4 or msg:find(L.OrbYell4) then
		warnBlueOrb:Show()
		specWarnBlueOrb:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end
