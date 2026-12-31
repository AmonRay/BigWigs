-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-BlackTemple", kind = "RAID",
  name = ru and "Черный храм" or "Black Temple",
  mapId = {848},
  zone = ru and {"Черный храм"} or {"Black Temple"},
  subTabs = ru and {} or {},
  zonesEN = {"Black Temple"}, zonesRU = {"Черный храм"},
})

-- localization.en.lua
do
local function loadModule(...)
local _, BT = ...

BT.Healing = "DBM: %s healed for %s (%.1f%% of max HP)"
BT.HealingTotal = "DBM: %s healed for %s over the fight (%.1f%% of max HP)"

local healOptions = {
	RaidReportHeal = "Report healing to the raid after each cast",
	RaidReportHealEnd = "Report total healing to the raid at the end of combat"
}

local L = DBM:GetModLocalization("Najentus")
L:SetGeneralLocalization({ name = "High Warlord Naj'entus" })
L:SetMiscLocalization({ Strike = "%d of %d" })

L = DBM:GetModLocalization("Supremus")
L:SetGeneralLocalization({ name = "Supremus" })

L = DBM:GetModLocalization("Akama")
L:SetGeneralLocalization({ name = "Shade of Akama" })
L:SetWarningLocalization({
	AttackShade = "Attack the Shade of Akama",
	AttackSorcerer = "Attack the Ashtongue Sorcerer",
	MissedHeal = "Interrupt missed! The Shade was healed"
})
L:SetTimerLocalization({
	Defenders = "Defenders (%d)",
	Adds = "Reinforcements (%d)",
	Stage = "Stage %d"
})
L:SetOptionLocalization({
	AttackShade = "Warn when the Shade can be attacked",
	AttackSorcerer = "Warn when a sorcerer can be attacked",
	MissedHeal = "Warn when the Shade is healed by $spell:322750",
	RaidSay = "Report missed interrupts on $spell:322750 to the raid"
})
L:SetMiscLocalization({
	SummonPepel = "breaks free of his trance",
	Sorcerer = "Ashtongue Sorcerer",
	Spiritbinder = "Ashtongue Spiritbinder",
	Elementalist = "Ashtongue Elementalist",
	Rogue = "Ashtongue Rogue",
	Defender = "Ashtongue Defender",
	YellKill = "The Broken of the Ashtongue tribe, your leader speaks!",
	HealMessage = "DBM: The Shade was healed!"
})

L = DBM:GetModLocalization("TeronGorefiend")
L:SetGeneralLocalization({ name = "Teron Gorefiend" })
L:SetTimerLocalization({ NextStage = "Next stage: %s" })
L:SetWarningLocalization({ StageSoon = "Soon: %s" })
L:SetOptionLocalization({
	StageSoon = "Warn before the next stage",
	RaidTimer = "Show additional pull and stage timers"
})
L:SetMiscLocalization({
	CamStart = "I was the first, you know",
	Pull = "Pull",
	StageChange = "Stage change"
})

L = DBM:GetModLocalization("Bloodboil")
L:SetGeneralLocalization({ name = "Gurtogg Bloodboil" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Remove health buffs at the start of combat" })

L = DBM:GetModLocalization("EssenceOfSouls")
L:SetGeneralLocalization({ name = "Reliquary of Souls" })
L:SetWarningLocalization({ StageSoon = "Soon: %s" })
L:SetTimerLocalization({
	NextEssence = "Next: %s",
	StageDuration = "Next stage"
})
L:SetOptionLocalization({
	StageSoon = "Warn before the next essence",
	NextEssence = "Show time until the next essence appears",
	StageDuration = "Show the stage duration"
})
L:SetMiscLocalization({
	Anger = "Essence of Anger",
	Desire = "Essence of Desire",
	Suffering = "Essence of Suffering"
})

L = DBM:GetModLocalization("Shahraz")
L:SetGeneralLocalization({ name = "Mother Shahraz" })
L:SetTimerLocalization({ Stage = "Stage %d" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Remove Shadow Protection at the start of combat" })
L:SetMiscLocalization({ PhaseM = "Don't be shy" })

L = DBM:GetModLocalization("Council")
L:SetGeneralLocalization({ name = "Illidari Council" })
L:SetWarningLocalization({ Immune = "Malande is immune to %s for 15 sec" })
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({ Immune = "Warn when Malande becomes immune to melee attacks or spells" })
L:SetMiscLocalization({
	Gathios = "Gathios the Shatterer",
	Malande = "Lady Malande",
	Zerevor = "High Nethermancer Zerevor",
	Veras = "Veras Darkshadow",
	Melee = "melee attacks",
	Spell = "spells"
})

L = DBM:GetModLocalization("Illidan")
L:SetGeneralLocalization({ name = "Illidan Stormrage" })
L:SetWarningLocalization({
	WarnHuman = "Human form",
	WarnDemon = "Demon form"
})
L:SetTimerLocalization({
	TimerNextHuman = "Human form",
	TimerNextDemon = "Demon form",
	TimerChangeForm = "Changing form"
})
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({
	WarnHuman = "Announce human form",
	WarnDemon = "Announce demon form",
	TimerNextHuman = "Show time until human form",
	TimerNextDemon = "Show time until demon form",
	TimerChangeForm = "Show time until the form change"
})
L:SetMiscLocalization({
	Pull = "Akama. Your duplicity is hardly surprising.",
	Pullf = "Your reign is over, Illidan",
	Flight = "I will not be touched by rabble such as you!",
	Flames = "Behold the flames of Azzinoth!",
	Eyebeam = "Stare into the eyes of the Betrayer!",
	Demon = "Behold the power... of the demon within!",
	End = "You are not prepared!",
	Phase4 = "Is this it, mortals? Is this all the fury you can muster?"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local _, BT = ...

BT.Healing = "DBM: %s исцелило на %s (%.1f%% от макс. здоровья)"
BT.HealingTotal = "DBM: %s исцелило за бой на %s (%.1f%% от макс. здоровья)"

local healOptions = {
	RaidReportHeal = "Сообщать в рейд о лечении после каждого применения",
	RaidReportHealEnd = "Сообщать в рейд о суммарном лечении в конце боя"
}

local L = DBM:GetModLocalization("Najentus")
L:SetGeneralLocalization({ name = "Верховный полководец Надж'ентус" })
L:SetMiscLocalization({ Strike = "%d из %d" })

L = DBM:GetModLocalization("Supremus")
L:SetGeneralLocalization({ name = "Супремус" })

L = DBM:GetModLocalization("Akama")
L:SetGeneralLocalization({ name = "Тень Акамы" })
L:SetWarningLocalization({
	AttackShade = "Атакуйте Тень Акамы",
	AttackSorcerer = "Атакуйте Пеплоуста-чаротворца",
	MissedHeal = "Лечение Тени не прервано!"
})
L:SetTimerLocalization({
	Defenders = "Защитники (%d)",
	Adds = "Подкрепление (%d)",
	Stage = "Фаза %d"
})
L:SetOptionLocalization({
	AttackShade = "Предупреждать, когда можно атаковать Тень Акамы",
	AttackSorcerer = "Предупреждать, когда можно атаковать чаротворца",
	MissedHeal = "Предупреждать о лечении Тени от $spell:322750",
	RaidSay = "Сообщать в рейд о пропущенном прерывании $spell:322750"
})
L:SetMiscLocalization({
	SummonPepel = "Один из Пеплоустов-чаротворцев выходит из транса и вступает в бой!",
	Sorcerer = "Пеплоуст-чаротворец",
	Spiritbinder = "Пеплоуст-душелов",
	Elementalist = "Пеплоуст-грозоборец",
	Rogue = "Пеплоуст-разбойник",
	Defender = "Пеплоуст-защитник",
	YellKill = "Сломленные из племени Пеплоустов, ваш предводитель говорит!",
	HealMessage = "DBM: Тень Акамы получила исцеление!"
})

L = DBM:GetModLocalization("TeronGorefiend")
L:SetGeneralLocalization({ name = "Терон Кровожад" })
L:SetTimerLocalization({ NextStage = "Следующая фаза: %s" })
L:SetWarningLocalization({ StageSoon = "Скоро: %s" })
L:SetOptionLocalization({
	StageSoon = "Предупреждать о смене фазы",
	RaidTimer = "Показывать дополнительные таймеры начала боя и фаз"
})
L:SetMiscLocalization({
	CamStart = "Я был первым. Колесо моей жизни сделало уже не один оборот.",
	Pull = "Начало боя",
	StageChange = "Смена фазы"
})

L = DBM:GetModLocalization("Bloodboil")
L:SetGeneralLocalization({ name = "Гуртогг Кипящая Кровь" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Снимать усиления здоровья в начале боя" })

L = DBM:GetModLocalization("EssenceOfSouls")
L:SetGeneralLocalization({ name = "Воплощение Душ" })
L:SetWarningLocalization({ StageSoon = "Скоро: %s" })
L:SetTimerLocalization({
	NextEssence = "Следующая фаза: %s",
	StageDuration = "Смена фазы"
})
L:SetOptionLocalization({
	StageSoon = "Предупреждать о следующем воплощении",
	NextEssence = "Показывать время до появления следующего воплощения",
	StageDuration = "Показывать длительность фазы"
})
L:SetMiscLocalization({
	Anger = "Воплощение Гнева",
	Desire = "Воплощение Желания",
	Suffering = "Воплощение Страдания"
})

L = DBM:GetModLocalization("Shahraz")
L:SetGeneralLocalization({ name = "Матушка Шахраз" })
L:SetTimerLocalization({ Stage = "Фаза %d" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Снимать защиту от темной магии в начале боя" })
L:SetMiscLocalization({ PhaseM = "Не нужно стесняться" })

L = DBM:GetModLocalization("Council")
L:SetGeneralLocalization({ name = "Совет Иллидари" })
L:SetWarningLocalization({ Immune = "Маланда невосприимчива к %s на 15 сек." })
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({ Immune = "Предупреждать о невосприимчивости Маланды к атакам или заклинаниям" })
L:SetMiscLocalization({
	Gathios = "Гатиос Изувер",
	Malande = "Леди Маланда",
	Zerevor = "Верховный пустомант Зеревор",
	Veras = "Верас Глубокий Мрак",
	Melee = "атакам ближнего боя",
	Spell = "заклинаниям"
})

L = DBM:GetModLocalization("Illidan")
L:SetGeneralLocalization({ name = "Иллидан Ярость Бури" })
L:SetWarningLocalization({
	WarnHuman = "Обычный облик",
	WarnDemon = "Облик демона"
})
L:SetTimerLocalization({
	TimerNextHuman = "Обычный облик",
	TimerNextDemon = "Облик демона",
	TimerChangeForm = "Смена облика"
})
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({
	WarnHuman = "Объявлять переход в обычный облик",
	WarnDemon = "Объявлять переход в облик демона",
	TimerNextHuman = "Показывать время до обычного облика",
	TimerNextDemon = "Показывать время до облика демона",
	TimerChangeForm = "Показывать длительность смены облика"
})
L:SetMiscLocalization({
	Pull = "Акама. Я не удивлен твоей двуличностью.",
	Pullf = "Твое правление окончено, Иллидан.",
	Flight = "Вы не достойны даже коснуться меня!",
	Flames = "Узрите ПЛАМЯ Аззинота!",
	Eyebeam = "Посмотри в глаза Предателя!",
	Demon = "Узрите силу... истинного демона!",
	End = "Вы не готовы!",
	Phase4 = "Это все, смертные? Это и есть вся ваша ярость?"
})
end
loadModule(pack.modId, pack.private)
end

-- BlackTemple.lua
do
local function loadModule(...)
local addon, BT = ...

function BT.New(id, ...)
	local mod = DBM:NewMod(id, addon)
	mod:SetRevision("20261219000000")
	mod:SetCreatureID(...)
	mod:RegisterCombat("combat")
	return mod, mod:GetLocalizedStrings()
end

function BT.Open(timer, duration, delay, ...)
	if duration > delay then
		timer:Start(duration - delay, ...)
	end
end

function BT.RemoveBuffs(_, ...)
	for i = 1, select("#", ...) do
		local id = select(i, ...)
		local name = DBM:UnitBuff("player", id)
		if name then
			CancelUnitBuff("player", name)
		end
	end
end

local function report(self, total)
	local amount = total and self.vb.totalHealEnd or self.vb.totalHeal
	if amount and amount > 0 and IsInRaid() then
		local format = total and BT.HealingTotal or BT.Healing
		SendChatMessage(format:format(self.vb.healSpellName, amount, 100 * amount / self.vb.bossMaxHealth), "RAID")
	end
	self.vb.totalHeal = 0
end

function BT.ResetHealing(self, health)
	self.vb.bossMaxHealth = health
	self.vb.totalHeal = 0
	self.vb.totalHealEnd = 0
end

local function trackHeal(self, _, _, _, _, _, _, spellId, spellName, _, amount)
	if not (self.Options.RaidReportHeal or self.Options.RaidReportHealEnd) then return end
	self.vb.healSpellName = spellName or GetSpellInfo(spellId) or tostring(spellId)
	self.vb.totalHealEnd = self.vb.totalHealEnd + (amount or 0)
	if self.Options.RaidReportHeal then
		self.vb.totalHeal = self.vb.totalHeal + (amount or 0)
		self:Unschedule(report)
		self:Schedule(2, report, self)
	end
end

function BT.EndHealing(self)
	self:Unschedule(report)
	if self.Options.RaidReportHealEnd then report(self, true) end
end

function BT.TrackHealing(mod)
	mod:AddBoolOption("RaidReportHeal", false)
	mod:AddBoolOption("RaidReportHealEnd", false)
	mod.SPELL_HEAL = trackHeal
	mod.SPELL_PERIODIC_HEAL = trackHeal
end
end
loadModule(pack.modId, pack.private)
end

-- Najentus.lua
do
local function loadModule(...)
local _, BT = ...
local mod, L = BT.New("Najentus", 22887)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 321595 321598",
	"SPELL_CAST_SUCCESS 321599 321596",
	"SPELL_AURA_APPLIED 321599",
	"SPELL_AURA_REMOVED 321599",
	"UNIT_HEALTH boss1 target focus"
)

local warnCurse = mod:NewTargetAnnounce(321599, 5)
local warnStrike = mod:NewSpecialWarningCount(321598, "Melee", nil, nil, 2, 2)
local warnDispel = mod:NewSpecialWarningDispel(321599, "RemoveCurse", nil, nil, 1, 5)
local strike = mod:NewCDCountTimer(9, 321598, nil, nil, nil, 1)
local tide = mod:NewCDCountTimer(20.5, 321595, nil, nil, nil, 5)
local curse = mod:NewCDTimer(30, 321599, nil, nil, nil, 2)
local spine = mod:NewCDTimer(19, 321596, nil, nil, nil, 5)
local berserk = mod:NewBerserkTimer(360)
local thresholds = {85, 70, 55, 40, 25}

mod:SetUsedIcons(8, 7, 6, 5, 4, 3, 2, 1)
mod:AddSetIconOption("SetIconCurseTargets", 321599, false, 0, {8, 7, 6, 5, 4, 3, 2, 1})
mod:AddRangeFrameOption(8)

local function resetStrike(self)
	self.vb.strike = 1
end

local function resetIcon(self)
	self.vb.curseIcon = 8
end

local function resetState(self)
	self.vb.strikes = 1
	self.vb.tide = 1
	self.vb.canAdvance = false
	resetStrike(self)
	resetIcon(self)
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	resetState(self)
	DBM:FireCustomEvent("DBM_EncounterStart", 22887, "High Warlord Naj'entus")
	BT.Open(berserk, 360, delay)
	BT.Open(strike, 5.5, delay, 1)
	BT.Open(tide, 21, delay, 1)
	BT.Open(curse, 30, delay)
	BT.Open(spine, 19, delay)
	if self.Options.RangeFrame then DBM.RangeCheck:Show(8) end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22887, "High Warlord Naj'entus", wipe)
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 321598 then
		local count = self.vb.strike
		local remaining = self.vb.strikes - count
		warnStrike:Show(L.Strike:format(count, self.vb.strikes))
		self:Unschedule(resetStrike)
		self.vb.canAdvance = remaining == 0
		if remaining > 0 then
			self.vb.strike = count + 1
			strike:Start(3.7, count + 1)
			self:Schedule(4.5, resetStrike, self)
			local due = remaining * 3.7 + 2
			if count == 1 and curse:GetRemaining() > due then
				curse:Stop()
				curse:Start(due)
			end
		else
			resetStrike(self)
		end
	elseif args.spellId == 321595 then
		self.vb.tide = self.vb.tide + 1
		tide:Start(nil, self.vb.tide)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 321599 then
		curse:Start()
	elseif args.spellId == 321596 and self:AntiSpam(3, 321596) then
		spine:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	warnCurse:CombinedShow(0.1, args.destName)
	warnDispel:Show(args.destName)
	if self.Options.SetIconCurseTargets and self.vb.curseIcon > 0 then
		self:SetIcon(args.destName, self.vb.curseIcon)
		self.vb.curseIcon = self.vb.curseIcon - 1
		self:Unschedule(resetIcon)
		self:Schedule(0.1, resetIcon, self)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if self.Options.SetIconCurseTargets then self:RemoveIcon(args.destName) end
end

function mod:UNIT_HEALTH(unit)
	local threshold = thresholds[self.vb.strikes]
	if self.vb.canAdvance and threshold and self:GetUnitCreatureId(unit) == 22887 then
		local maximum = UnitHealthMax(unit)
		if maximum > 0 and UnitHealth(unit) * 100 < threshold * maximum then
			self.vb.strikes = self.vb.strikes + 1
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Supremus.lua
do
local function loadModule(...)
local _, BT = ...
local mod = BT.New("Supremus", 22898)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 322301 322297 322294",
	"SPELL_AURA_APPLIED 322294",
	"SPELL_AURA_APPLIED_DOSE 322294"
)

local warnStack = mod:NewStackAnnounce(322294, 1, nil, "Tank")
local warnTank = mod:NewSpecialWarningSoon(322294, "Tank", nil, nil, 1, 3)
local warnMove = mod:NewSpecialWarningGTFO(322297, "SpellCaster", nil, nil, 4, 8)
local warnKick = mod:NewSpecialWarningInterrupt(322301, "HasInterrupt", nil, nil, 1, 2)
local ignition = mod:NewCDTimer(17, 322301)
local barrage = mod:NewCDTimer(17, 322297, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON)
local mark = mod:NewCDTimer(20, 322292, nil, nil, nil, 2, nil, DBM_COMMON_L.IMPORTANT_ICON)
local strike = mod:NewCDTimer(19, 322294, nil, nil, nil, 2, nil, DBM_COMMON_L.TANK_ICON)
local berserk = mod:NewBerserkTimer(900)

function mod:OnCombatStart(delay)
	BT.Open(berserk, 900, delay)
	BT.Open(ignition, 16, delay)
	BT.Open(barrage, 15, delay)
	BT.Open(mark, 20, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 322301 then
		ignition:Start()
		warnKick:Show(args.sourceName)
	elseif args.spellId == 322297 and self:AntiSpam(2, 322297) then
		barrage:Start()
		warnMove:Show(args.spellName)
	elseif args.spellId == 322294 then
		warnTank:Cancel()
		warnTank:Schedule(18)
		strike:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	warnStack:Show(args.destName, args.amount or 1)
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- ShadeOfAkama.lua
do
local function loadModule(...)
local _, BT = ...
local mod, L = BT.New("Akama", 22841)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)
mod:RegisterKill("yell", L.YellKill)
mod:SetBossHealthInfo(22841, L.name, 23421, L.Sorcerer, 23524, L.Spiritbinder, 23523, L.Elementalist, 23318, L.Rogue, 23216, L.Defender)
mod:RegisterEvents("SPELL_AURA_REMOVED 34189")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 322728 322748 322747 322746 322745 322749 371509 322732 322734 322739 374653",
	"SPELL_AURA_REMOVED 371509 322732",
	"SPELL_CAST_START 322727 322728 322737 371519 322739",
	"SPELL_HEAL 322750",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_HEALTH boss1 boss2 target focus",
	"UNIT_DIED"
)

DBM.MindControl:Register(mod, 322728, 322739, 322740, 322741)
local warnPhase = mod:NewPhaseAnnounce(2)
local warnMind = mod:NewTargetAnnounce(322728, 3)
local warnDom = mod:NewCastAnnounce(322739, 3, 1)
local warnDomTarget = mod:NewSpecialWarningTarget(322739, nil, nil, nil, 1, 1)
local warnCleanse = mod:NewSpecialWarningInterrupt(322727, "HasInterrupt", nil, nil, 1, 2)
local warnDevastation = mod:NewSpecialWarningInterrupt(371519, "HasInterrupt", nil, nil, 1, 2)
local warnControl = mod:NewSpecialWarningSpell(322728, nil, nil, nil, 1, 3)
local warnShade = mod:NewSpecialWarning("AttackShade", nil, nil, nil, 1, 3, nil, 374653)
local warnSorcerer = mod:NewSpecialWarning("AttackSorcerer", nil, nil, nil, 3, 2, nil, 322743)
local warnReflect = mod:NewSpecialWarningReflect(371509, nil, nil, nil, 2, 3)
local warnInferno = mod:NewSpecialWarningCast(322737, nil, nil, nil, 1, 2)
local warnHeal = mod:NewSpecialWarning("MissedHeal", nil, nil, nil, 2, 2, nil, 322750)
local warnDefenders = mod:NewSpecialWarningSoon(40474, "-Healer", nil, nil, 1, 2)
local warnAdds = mod:NewSpecialWarningSoon(42035, "-Healer", nil, nil, 1, 2)
local intro = mod:NewCombatTimer(12)
local defenders = mod:NewAddsCustomTimer(70, 40474, "Defenders", nil, nil, 5)
local adds = mod:NewAddsCustomTimer(40, 42035, "Adds", nil, nil, 5)
local infernoCast = mod:NewCastTimer(3.5, 322737, nil, nil, nil, 2)
local control = mod:NewCDTimer(48, 322728, nil, nil, nil, 3)
local cleanse = mod:NewCDTimer(13.5, 322727, nil, nil, nil, 4)
local release = mod:NewNextCountTimer(50, 322743, nil, nil, nil, 1)
local reflect = mod:NewCDTimer(12, 371509, nil, "SpellCaster", nil, 3)
local inferno = mod:NewCDTimer(18, 322737, nil, nil, nil, 3)
local reflectBuff = mod:NewBuffActiveTimer(3, 371509, nil, nil, nil, 3)
local vulnerability = mod:NewBuffActiveTimer(10, 374653, nil, nil, nil, 5)
local phase = mod:NewPhaseTimer(360, nil, "Stage", nil, nil, 4)
local domination = mod:NewCDTimer(27, 322739, nil, nil, nil, 4)
local berserk = mod:NewBerserkTimer(360)
local icons = {[322748] = 5, [322747] = 6, [322746] = 4, [322745] = 7, [322749] = 3, [322739] = 8}
mod:AddNamePlateOption("Nameplate2", 322732, true, true)
mod:AddBoolOption("RaidSay", false)
mod:AddSetIconOption("SetIconOnBeacon", 322748, true, 5, {3, 4, 5, 6, 7, 8})

local function addsLoop(self)
	self.vb.wave = self.vb.wave + 1
	reflect:Start()
	warnDefenders:Schedule(65)
	defenders:Start(70, self.vb.wave)
	warnAdds:Schedule(35)
	adds:Start(40, self.vb.wave)
	self:Schedule(70, addsLoop, self)
end

local function resetState(self)
	self.vb.wave = 1
	self.vb.release = 1
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	resetState(self)
	DBM:FireCustomEvent("DBM_EncounterStart", 22841, "Shade of Akama")
	intro:Stop()
	self:SetStage(1)
	BT.Open(phase, 360, delay, 2)
	BT.Open(release, 30, delay, 1)
	BT.Open(control, 30, delay)
	self:Schedule(math.max(0, 10 - delay), addsLoop, self)
	BT.Open(adds, 10, delay, 1)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22841, "Shade of Akama", wipe)
end

function mod:SPELL_CAST_START(args)
	local id = args.spellId
	if id == 322728 then
		warnControl:Show()
		control:Start()
	elseif id == 322727 then
		if self:CheckInterruptFilter(args.sourceGUID, false, true) then warnCleanse:Show(args.sourceName) end
		cleanse:Start()
	elseif id == 371519 then
		if self:CheckInterruptFilter(args.sourceGUID, false, true) then warnDevastation:Show(args.sourceName) end
	elseif id == 322737 then
		infernoCast:Start()
		warnInferno:Schedule(3)
		inferno:Start()
	elseif id == 322739 then
		warnDom:Show()
		domination:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if icons[id] and self.Options.SetIconOnBeacon and args.destGUID then
		self:ScanForMobs(args.destGUID, 1, icons[id], 1, nil, 20, "SetIconOnBeacon")
	end
	if id == 322728 then
		warnMind:CombinedShow(0.1, args.destName)
	elseif id == 371509 and self:AntiSpam(8, 371509) then
		warnReflect:Show(args.destName)
		reflectBuff:Start()
	elseif id == 322732 and self.Options.Nameplate2 and args.destGUID then
		DBM.Nameplate:Show(args.destGUID, 322732)
	elseif id == 322734 and self:IsStage(1) then
		self:SetStage(2)
		self:Unschedule(addsLoop)
		warnDefenders:Cancel()
		warnAdds:Cancel()
		defenders:Stop()
		adds:Stop()
		release:Stop()
		phase:Stop()
		control:Stop()
		warnPhase:Show()
		inferno:Start(15)
		domination:Start(31)
		berserk:Start()
	elseif id == 322739 then
		warnDomTarget:Show(args.destName)
	elseif id == 374653 then
		warnShade:Show()
		vulnerability:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 34189 and args:GetDestCreatureID() == 23191 and not self:IsInCombat() then
		intro:Start()
	elseif args.spellId == 371509 and self:IsInCombat() then
		reflect:Start()
	elseif args.spellId == 322732 then
		DBM.Nameplate:Hide(args.destGUID, 322732)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if self:IsStage(1) and msg:find(L.SummonPepel, 1, true) and self:AntiSpam(2, 322743) then
		self.vb.release = self.vb.release + 1
		release:Start(nil, self.vb.release)
		warnSorcerer:Show()
	end
end

function mod:SPELL_HEAL()
	warnHeal:Show()
	if self.Options.RaidSay and IsInRaid() then SendChatMessage(L.HealMessage, "RAID") end
end

function mod:UNIT_DIED(args)
	DBM.Nameplate:Hide(args.destGUID, 322732)
end

function mod:UNIT_HEALTH(unit)
	if self:GetUnitCreatureId(unit) ~= 23191 then return end
	local maximum = UnitHealthMax(unit)
	if maximum > 0 and UnitHealth(unit) * 100 <= maximum then DBM:EndCombat(self) end
end
end
loadModule(pack.modId, pack.private)
end

-- TeronGorefiend.lua
do
local function loadModule(...)
local _, BT = ...
local mod, L = BT.New("TeronGorefiend", 22871)
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 373799 373807 373795",
	"SPELL_AURA_APPLIED 373795 373811 373792 373793 373801 373804",
	"SPELL_AURA_APPLIED_DOSE 373795 373811 373792 373793",
	"SPELL_CAST_SUCCESS 373803 373796 373804 373791",
	"SPELL_DAMAGE 373793 373792"
)

local frost, suffering, darkness = DBM:GetSpellInfo(373791), DBM:GetSpellInfo(373799), DBM:GetSpellInfo(373807)
local freezing, repose = DBM:GetSpellInfo(373795), DBM:GetSpellInfo(373811)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1) .. " - " .. frost)
local warnFreezing = mod:NewStackAnnounce(373795, 2, nil, "Tank")
local warnCold = mod:NewSpecialWarningGTFO(373796, "SpellCaster", nil, nil, 4, 2)
local warnMove = mod:NewSpecialWarningMove(373793, nil, nil, nil, 1, 6)
local intro = mod:NewCombatTimer(20)
local nextFreeze = mod:NewCDTimer(6, 373795, nil, "Tank", nil, 3)
local coldCast = mod:NewCastTimer(7, 373798, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local cold = mod:NewCDTimer(10, 373796, nil, "SpellCaster", nil, 4, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)
local phase = mod:NewPhaseTimer(120, nil, "NextStage", nil, nil, 4)
local warnPhase = mod:NewSpecialWarning("StageSoon", nil, nil, nil, 1, 2)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2) .. " - " .. suffering)
local warnDisease = mod:NewTargetAnnounce(373801, 3)
local warnBlood = mod:NewTargetAnnounce(373804, 3)
local warnBloodYou = mod:NewSpecialWarningYou(373804, nil, nil, nil, 4, 2)
local warnDodge = mod:NewSpecialWarningDodge(373803, nil, nil, nil, 4, 2)
local blood = mod:NewCDTimer(15, 373804, nil, "SpellCaster", nil, 3)
local disease = mod:NewCDTimer(10, 373801, nil, "RemoveDisease")
local decapitate = mod:NewCDTimer(12, 373803, nil, "Melee", nil, 5, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3) .. " - " .. darkness)
local warnRepose = mod:NewStackAnnounce(373811, 2, nil, "Tank")
local nextRepose = mod:NewCDTimer(6, 373811, nil, "Tank", nil, 3)
local berserk = mod:NewBerserkTimer(90)
mod:AddRangeFrameOption(9, nil, true)
mod:AddBoolOption("RaidTimer", false)
mod:AddInfoFrameOption(373795, true)

local function nextStage(self, name, delay)
	phase:Stop()
	warnPhase:Cancel()
	if delay < 110 then warnPhase:Schedule(110 - delay, name) end
	BT.Open(phase, 120, delay, name)
	if self.Options.RaidTimer and delay < 120 then DBM:CreatePizzaTimer(120 - delay, L.StageChange) end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self:IsInCombat() and msg:find(L.CamStart, 1, true) and self:AntiSpam(10, "intro") then
		intro:Start()
		if self.Options.RaidTimer then DBM:CreatePizzaTimer(20, L.Pull) end
	end
end

function mod:OnCombatStart(delay)
	intro:Stop()
	self:SetStage(1)
	if self.Options.RangeFrame then DBM.RangeCheck:Show(9) end
	BT.Open(cold, 10, delay)
	nextStage(self, suffering, delay)
end

function mod:OnCombatEnd(_, cleanup)
	if cleanup then return end
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
	if self.Options.RaidTimer then DBT:CancelBar(L.StageChange) end
end

function mod:SPELL_CAST_START(args)
	local id = args.spellId
	if id == 373799 and self:IsStage(1) then
		self:SetStage(2)
		cold:Stop()
		coldCast:Stop()
		nextFreeze:Stop()
		warnDodge:Schedule(10)
		disease:Start(13)
		blood:Start()
		decapitate:Start()
		nextStage(self, darkness, 0)
		if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	elseif id == 373795 then
		nextFreeze:Start()
	elseif id == 373807 and not self:IsStage(3) then
		self:SetStage(3)
		phase:Stop()
		warnPhase:Cancel()
		blood:Stop()
		disease:Stop()
		decapitate:Stop()
		warnDodge:Cancel()
		nextRepose:Start()
		berserk:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 373811 or id == 373795 then
		local stacks = id == 373811 and warnRepose or warnFreezing
		stacks:Show(args.destName, args.amount or 1)
		if self.Options.InfoFrame then
			local name = id == 373811 and repose or freezing
			DBM.InfoFrame:SetHeader(name)
			DBM.InfoFrame:Show(30, "playerdebuffstacks", name, 2)
		end
	elseif id == 373793 or id == 373792 then
		if args:IsPlayer() and self:AntiSpam(2, "cold") then warnMove:Show() end
	elseif id == 373801 then
		if self:AntiSpam(1, 373801) then disease:Start() end
		warnDisease:CombinedShow(0.1, args.destName)
	elseif id == 373804 then
		warnBlood:CombinedShow(0.1, args.destName)
		if args:IsPlayer() then warnBloodYou:Show() end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	local id = args.spellId
	if id == 373803 then
		warnDodge:Cancel()
		warnDodge:Schedule(10)
		decapitate:Start()
	elseif id == 373796 then
		cold:Start()
		coldCast:Start()
		warnCold:Show(args.spellName)
	elseif id == 373804 then
		blood:Start()
	elseif id == 373791 and self:IsStage(1) and self:AntiSpam(3, 373791) then
		cold:Stop()
		cold:Start()
		nextStage(self, suffering, 0)
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID)
	if destGUID == UnitGUID("player") and GetUnitSpeed("player") == 0 and self:AntiSpam(2, "cold") then
		warnMove:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Bloodboil.lua
do
local function loadModule(...)
local _, BT = ...
local mod = BT.New("Bloodboil", 22948)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 373745 373748",
	"SPELL_AURA_APPLIED 373749",
	"SPELL_AURA_APPLIED_DOSE 373749"
)

local warnWave = mod:NewSpecialWarningCast(373748, nil, nil, nil, 3)
local warnBlood = mod:NewSpecialWarningStack(373749, nil, 2, nil, nil, 1, 2)
local waveCast = mod:NewCastTimer(3, 373748, nil, nil, nil, 3, nil, DBM_COMMON_L.IMPORTANT_ICON)
local strikeCast = mod:NewCastTimer(1.5, 373745, nil, "Tank", nil, 2)
local strike = mod:NewCDTimer(7.5, 373745, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)
local filth = DBM:GetSpellInfo(373742)
mod:AddInfoFrameOption(373742)
mod:AddRangeFrameOption(8, nil, true)
mod:AddBoolOption("RemoveHealthBuffs", true)

function mod:OnCombatStart(delay)
	if self.Options.InfoFrame then
		DBM.InfoFrame:SetHeader(filth)
		DBM.InfoFrame:Show(30, "playerdebuffstacks", filth, 2)
	end
	if self.Options.RangeFrame then DBM.RangeCheck:Show(8) end
	if self.Options.RemoveHealthBuffs then
		self:Schedule(0.1, BT.RemoveBuffs, self, 47440, 48161, 48162, 72590)
	end
	BT.Open(strike, 15.5, delay)
end

function mod:OnCombatEnd()
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373745 then
		strikeCast:Start()
		strike:Start()
	elseif args.spellId == 373748 then
		warnWave:Show()
		waveCast:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if (args.amount or 1) >= 2 and args:IsPlayer() and self:AntiSpam(2, 373749) then
		warnBlood:Show(args.amount)
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- EssenceOfSouls.lua
do
local function loadModule(...)
local _, BT = ...
local mod, L = BT.New("EssenceOfSouls", 22856)
mod:SetBossHealthInfo(23420, L.Anger, 23419, L.Desire, 23418, L.Suffering)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 371985 371999 371989 371997",
	"SPELL_AURA_APPLIED_DOSE 371989 371997",
	"SPELL_CAST_START 371993 371992",
	"SPELL_CAST_SUCCESS 371984 371999 371994 371986 371980",
	"UNIT_DIED"
)

local warnPhase = mod:NewSpecialWarning("StageSoon", nil, nil, nil, 1, 2)
local nextEssence = mod:NewTimer(11, "NextEssence", 371997, nil, nil, 4)
local phase = mod:NewTimer(101, "StageDuration", 371989, nil, nil, 3)
local warnRage = mod:NewTargetAnnounce(371999, 3)
local warnGrip = mod:NewStackAnnounce(371997, 2, nil, "Tank")
local warnDispel = mod:NewSpecialWarningDispel(371999, "RemoveCurse", nil, nil, 1, 2)
local warnKick = mod:NewSpecialWarningInterrupt(371993, "HasInterrupt", nil, nil, 1, 2)
local warnThirst = mod:NewSpecialWarningMoveAway(371992, "Melee", nil, nil, 4, 2)
local warnDeceit = mod:NewSpecialWarningStack(371989, nil, 10, nil, nil, 1, 6)
local warnFever = mod:NewTargetAnnounce(371985, 3)
local warnMove = mod:NewSpecialWarningGTFO(371984, nil, nil, nil, 1, 2)
local rage = mod:NewCDTimer(20, 371999, nil, nil, nil, 5)
local thirst = mod:NewCDTimer(18, 371992, nil, nil, nil, 5, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)
local kick = mod:NewCDTimer(10, 371993, nil, nil, nil, 5)
local move = mod:NewCDTimer(9, 371984, nil, nil, nil, 3)
local deceit = DBM:GetSpellInfo(371989)
local stages = {L.Anger, L.Desire, L.Suffering}
local spirits = {}
mod:AddInfoFrameOption(371989, true)
mod:AddRangeFrameOption(9, nil, true)

local function resetSpirits(self)
	table.wipe(spirits)
	self.vb.spirits = 0
end

mod.OnTimerRecovery = resetSpirits

function mod:OnCombatStart()
	resetSpirits(self)
	self:SetStage(1)
	if self.Options.RangeFrame then DBM.RangeCheck:Show(9) end
end

function mod:OnCombatEnd()
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
	table.wipe(spirits)
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 371985 then
		warnFever:CombinedShow(0.1, args.destName)
	elseif id == 371999 then
		warnRage:CombinedShow(0.1, args.destName)
		warnDispel:Show(args.destName)
	elseif id == 371997 then
		warnGrip:Show(args.destName, args.amount or 1)
	elseif id == 371989 then
		if args:IsPlayer() and (args.amount or 1) >= 10 and self:AntiSpam(4, 371989) then
			warnDeceit:Show(args.amount)
		end
		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			DBM.InfoFrame:SetHeader(deceit)
			DBM.InfoFrame:Show(30, "playerdebuffstacks", deceit, 2)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_START(args)
	if args.spellId == 371992 then
		warnThirst:Cancel()
		warnThirst:Schedule(17)
		thirst:Start()
	elseif args.spellId == 371993 and self:AntiSpam(3, 371993) then
		kick:Start()
		warnKick:Show(args.sourceName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local id = args.spellId
	if id == 371980 or id == 371984 then
		move:Start()
		if id == 371984 then warnMove:Show(args.spellName) end
	elseif id == 371994 or (id == 371999 and self:AntiSpam(3, 371999)) then
		rage:Start()
	elseif id == 371986 then
		warnThirst:Cancel()
		warnThirst:Schedule(14)
		thirst:Start(15)
	end
end

function mod:UNIT_DIED(args)
	if args:GetDestCreatureID() ~= 23469 or spirits[args.destGUID] or self.vb.spirits >= 8 then return end
	spirits[args.destGUID] = true
	self.vb.spirits = self.vb.spirits + 1
	if self.vb.spirits == 8 then
		self:SetStage((self.vb.phase or 1) % 3 + 1)
		local name = stages[self.vb.phase]
		nextEssence:Start(nil, name)
		phase:Start()
		warnPhase:Show(name)
		self:Schedule(2, resetSpirits, self)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Shahraz.lua
do
local function loadModule(...)
local _, BT = ...
local mod, L = BT.New("Shahraz", 22947)
mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 374696 374699 374706",
	"SPELL_AURA_APPLIED 374701 374707 374690 374691",
	"SPELL_AURA_APPLIED_DOSE 374690 374691",
	"SPELL_AURA_REMOVED 374701 374707",
	"SPELL_CAST_SUCCESS 374693 374698 382835",
	"UNIT_DIED"
)

local warnBond = mod:NewTargetNoFilterAnnounce(374706, 4)
local warnAttraction = mod:NewSpecialWarningMoveAway(374699, nil, nil, nil, 1, 2)
local warnMove = mod:NewSpecialWarningGTFO(374706, nil, nil, nil, 1, 2)
local warnPassion = mod:NewSpecialWarningStack(374690, nil, 30, nil, nil, 1, 6)
local warnPunishment = mod:NewSpecialWarningSoon(374696, nil, nil, nil, 1, 2)
local punishment = mod:NewCDTimer(40, 374696, nil, nil, nil, 3)
local phase = mod:NewPhaseTimer(125, nil, "Stage", nil, nil, 4)
local attraction = mod:NewCDTimer(40, 374699, nil, nil, nil, 4)
local bond = mod:NewCDTimer(40, 374706, nil, nil, nil, 3)
local desire = mod:NewCDTimer(40, 374693, nil, nil, nil, 3)
local passion = DBM:GetSpellInfo(374691)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)
mod:AddSetIconOption("SetIconOnFatalAttraction", 374699, true, 0, {6, 7, 8})
mod:AddSetIconOption("SetIconOnDustructiveBond", 374706, true, 0, {3, 4, 5})
DBM.MindControl:Register(mod, 374693, 374692, 374694, 374695)
mod:AddBoolOption("RemoveHealthBuffs", true)
mod:AddInfoFrameOption(374691, true)

local function startPhase(self)
	if not self:IsStage(1) then return end
	self:SetStage(2)
	attraction:Start(10)
	desire:Start(16)
	punishment:Start(20)
	bond:Start(34)
	phase:Start(nil, 1)
end

local function endPhase(self)
	if not self:IsStage(2) then return end
	self:SetStage(1)
	attraction:Stop()
	desire:Stop()
	punishment:Stop()
	bond:Stop()
	phase:Stop()
end

local function resetState(self)
	self.vb.bondIcon = 5
	self.vb.attractionIcon = 8
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart()
	resetState(self)
	self:SetStage(1)
	if self.Options.RemoveHealthBuffs then self:Schedule(0.1, BT.RemoveBuffs, self, 48169) end
end

function mod:OnCombatEnd()
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 374701 then
		if args:IsPlayer() then warnAttraction:Show() end
		if self.Options.SetIconOnFatalAttraction and self.vb.attractionIcon >= 6 then
			self:SetIcon(args.destName, self.vb.attractionIcon)
			self.vb.attractionIcon = self.vb.attractionIcon - 1
		end
	elseif id == 374707 then
		if args:IsPlayer() then warnMove:Show(args.spellName) end
		warnBond:CombinedShow(0.1, args.destName)
		if self.Options.SetIconOnDustructiveBond and self.vb.bondIcon >= 3 then
			self:SetIcon(args.destName, self.vb.bondIcon)
			self.vb.bondIcon = self.vb.bondIcon - 1
		end
	elseif id == 374690 or id == 374691 then
		if args:IsPlayer() and (args.amount or 1) >= 30 and self:AntiSpam(4, "passion") and not self:IsTank() then
			warnPassion:Show(args.amount)
			local remaining = punishment:GetRemaining()
			if remaining > 0 and remaining < 5 then
				warnPunishment:Show()
				warnPunishment:Play("aesoon")
			end
		end
		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			DBM.InfoFrame:SetHeader(passion)
			DBM.InfoFrame:Show(30, "playerdebuffstacks", passion, 2)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if (args.spellId == 374707 and self.Options.SetIconOnDustructiveBond) or
		(args.spellId == 374701 and self.Options.SetIconOnFatalAttraction) then
		self:RemoveIcon(args.destName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 374693 and self:AntiSpam(1, 374693) then
		desire:Start()
	elseif args.spellId == 374698 then
		startPhase(self)
	elseif args.spellId == 382835 then
		endPhase(self)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 374696 then
		punishment:Start()
	elseif args.spellId == 374699 then
		self.vb.attractionIcon = 8
		attraction:Start()
	elseif args.spellId == 374706 then
		self.vb.bondIcon = 5
		bond:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.PhaseM, 1, true) then startPhase(self) end
end

function mod:UNIT_DIED(args)
	local cid = args:GetDestCreatureID()
	if cid == 24504 or cid == 90040 then endPhase(self) end
end
end
loadModule(pack.modId, pack.private)
end

-- IllidariCouncil.lua
do
local function loadModule(...)
local _, BT = ...
local mod, L = BT.New("Council", 22949, 22950, 22951, 22952)
mod:SetUsedIcons(1)
mod:SetBossHealthInfo(22949, L.Gathios, 22950, L.Zerevor, 22951, L.Malande, 22952, L.Veras)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 41455",
	"SPELL_CAST_SUCCESS 41455",
	"SPELL_AURA_APPLIED 376223 41485 41482 41541 41476 41475 41452 41453 41450 41451",
	"SPELL_AURA_REMOVED 41479 41485 376223",
	"SPELL_HEAL 376235",
	"SPELL_PERIODIC_HEAL 376235"
)

local warnPoison = mod:NewTargetNoFilterAnnounce(41485, 3, nil, "Healer", 3)
local warnVanish = mod:NewTargetNoFilterAnnounce(41476, 3)
local warnVanishEnd = mod:NewEndAnnounce(41476, 3)
local warnDevotion = mod:NewSpellAnnounce(41452, 3, nil, "Physical", 2)
local warnResistance = mod:NewSpellAnnounce(41453, 3, nil, "-Physical", 2)
local warnShield = mod:NewSpecialWarningReflect(41475, "Dps", nil, nil, 1, 2)
local warnFlame = mod:NewSpecialWarningMove(376223, nil, nil, nil, 1, 2)
local yellFlame = mod:NewYell(376223)
local yellFades = mod:NewShortFadesYell(376223)
local warnBlizzard = mod:NewSpecialWarningMove(41482, nil, nil, nil, 1, 2)
local warnConsecration = mod:NewSpecialWarningMove(41541, nil, nil, nil, 1, 2)
local warnKick = mod:NewSpecialWarningInterrupt(41455, "HasInterrupt", nil, 2, 1, 2)
local warnImmune = mod:NewSpecialWarning("Immune", false)
local vanish = mod:NewBuffActiveTimer(31, 41476, nil, nil, nil, 6)
local flame = mod:NewBuffActiveTimer(14, 376223, nil, nil, nil, 6)
local shield = mod:NewBuffActiveTimer(20, 41475, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON .. DBM_COMMON_L.DAMAGE_ICON)
local meleeImmune = mod:NewTargetTimer(15, 41450, nil, "Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local spellImmune = mod:NewTargetTimer(15, 41451, nil, "-Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local devotion = mod:NewBuffActiveTimer(30, 41452, nil, "Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local resistance = mod:NewBuffActiveTimer(30, 41453, nil, "-Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local heal = mod:NewCDTimer(14, 41455, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
local berserk = mod:NewBerserkTimer(900)
mod:AddSetIconOption("PoisonIcon", 41485, true, 0, {1})
BT.TrackHealing(mod)

local function resetState(self)
	BT.ResetHealing(self, 172125000)
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	resetState(self)
	BT.Open(berserk, 900, delay)
	BT.Open(flame, 16, delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22949, "Council", wipe)
	BT.EndHealing(self)
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 376223 then
		if self:AntiSpam(1, 376223) then flame:Start() end
		if args:IsPlayer() and self:AntiSpam(3, "bomb") then
			yellFlame:Yell()
			yellFades:Countdown(id)
			warnFlame:Show()
			warnFlame:Play("runaway")
		end
	elseif id == 41485 then
		warnPoison:Show(args.destName)
		if self.Options.PoisonIcon then self:SetIcon(args.destName, 1) end
	elseif (id == 41482 or id == 41541) and args:IsPlayer() and self:AntiSpam(3, id) and not self:IsTrivial() then
		local warning = id == 41482 and warnBlizzard or warnConsecration
		warning:Show()
		warning:Play("runaway")
	elseif id == 41476 then
		warnVanish:Show(args.destName)
		vanish:Start()
	elseif id == 41475 and not self:IsTrivial() then
		warnShield:Show(args.destName)
		warnShield:Play("stopattack")
		shield:Start()
	elseif id == 41452 and args:GetDestCreatureID() == 22949 then
		warnDevotion:Show()
		devotion:Start()
	elseif id == 41453 and args:GetDestCreatureID() == 22949 then
		warnResistance:Show()
		resistance:Start()
	elseif id == 41450 and args:GetDestCreatureID() == 22951 then
		meleeImmune:Start(args.destName)
		warnImmune:Show(L.Melee)
	elseif id == 41451 and args:GetDestCreatureID() == 22951 then
		spellImmune:Start(args.destName)
		warnImmune:Show(L.Spell)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 41479 then
		vanish:Stop()
		warnVanishEnd:Show()
	elseif args.spellId == 41485 and self.Options.PoisonIcon then
		self:RemoveIcon(args.destName)
	elseif args.spellId == 376223 and args:IsPlayer() then
		yellFades:Cancel()
	end
end

function mod:SPELL_CAST_START(args)
	if self:CheckInterruptFilter(args.sourceGUID) then
		warnKick:Show(args.sourceName)
		warnKick:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS()
	heal:Start(13.3)
end
end
loadModule(pack.modId, pack.private)
end

-- Illidan.lua
do
local function loadModule(...)
local _, BT = ...
local mod, L = BT.New("Illidan", 22917)
mod:SetUsedIcons(7, 8)
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL", "CHAT_MSG_MONSTER_EMOTE")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 376251 376250 376285",
	"SPELL_AURA_APPLIED_DOSE 376251",
	"SPELL_AURA_REMOVED 376250 376285 376251",
	"SPELL_CAST_START 376249 41117 39849",
	"SPELL_CAST_SUCCESS 376250 376279 376276 41126 40647",
	"SPELL_DAMAGE 40841",
	"SPELL_MISSED 40841",
	"UNIT_DIED",
	"UNIT_HEALTH boss1 target focus",
	"SPELL_HEAL 376249",
	"SPELL_PERIODIC_HEAL 376249"
)

local warnParasite = mod:NewTargetAnnounce(376250, 3)
local warnFlightSoon = mod:NewPrePhaseAnnounce(2, 3)
local warnFlight = mod:NewPhaseAnnounce(2)
local warnEye = mod:NewSpellAnnounce(40018, 3)
local warnSoul = mod:NewTargetAnnounce(376249, 3)
local warnLanding = mod:NewPhaseAnnounce(3)
local warnDemon = mod:NewAnnounce("WarnDemon", 3, 376285)
local warnHuman = mod:NewAnnounce("WarnHuman", 3, 376249)
local warnBurst = mod:NewSpellAnnounce(41131, 3)
local warnFinalSoon = mod:NewPrePhaseAnnounce(4, 3)
local warnFinal = mod:NewPhaseAnnounce(4)
local parasiteYou = mod:NewSpecialWarningYou(376250, nil, nil, nil, 1, 2)
local yellParasite = mod:NewYell(376250)
local yellFades = mod:NewShortFadesYell(376250)
local warnShadowDemon = mod:NewSpecialWarningSwitch(41117, "Dps", nil, nil, 3, 2)
local warnMove = mod:NewSpecialWarningGTFO(40841, nil, nil, nil, 1, 2)
local soulYou = mod:NewSpecialWarningYou(376249, nil, nil, nil, 1, 2)

local nextParasite = mod:NewCDTimer(70, 376250, nil, nil, nil, 5)
local parasite = mod:NewTargetTimer(10, 376250, nil, false, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
local nextSoul = mod:NewCDTimer(23, 376249, nil, nil, nil, 3)
local nextBurst = mod:NewCDTimer(20, 41131, nil, nil, nil, 3)
local shadowDemon = mod:NewCDTimer(34, 41117, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
local nextHuman = mod:NewTimer(86, "TimerNextHuman", 376285, nil, nil, 6)
local nextDemon = mod:NewTimer(82, "TimerNextDemon", 40506, nil, nil, 6)
local changeForm = mod:NewTimer(10, "TimerChangeForm", 376249, nil, nil, 6)
local finalPhase = mod:NewPhaseTimer(30)
local intro = mod:NewCombatTimer(25)
local berserk = mod:NewBerserkTimer(720)
mod:AddRangeFrameOption(6, 40932)
mod:AddSetIconOption("SetIconOnSoul", 376249, true, 0, {7})
mod:AddSetIconOption("SetIconOnSoulAdds", 376250, true, 0, {8})
BT.TrackHealing(mod)

local function flight(self)
	if not self:IsStage(1) then return end
	self:SetStage(2)
	self.vb.firstFlame = nil
	self.vb.warnedFlight = true
	nextSoul:Stop()
	nextParasite:Stop()
	warnFlight:Show()
end

local function demonForm(self, fromAura)
	if self.vb.demon then return end
	if not self:IsStage(3) and not self:IsStage(4) then self:SetStage(3) end
	self.vb.demon = true
	self.vb.formCycle = true
	self.vb.seenDemon = true
	self.vb.soulDraws = 0
	self.vb.flameBursts = 0
	warnDemon:Show()
	nextDemon:Stop()
	changeForm:Cancel()
	if not fromAura then changeForm:Start(6) end
	nextSoul:Restart(fromAura and 27 or 33)
	nextParasite:Restart(fromAura and 37 or 43)
end

local function final(self)
	if self:IsStage(4) then return end
	self:SetStage(4)
	self.vb.warnedFinal = true
	self.vb.formCycle = false
	self.vb.demon = false
	self.vb.soulDraws = 0
	nextSoul:Stop()
	nextParasite:Stop()
	parasite:Cancel()
	nextBurst:Stop()
	shadowDemon:Stop()
	nextHuman:Stop()
	nextDemon:Stop()
	changeForm:Cancel()
	finalPhase:Start()
	changeForm:Schedule(76)
	warnFinal:Schedule(30)
	nextDemon:Start(92)
end

local function resetState(self)
	self.vb.firstFlame = nil
	self.vb.flameBursts = 0
	self.vb.warnedFlight = false
	self.vb.warnedFinal = false
	self.vb.seenDemon = false
	self.vb.formCycle = false
	self.vb.demon = false
	self.vb.soulDraws = 0
	BT.ResetHealing(self, 583200640)
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	intro:Stop()
	resetState(self)
	self:SetStage(1)
	BT.Open(nextParasite, 60, delay)
	BT.Open(nextSoul, 20, delay)
	BT.Open(berserk, 720, delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22917, "Illidan", wipe)
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
	BT.EndHealing(self)
end

function mod:FingerTarget(name)
	if not name or not self:IsInCombat() then return end
	if name == UnitName("player") then
		soulYou:Show()
		soulYou:Play("runout")
	end
	if self.Options.SetIconOnSoul then self:SetIcon(name, 7, 2) end
	warnSoul:Show(name)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 376285 then
		demonForm(self, true)
		changeForm:Cancel()
		nextHuman:Start(76)
	else
		warnParasite:Show(args.destName)
		parasite:Start(args.destName)
		if args:IsPlayer() then
			yellParasite:Yell()
			parasiteYou:Show()
			parasiteYou:Play("targetyou")
			yellFades:Countdown(args.spellId)
		end
		if self.Options.SetIconOnSoulAdds then self:SetIcon(args.destName, 8) end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 376285 then
		if not self:IsInCombat() or not self.vb.demon then return end
		self.vb.demon = false
		self.vb.soulDraws = 0
		nextHuman:Stop()
		nextBurst:Stop()
		shadowDemon:Stop()
		warnHuman:Show()
		if self:IsStage(3) or self:IsStage(4) then
			nextSoul:Restart(29.5)
			nextParasite:Restart(67)
			nextDemon:Start(69.5)
		end
	else
		parasite:Stop(args.destName)
		if args:IsPlayer() then yellFades:Cancel() end
		if self.Options.SetIconOnSoulAdds then self:RemoveIcon(args.destName) end
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 376249 then
		self:BossTargetScanner(args.sourceGUID, "FingerTarget", 0.1, 12, true, nil, nil, nil, true, true)
		if self:IsStage(3) or (self:IsStage(4) and self.vb.formCycle) then
			self.vb.soulDraws = self.vb.soulDraws + 1
			if self.vb.soulDraws == 1 then
				nextSoul:Start(self.vb.demon and 23 or 21.3)
			else
				-- The next draw follows the form change, even if its own bar is disabled.
				local demon = self.vb.demon
				local remaining = (demon and nextHuman or nextDemon):GetRemaining()
				if remaining <= 0 then remaining = demon and (76 - 27 - 23) or (69.5 - 29.5 - 21.3) end
				nextSoul:Start(remaining + (demon and 29.5 or 33))
			end
		elseif not self:IsStage(2) then
			nextSoul:Start()
		end
	elseif args.spellId == 41117 then
		warnShadowDemon:Show()
		warnShadowDemon:Play("killmob")
	elseif args.spellId == 39849 then
		flight(self)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local id = args.spellId
	if id == 376250 and self:AntiSpam(1, 376250) then
		if self:IsStage(1) then
			nextParasite:Start(60)
		elseif self:IsStage(4) then
			nextParasite:Start()
		else
			nextParasite:Stop()
		end
	elseif id == 376279 or id == 376276 then
		flight(self)
	elseif id == 41126 then
		warnBurst:Show()
		self.vb.flameBursts = self.vb.flameBursts + 1
		if self.vb.flameBursts < 3 then nextBurst:Start() end
	elseif id == 40647 then
		final(self)
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID)
	if destGUID == UnitGUID("player") and self:AntiSpam(4, 40841) then
		warnMove:Show((GetSpellInfo(40841)))
		warnMove:Play("runaway")
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_DIED(args)
	if not self:IsStage(2) then return end
	local cid = args:GetDestCreatureID()
	if cid ~= 22997 and cid ~= 4519 then return end
	if not self.vb.firstFlame then
		self.vb.firstFlame = args.destGUID
	elseif self.vb.firstFlame ~= args.destGUID then
		self:SetStage(3)
		self.vb.soulDraws = 0
		if self.Options.RangeFrame then DBM.RangeCheck:Show(6) end
		nextSoul:Start(32)
		nextParasite:Start(69.5)
		nextDemon:Start(72)
		warnLanding:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self:IsInCombat() then
		local first = msg:find(L.Pull, 1, true)
		if (first or msg:find(L.Pullf, 1, true)) and self:AntiSpam(20, "intro") then
			intro:Start(first and 38 or 25)
		end
	elseif msg:find(L.Flight, 1, true) or msg:find(L.Flames, 1, true) then
		flight(self)
	elseif msg:find(L.Eyebeam, 1, true) then
		warnEye:Show()
	elseif msg:find(L.Demon, 1, true) then
		demonForm(self)
	elseif msg:find(L.Phase4, 1, true) then
		final(self)
	elseif self.vb.seenDemon and msg:find(L.End, 1, true) then
		DBM:EndCombat(self)
	end
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	self:CHAT_MSG_MONSTER_YELL(msg)
	if self:IsInCombat() and msg:find(L.Demon, 1, true) and self:AntiSpam(5, "burst") then
		nextBurst:Start()
		shadowDemon:Start()
	end
end

function mod:UNIT_HEALTH(unit)
	if self:GetUnitCreatureId(unit) ~= 22917 then return end
	local maximum = UnitHealthMax(unit)
	if maximum <= 0 then return end
	local health = UnitHealth(unit) / maximum
	self.vb.bossMaxHealth = maximum
	if self:IsStage(1) and not self.vb.warnedFlight and health <= 0.69 then
		self.vb.warnedFlight = true
		warnFlightSoon:Show()
	elseif self:IsStage(3) and not self.vb.warnedFinal and health <= 0.35 then
		self.vb.warnedFinal = true
		warnFinalSoon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end
