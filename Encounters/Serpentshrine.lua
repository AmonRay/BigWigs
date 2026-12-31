-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Serpentshrine", kind = "RAID",
  name = ru and "Змеиное святилище" or "Serpentshrine Cavern",
  mapId = {863},
  zone = ru and {"Змеиное святилище"} or {"Serpentshrine Cavern"},
  subTabs = ru and {} or {},
  zonesEN = {"Serpentshrine Cavern"}, zonesRU = {"Змеиное святилище"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Hydross")

L:SetGeneralLocalization({
	name = "Hydross the Unstable"
})

L:SetWarningLocalization({
	WarnMark 		= "%s : %s",
	WarnPhase		= "%s Phase",
	SpecWarnMark	= "%s : %s"
})

L:SetTimerLocalization({
	TimerMark	= "Next %s : %s"
})

L:SetOptionLocalization({
	WarnMark		= "Show warning for Marks",
	WarnPhase		= "Show warning for next phase",
	SpecWarnMark	= "Show warning when Marks debuff damage over 100%",
	TimerMark		= "Show timer for next Marks"
})

L:SetMiscLocalization({
	Frost	= "Frost",
	Nature	= "Nature"
})

L = DBM:GetModLocalization("LurkerBelow")

L:SetGeneralLocalization({
	name = "The Lurker Below"
})

L:SetWarningLocalization({
	WarnSubmerge		= "Submerged",
	WarnEmerge			= "Emerged"
})

L:SetTimerLocalization({
	TimerSubmerge		= "Submerge CD",
	TimerEmerge			= "Emerge CD"
})

L:SetOptionLocalization({
	WarnSubmerge		= "Show warning when submerge",
	WarnEmerge			= "Show warning when emerge",
	TimerSubmerge		= "Show time for submerge",
	TimerEmerge			= "Show time for emerge"
})

L = DBM:GetModLocalization("Leotheras")

L:SetGeneralLocalization({
	name = "Leotheras the Blind"
})

L:SetWarningLocalization({
	WarnPhase		= "%s Phase"
})

L:SetTimerLocalization({
	TimerPhase	= "Next %s Phase"
})

L:SetOptionLocalization({
	WarnPhase		= "Show warning for next phase",
	TimerPhase		= "Show time for next phase"
})

L:SetMiscLocalization({
	Human		= "Human",
	Demon		= "Demon",
	YellDemon	= "Be gone, trifling elf%.%s*I am in control now!",
	YellPhase2	= "No... no! What have you done? I am the master! Do you hear me? I am... aaggh! Can't... contain him."
})

L = DBM:GetModLocalization("Fathomlord")

L:SetGeneralLocalization({
	name = "Fathom-Lord Karathress"
})

L:SetMiscLocalization({
	Caribdis	= "Fathom-Guard Caribdis",
	Tidalvess	= "Fathom-Guard Tidalvess",
	Sharkkis	= "Fathom-Guard Sharkkis"
})

L = DBM:GetModLocalization("Tidewalker")

L:SetGeneralLocalization({
	name = "Morogrim Tidewalker"
})

L:SetWarningLocalization({
	SpecWarnMurlocs	= "Murlocs Coming!"
})

L:SetTimerLocalization({
	TimerMurlocs	= "Murlocs"
})

L:SetOptionLocalization({
	SpecWarnMurlocs	= "Show special warning when Murlocs spawning",
	TimerMurlocs	= "Show timer for Murlocs spawning"
})

L = DBM:GetModLocalization("Vashj")

L:SetGeneralLocalization({
	name = "Lady Vashj"
})

L:SetWarningLocalization({
	WarnElemental		= "Tainted Elemental Soon (%s)",
	WarnStrider			= "Strider Soon (%s)",
	WarnNaga			= "Naga Soon (%s)",
	WarnShield			= "Shield %d/4 down",
	WarnLoot			= "Tainted Core on >%s<",
	SpecWarnElemental	= "Tainted Elemental - Switch!"
})

L:SetTimerLocalization({
	TimerElementalActive	= "Elemental Active",
	TimerElemental			= "Elemental CD (%d)",
	TimerStrider			= "Next Strider (%d)",
	TimerNaga				= "Next Naga (%d)"
})

L:SetOptionLocalization({
	WarnElemental		= "Show pre-warning for next Tainted Elemental",
	WarnStrider			= "Show pre-warning for next Strider",
	WarnNaga			= "Show pre-warning for next Naga",
	WarnShield			= "Show warning for Phase 2 shield down",
	WarnLoot			= "Show warning for Tainted Core loot",
	TimerElementalActive	= "Show timer for how long Tainted Elemental is active",
	TimerElemental		= "Show timer for Tainted Elemental cooldown",
	TimerStrider		= "Show timer for next Strider",
	TimerNaga			= "Show timer for next Naga",
	SpecWarnElemental	= "Show special warning when Tainted Elemental coming",
	AutoChangeLootToFFA	= "Switch loot mode to Free for All in Phase 2"
})

L:SetMiscLocalization({
	DBM_VASHJ_YELL_PHASE2	= "The time is now! Leave none standing!",
	DBM_VASHJ_YELL_PHASE3	= "You may want to take cover.",
	LootMsg					= "([^%s]+).*Hitem:(%d+)"
})

L = DBM:GetModLocalization("Hydross")

L:SetTimerLocalization({
	TimerMarkOfHydross = "Mark of Hydross %s%%",
	TimerMarkOfCorruption = "Mark of Corruption %s%%"
})

L:SetWarningLocalization({
	WarnMarkOfHydross = "Mark of Hydross %s%%",
	WarnMarkOfCorruption = "Mark of Corruption %s%%",
	SpecWarnThreatReset = "Threat reset - stop attacking!",
	Yad = "Corrupted phase - enter the pool",
	Chis = "Clean phase"
})

L:SetOptionLocalization({
	TimerMarkOfHydross = "Show timer for Mark of Hydross",
	TimerMarkOfCorruption = "Show timer for Mark of Corruption",
	WarnMarkOfHydross = "Show warning for Mark of Hydross",
	WarnMarkOfCorruption = "Show warning for Mark of Corruption",
	SpecWarnThreatReset = "Show warning for Threat reset - stop attacking!",
	SetIconOnSklepTargets = "Mark water tomb targets",
	SetIconOnKorTargets = "Mark corrosion targets",
	Yad = "Show warning for Corrupted phase - enter the pool",
	Chis = "Show warning for Clean phase",
	AnnounceSklep = "Announce water tomb targets",
	AnnounceKor = "Announce corrosion targets"
})

L:SetMiscLocalization({
	YellPull = "I cannot allow you to interfere!",
	YellPoison = "Aaghh, the poison...",
	YellWater = "Better, much better.",
	SklepIcon = "Water Tomb {rt%d} on %s",
	KorIcon = "Corrosion {rt%d} on %s"
})

L = DBM:GetModLocalization("Tidewalker")

L:SetTimerLocalization({
	TimerMurlocks = "Murlocs"
})

L:SetWarningLocalization({
	WarnMurlocksSoon = "Murlocs soon",
	WarnGlobes = "Water globules!"
})

L:SetOptionLocalization({
	WarnMurlocksSoon = "Show warning for Murlocs soon",
	WarnGlobes = "Show warning for Water globules!",
	TimerMurlocks = "Show timer for Murlocs"
})

L:SetMiscLocalization({
	YellPull = "Flood of the deep, take you!",
	EmoteMurlocs = "The violent earthquake has alerted nearby murlocs!",
	EmoteGraves = "%s sends his enemies to their watery graves!",
	EmoteGlobes = "%s summons watery globules!"
})

L = DBM:GetModLocalization("Leotheras")

L:SetTimerLocalization({
	TimerDemon = "Demon form",
	TimerNormal = "Normal form",
	TimerInnerDemons = "Mind control"
})

L:SetOptionLocalization({
	TimerDemon = "Show timer for Demon form",
	TimerNormal = "Show timer for Normal form",
	TimerInnerDemons = "Show timer for Mind control",
	KleiIcon = "Mark brand targets",
	SetIconOnDemonTargets = "Mark Inner Demon targets",
	SetIconOnPepelTargets = "Mark Incinerate targets",
	AnnounceKlei = "Announce brand targets",
	PepelShieldFrame = "Show the remaining shield",
	AnnouncePepel = "Announce Incinerate targets"
})

L:SetMiscLocalization({
	YellPull = "Finally, my banishment ends!",
	YellShadow = "No... no! What have you done? I am the master! You hear me? I... aaghh, I cannot contain him.",
	PepelIcon = "Incinerate {rt%d} on %s",
	IncinerateTarget = "Incinerate on %s",
	Power = "Energy",
	Klei = "Brand {rt%d} on %s"
})

L = DBM:GetModLocalization("LurkerBelow")

L:SetTimerLocalization({
	Submerge = "Submerge",
	Emerge = "Emerge"
})

L:SetOptionLocalization({
	Submerge = "Show timer for Submerge",
	Emerge = "Show timer for Emerge"
})

L:SetMiscLocalization({
	EmoteSpout = "%s takes a deep breath."
})

L = DBM:GetModLocalization("Fathomlord")

L:SetOptionLocalization({
	HealthFrameBoss = "Show council health",
	SetIconOnSvazTargets = "Mark Flame Link targets",
	SetIconOnStrela = "Mark arrow targets",
	AnnounceSvaz = "Announce Flame Link targets"
})

L:SetMiscLocalization({
	YellPull = "Guards, attention! We have visitors...",
	SvazIcon = "Flame Link {rt%d} on %s",
	Karat = "Karathress",
	Volni = "Tidalvess",
	Shark = "Sharkkis",
	Karib = "Caribdis"
})

L = DBM:GetModLocalization("Vashj")

L:SetTimerLocalization({
	Strider = "Strider",
	TaintedElemental = "Tainted Elemental",
	Naga = "Elite"
})

L:SetWarningLocalization({
	WarnCore = "%s has the Tainted Core",
	WarnPhase = "Phase %d",
	SpecWarnStaticAngerNear = "Static Charge nearby - move away!"
})

L:SetOptionLocalization({
	WarnCore = "Show warning for target has the Tainted Core",
	WarnPhase = "Show warning for Phase %d",
	Strider = "Show timer for Strider",
	TaintedElemental = "Show timer for Tainted Elemental",
	Naga = "Show timer for Elite",
	Elem = "Mark elementals",
	AnnounceStatic = "Announce Static Charge targets",
	SpecWarnStaticAngerNear = "Show warning for Static Charge nearby - move away!"
})

L:SetMiscLocalization({
	YellPhase2 = "The time is now! Leave none standing!",
	YellPhase3 = "You may want to take cover.",
	TaintedElemental = "Tainted Elemental",
	StaticIcon = "Static Charge {rt%d} on %s"
})

L = DBM:GetModLocalization("Gorelac")

L:SetGeneralLocalization({
	name = "Gore'lac"
})

L = DBM:GetModLocalization("TrashMobs")

L:SetGeneralLocalization({
	name = "Serpentshrine trash"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end
local DBML = DBM_CORE_L
local L

L = DBM:GetModLocalization("Hydross")

L:SetGeneralLocalization {
	name = "Гидросс Нестабильный"
}

L:SetTimerLocalization {
	TimerMarkOfHydross = "Знак Гидроса %s%%",
	TimerMarkOfCorruption = "Знак порчи %s%%"
}

L:SetWarningLocalization {
	WarnMarkOfHydross    = "Знак Гидроса %s%%",
	WarnMarkOfCorruption = "Знак порчи %s%%",
	SpecWarnThreatReset  = "Сброс угрозы - АСТАНАВИТЕСЬ!!!!",
	Yad                  = "ГРЯЗНАЯ ФАЗА, БЕГИТЕ В ЛУЖУ",
	Chis                 = "Чистая фаза"
}

L:SetOptionLocalization {
	TimerMarkOfHydross    = "Таймер $spell:38215",
	TimerMarkOfCorruption = "Таймер $spell:38219",
	WarnMarkOfHydross     = DBML.AUTO_ANNOUNCE_OPTIONS.spell:format(38215, GetSpellInfo(38215)),
	WarnMarkOfCorruption  = DBML.AUTO_ANNOUNCE_OPTIONS.spell:format(38219, GetSpellInfo(38219)),
	SpecWarnThreatReset   = "Спец. предупреждение о сбрасывании угрозы",
	SetIconOnSklepTargets = "Устанавливать иконки на цели $spell:309046",
	SetIconOnKorTargets   = "Устанавливать иконки на цели $spell:309065",
	Yad                   = "Объявлять перефазу ",
	Chis                  = "Объявлять перефазу  ",
	AnnounceSklep         = "Объявлять игроков, на кого установлен $spell:309046, в рейд чат",
	AnnounceKor           = "Объявлять игроков, на кого установлена $spell:309065, в рейд чат "
}

L:SetMiscLocalization {
	YellPull = "Я не позволю вам вмешиваться!",
	YellPoison = "Агрррхх, яд.",
	YellWater = "Так лучше, намного лучше.",
	SklepIcon = "Водяная гробница {rt%d} установлена на: %s",
	KorIcon = "Коррозия {rt%d} установлена на: %s"
}

L = DBM:GetModLocalization("Tidewalker")

L:SetGeneralLocalization {
	name = "Морогрим Волноступ"
}

L:SetTimerLocalization {
	TimerMurlocks = "Мурлоки"
}

L:SetWarningLocalization {
	WarnMurlocksSoon = "Мурлоки на подходе",
	WarnGlobes       = "Глобулы!"
}

L:SetOptionLocalization {
	WarnMurlocksSoon = "Обьявлять о скором вызове мурлоков",
	WarnGlobes       = "Объявлять о появлении глобул",
	TimerMurlocks    = "Отсчет времени до вызова мурлоков"
}

L:SetMiscLocalization {
	YellPull     = "Да поглотит вас пучина вод!",
	EmoteMurlocs = "Сильный толчок землетрясения насторожил мурлоков поблизости!",
	EmoteGraves  = "%s отправляет своих врагов в водяные могилы!",
	EmoteGlobes  = "%s призывает водяные шары!"
}

L = DBM:GetModLocalization("Leotheras")

L:SetGeneralLocalization {
	name = "Леотерас Слепец"
}

L:SetTimerLocalization {
	TimerDemon = "Форма демона",
	TimerNormal = "Обычная форма",
	TimerInnerDemons = "Контроль над разумом"
}

L:SetWarningLocalization {
	WarnPhase2Soon = "Скоро переход в фазу 2",
}

L:SetOptionLocalization {
	TimerDemon            = "Отсчет времени до превращения в демона",
	TimerNormal           = "Отсчет времени до конца формы демона",
	TimerInnerDemons      = "Таймер $spell:37676",
	KleiIcon              = DBML.AUTO_ICONS_OPTION_TARGETS:format(310496),
	SetIconOnDemonTargets = "Устанавливать иконки на цели демонов",
	SetIconOnPepelTargets = "Устанавливать иконки на цели испепеления",
	WarnPhase2Soon        = "Предупреждать заранее о переходе в фазу 2 (на ~37%)",
	AnnounceKlei          = "Объявлять игроков, на кого установлено клеймо, в рейд чат",
	PepelShieldFrame      = "Показать людей с индикатором здоровья для Испепеления",
	AnnouncePepel         = "Объявлятьв игроков, на кого установлено испепеление, в рейд чат ",
}

L:SetMiscLocalization {
	YellPull         = "Наконец-то мое заточение окончено!",
	YellDemon        = "Прочь, жалкий эльф. Настало мое время!",
	YellShadow       = "Нет... нет! Что вы наделали? Я – главный! Слышишь меня? Я... Ааааах! Мне его... не удержать.",
	PepelIcon        = "Испепеление {rt%d} установлено на %s",
	IncinerateTarget = "Испепеление: %s",
	Power            = "Энергия",
	Klei             = "Клеймо {rt%d} установлено на %s"
}

L = DBM:GetModLocalization("LurkerBelow")

L:SetGeneralLocalization {
	name = "Скрытень из глубин"
}

L:SetTimerLocalization {
	Submerge = "Погружение",
	Emerge   = "Появление"

}

L:SetWarningLocalization {
	WarnSubmerge = "Скоро погружение",
	WarnEmerge   = "Скоро появление"
}

L:SetOptionLocalization {
	WarnSubmerge = "Объявлять погружение",
	WarnEmerge   = "Объявлять появление",
	Submerge     = "Отсчет времени до погружения",
	Emerge       = "Отсчет времени до появления"
}

L:SetMiscLocalization {
	EmoteSpout = "%s делает глубокий вдох."
}

L = DBM:GetModLocalization("Fathomlord")

L:SetGeneralLocalization {
	name = "Повелитель глубин Каратресс"
}

L:SetTimerLocalization {
	TimerKaraTarget = "Преследование на %s"
}

L:SetWarningLocalization {
	WarnKaraTarget = "Каратес преследует %s",
	SpecWarnKaraTarget = "Вас преследует Каратес - бегите"
}

L:SetOptionLocalization {
	HealthFrameBoss      = "Показывать здоровье боссов в фазе 1",
	WarnPhase2Soon       = "Предупреждать заранее о переходе в фазу 2 (на ~52%)",
	SetIconOnSvazTargets = "Устанавливать иконки на цели испепеления",
	SetIconOnStrela      = "Устанавливать иконки на цель стрелы",
	AnnounceSvaz         = "Объявлятьв игроков, на кого установлено $spell:309261, в рейд чат ",
	WarnKaraTarget       = "Обьявлять цели преследуемые Каратесом",
	SpecWarnKaraTarget   = "Спец. предупреждение для преследуемого Каратесом",
	TimerKaraTarget      = "Отсчет времени до смены цели Каратеса"
}

L:SetMiscLocalization {
	YellPull   = "Стража, к бою! У нас гости...",
	SvazIcon   = "Пламенная свзь {rt%d} установлена на %s",
	KaraTarget = "смотрит на |3%-3%([%w\128-\255]+%).",
	Karat      = "Каратресс",
	Volni      = "Волниис",
	Shark      = "Шарккис",
	Karib      = "Карибдис",
}

L = DBM:GetModLocalization("Vashj")

L:SetGeneralLocalization {
	name = "Леди Вайш"
}

L:SetTimerLocalization {
	Strider          = "Странник",
	TaintedElemental = "Нечистый элементаль",
	Naga             = "Гвардеец"
}

L:SetWarningLocalization {
	WarnCore                = "%s получил порченую магму",
	WarnPhase               = "Фаза %d",
	WarnElemental           = "Нечистый элементаль на подходе",
	SpecWarnStaticAngerNear = "Статический заряд рядом - отойдите."
}

L:SetOptionLocalization {
	WarnCore                = "Объявить наличие порченой магмы",
	WarnPhase               = "Обьявлять о смене фазы",
	Strider                 = "Отсчет времени до следующего Странника",
	TaintedElemental        = "Отсчет времени до следующего Нечистого элементаля",
	Naga                    = "Отсчет времени до следующего Гвардейца",
	WarnElemental           = "Объявлять о прибытии Нечистый элементаль",
	Elem                    = "Показывать стрелку на Нечистого элементаля",
	AnnounceStatic          = "Объявлятьв игроков, на кого установлено $spell:310636, в рейд чат ",
	SpecWarnStaticAngerNear = "Спец-предупреждение, когда $spell:310636 около вас"
}

L:SetMiscLocalization {
	YellPhase2       = "Время пришло! Не щадите никого!",
	YellPhase3       = "Вам не пора прятаться?",
	TaintedElemental = "Нечистый элементаль",
	StaticIcon       = "Статический заряд {rt%d} установлен на %s"
}

L = DBM:GetModLocalization("Gorelac")

L:SetGeneralLocalization {
	name = "Горе'лац"
}

L = DBM:GetModLocalization("TrashMobs")

L:SetGeneralLocalization {
	name = "Трэш мобы"
}
end
loadModule(pack.modId, pack.private)
end

-- Hydross.lua
do
local function loadModule(...)
local addon = ...
local mod      = DBM:NewMod("Hydross", addon)
local L        = mod:GetLocalizedStrings()
local tonumber = tonumber
mod:SetRevision("20261220000000")

mod:SetCreatureID(21216)
mod:RegisterCombat("combat")
mod:RegisterCombat("yell", L.YellPull)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 38215 38216 38217 38218 38231 40584 38219 38220 38221 38222 38230 40583 38235 38246 309055",
	"SPELL_AURA_APPLIED 309046 309065 309068 309051",
	"SPELL_AURA_APPLIED_DOSE 309046 309065 309068 309051",
	"SPELL_AURA_REMOVED 309046 309065",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 309052 309069 309072"

)

local warnMarkOfHydross     = mod:NewAnnounce("WarnMarkOfHydross", 3, 38215)
local warnMarkOfCorruption  = mod:NewAnnounce("WarnMarkOfCorruption", 3, 38219)
local warnWaterTomb         = mod:NewTargetAnnounce(38235, 3)
local warnVileSludge        = mod:NewTargetAnnounce(38246, 3)

local specWarnThreatReset   = mod:NewSpecialWarning("SpecWarnThreatReset", "-Tank|-Healer")

local timerMarkOfHydross    = mod:NewTimer(15, "TimerMarkOfHydross", 38215, nil, nil, 7)
local timerMarkOfCorruption = mod:NewTimer(15, "TimerMarkOfCorruption", 38219, nil, nil, 7)

local berserkTimer          = mod:NewBerserkTimer(600)

local warnSklep             = mod:NewTargetAnnounce(309046, 4)
local warnKor               = mod:NewTargetAnnounce(309065, 4)

local specWarnArrow         = mod:NewSpecialWarningMove(309052, 2)
local specWarnAya           = mod:NewSpecialWarningMove(309069, 2)
local specWarnYad           = mod:NewSpecialWarning("Yad", 309072, nil, nil, 1, 6)
local specWarnChis          = mod:NewSpecialWarning("Chis", 309055, nil, nil, 1, 6)

local specWarnSklep         = mod:NewSpecialWarningRun(309046, nil, nil, nil, 1, 4)
local specWarnKor           = mod:NewSpecialWarningRun(309065, nil, nil, nil, 1, 4)
local yellSklep             = mod:NewYell(309046)
local yellSklepFades        = mod:NewShortFadesYell(309046)
local yellKor               = mod:NewYell(309065)

local timerSklepCD          = mod:NewCDTimer(32, 309046, nil, nil, nil, 3)
local timerKorCD            = mod:NewCDTimer(32, 309065, nil, nil, nil, 3)
local timerArrowCD          = mod:NewCDTimer(25, 309052, nil, nil, nil, 3)
local timerAyaCD            = mod:NewCDTimer(25, 309069, nil, nil, nil, 3)
local timerArrowCast        = mod:NewCastTimer(1.5, 309052, nil, nil, nil, 3)
local timerAyaCast          = mod:NewCastTimer(1.5, 309069, nil, nil, nil, 3)
local timerYadCast          = mod:NewCastTimer(25, 309072, nil, nil, nil, 6)
local timerChisCast         = mod:NewCastTimer(20, 309055, nil, nil, nil, 6)
local timerStaktimer        = mod:NewTargetTimer(30, 309068, nil, "Healer|Tank", nil, 1)
local timerStak1timer       = mod:NewTargetTimer(30, 309051, nil, "Healer|Tank", nil, 1)

mod:AddSetIconOption("SetIconOnSklepTargets", 309046, true, true, { 6, 7, 8 })
mod:AddSetIconOption("SetIconOnKorTargets", 309065, true, true, { 6, 7, 8 })
mod:AddBoolOption("AnnounceSklep", false)
mod:AddBoolOption("AnnounceKor", false)
mod:AddNamePlateOption("Nameplate1", 309046, true)
mod:AddNamePlateOption("Nameplate2", 309065, true)
mod.vb.phase = 0
local SklepTargets = {}
local KorTargets = {}
mod.vb.SklepIcon = 8
mod.vb.KorlIcon = 8

do

	function mod:SetSklepIcons()
		table.sort(SklepTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		for _, v in ipairs(SklepTargets) do
			if mod.Options.AnnounceSklep then
				if DBM:GetRaidRank() > 0 then
					SendChatMessage(L.SklepIcon:format(self.vb.SklepIcons, UnitName(v)), "RAID_WARNING")
				else
					SendChatMessage(L.SklepIcon:format(self.vb.SklepIcons, UnitName(v)), "RAID")
				end
			end
			if self.Options.SetIconOnSklepTargets then
				self:SetIcon(UnitName(v), self.vb.SklepIcons, 10)
			end
			self.vb.SklepIcons = self.vb.SklepIcons - 1
		end
		if #SklepTargets >= 3 then
			warnSklep:Show(table.concat(SklepTargets, "<, >"))
			table.wipe(SklepTargets)
			self.vb.SklepIcons = 8
		end
	end

	function mod:SetKorIcons()
		table.sort(KorTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		for _, v in ipairs(KorTargets) do
			if mod.Options.AnnounceKor then
				if DBM:GetRaidRank() > 0 then
					SendChatMessage(L.KorIcon:format(self.vb.KorIcon, UnitName(v)), "RAID_WARNING")
				else
					SendChatMessage(L.KorIcon:format(self.vb.KorIcon, UnitName(v)), "RAID")
				end
			end
			if self.Options.SetIconOnKorTargets then
				self:SetIcon(UnitName(v), self.vb.KorIcon)
			end
			self.vb.KorIcon = self.vb.KorIcon - 1
		end
		if #KorTargets >= 3 then
			warnKor:Show(table.concat(KorTargets, "<, >"))
			table.wipe(KorTargets)
			self.vb.KorIcon = 8
		end
	end
end

function mod:OnCombatStart()
	berserkTimer:Start()
	self:SetStage(1)
	self.vb.SklepIcons = 8
	self.vb.KorIcon = 8
	if mod:IsDifficulty("heroic25") then
		timerArrowCD:Start()
		timerSklepCD:Start()
	else
		timerMarkOfHydross:Start("10")
		DBM:FireCustomEvent("DBM_EncounterStart", 21216, "Hydross the Unstable")
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 21216, "Hydross the Unstable", wipe)
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 309052 then
		timerArrowCD:Start()
		timerArrowCast:Start()
		specWarnArrow:Show()
	elseif spellId == 309069 then
		timerAyaCD:Start()
		timerAyaCast:Start()
		specWarnAya:Show()
	elseif spellId == 309072 then
		timerYadCast:Start(25)
		timerKorCD:Start(52)
		timerAyaCD:Start()
		specWarnYad:Show()
		timerArrowCD:Cancel()
		timerSklepCD:Cancel()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 309046 then
		SklepTargets[#SklepTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnSklep:Show()
			yellSklep:Yell()
			yellSklepFades:Countdown(spellId)
		end
		self:ScheduleMethod(0.1, "SetSklepIcons")
		timerSklepCD:Start()
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 309046)
		end
	elseif spellId == 309065 then
		KorTargets[#KorTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnKor:Show()
			yellKor:Yell()
		end
		self:ScheduleMethod(0.1, "SetKorIcons")
		timerKorCD:Start()
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 309065)
		end
	elseif spellId == 309068 then
		timerStaktimer:Start(nil, args.destName)
	elseif spellId == 309051 then
		timerStak1timer:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 309046 then
		if self.Options.SetIconOnSklepTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 309046)
		end

	elseif spellId == 309065 then
		if self.Options.SetIconOnKorTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 309065)
		end
	end
end

local SidToTimeH = {
	[38215] = { 10, 25 },
	[38216] = { 25, 50 },
	[38217] = { 50, 100 },
	[38218] = { 100, 250 },
	[38231] = { 250, 500 },
	[40584] = { 500, 500 },
}
local SidToTimeC = {
	[38219] = { 10, 25 },
	[38220] = { 25, 50 },
	[38221] = { 50, 100 },
	[38222] = { 100, 250 },
	[38230] = { 250, 500 },
	[40583] = { 500, 500 },
}

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = tonumber(args.spellId)
	if SidToTimeH[spellId] then
		warnMarkOfHydross:Show(SidToTimeH[spellId][1])
		timerMarkOfHydross:Start(nil, SidToTimeH[spellId][2])

	elseif SidToTimeC[spellId] then
		warnMarkOfCorruption:Show(SidToTimeC[spellId][1])
		timerMarkOfCorruption:Start(nil, SidToTimeC[spellId][2])

	elseif spellId == 38235 then
		warnWaterTomb:Show(args.destName)
	elseif spellId == 38246 then
		warnVileSludge:Show(args.destName)

	elseif spellId == 309055 then
		specWarnChis:Show()
		timerChisCast:Start()
		timerKorCD:Cancel()
		timerAyaCD:Cancel()
		timerArrowCD:Start()
		timerSklepCD:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if mod:IsDifficulty("heroic25") then
	else
		if msg == L.YellPoison then
			timerMarkOfHydross:Cancel()
			timerMarkOfCorruption:Start("10")
			specWarnThreatReset:Show()
		elseif msg == L.YellWater then
			timerMarkOfCorruption:Cancel()
			timerMarkOfHydross:Start("10")
			specWarnThreatReset:Show()
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- TheLurkerBelow.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("LurkerBelow", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")

mod:SetCreatureID(21217)
mod:RegisterCombat("combat", 21217)

mod:RegisterEvents(
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnSubmerge = mod:NewAnnounce("WarnSubmerge", 3)
local warnEmerge   = mod:NewAnnounce("WarnEmerge", 3)

local specWarnSpout = mod:NewSpecialWarningRun(37433)

local timerSubmerge = mod:NewTimer(60, "Submerge", "Interface\\AddOns\\DBM-Core\\Textures\\CryptFiendBurrow.blp")
local timerEmerge   = mod:NewTimer(64, "Emerge", "Interface\\AddOns\\DBM-Core\\Textures\\CryptFiendUnBurrow.blp")
local timerSpout    = mod:NewCastTimer(14, 37433)
local timerSpoutCD  = mod:NewCDTimer(36, 37433)

function mod:Submerge()
	warnSubmerge:Show()
	timerEmerge:Start()
	timerSpoutCD:Cancel()
	self:UnscheduleMethod("Emerge")
	self:ScheduleMethod(64, "Emerge")
end

function mod:Emerge()
	warnEmerge:Show()
	timerSubmerge:Start()
	timerSpoutCD:Start(45)
	self:UnscheduleMethod("Submerge")
	self:ScheduleMethod(115, "Submerge")
end

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 21217, "The Lurker Below")
	timerSubmerge:Start(60)
	self:ScheduleMethod(60, "Submerge")
	timerSpoutCD:Start(47)
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.EmoteSpout then
		specWarnSpout:Show()
		timerSpout:Start()
		timerSpoutCD:Schedule(14)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 21217, "The Lurker Below", wipe)
	self:UnscheduleMethod("Emerge")
	self:UnscheduleMethod("Submerge")
end
end
loadModule(pack.modId, pack.private)
end

-- Leotheras.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Leotheras", addon)
local L   = mod:GetLocalizedStrings()
local CL  = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(21215)
mod:RegisterCombat("combat", 21215)
mod:SetUsedIcons(4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 310481 310484 310478 310516",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 37676 310510 310508 310503 310487 310521 310514",
	"UNIT_HEALTH",
	"SPELL_AURA_APPLIED 37640 37676 310480 310502 310521 310496 310497 310514",
	"SPELL_AURA_APPLIED_DOSE 37640 37676 310480 310502 310521 310496 310497",
	"SPELL_AURA_REMOVED 37676 310514",
	"SPELL_HEAL",
	"SPELL_PERIODIC_HEAL"
)

local warnDemons       = mod:NewTargetAnnounce(37676, 4)

local specWarnDemon    = mod:NewSpecialWarningYou(37676)

local timerDemon       = mod:NewTimer(45, "TimerDemon", "Interface\\Icons\\Spell_Shadow_Metamorphosis")
local timerNormal      = mod:NewTimer(60, "TimerNormal", "Interface\\Icons\\INV_Weapon_ShortBlade_07")
local timerInnerDemons = mod:NewTimer(32.5, "TimerInnerDemons", 11446)
local timerWhirlwind   = mod:NewCastTimer(12, 37640)
local timerWhirlwindCD = mod:NewCDTimer(19, 37640)

local berserkTimer     = mod:NewBerserkTimer(360)

local warnRass       = mod:NewStackAnnounce(310480, 5, nil, "Tank")
local warnKogti      = mod:NewStackAnnounce(310502, 5, nil, "Tank")
local warnNat        = mod:NewTargetAnnounce(310478, 3)
local warnChardg     = mod:NewTargetAnnounce(310481, 3)
local warnPepels     = mod:NewTargetAnnounce(310514, 3)
local warnKlei       = mod:NewTargetAnnounce(310496, 4)
local warnMeta       = mod:NewSpellAnnounce(310484, 3)
local warnPepel      = mod:NewSpellAnnounce(310514, 3)
local warnVsp        = mod:NewStackAnnounce(310521, 5)
local warnPhase2Soon = mod:NewPrePhaseAnnounce(2)
local warnPhase2     = mod:NewPhaseAnnounce(2)
local yellKlei       = mod:NewYell(310496)
local yellKleiFade   = mod:NewShortFadesYell(310496)

local specWarnChardg  = mod:NewSpecialWarningYou(310481, nil, nil, nil, 1, 2)
local specWarnKlei    = mod:NewSpecialWarningYou(310496, nil, nil, nil, 1, 2)
local specWarnObstrel = mod:NewSpecialWarningRun(310510, nil, nil, nil, 2, 2)
local specWarnAnig    = mod:NewSpecialWarningDodge(310508, nil, nil, nil, 3, 2)
local specWarnVzg     = mod:NewSpecialWarningDodge(310516, nil, nil, nil, 3, 2)
local specWarnVost    = mod:NewSpecialWarningSoak(310503, nil, nil, nil, 1, 2)
local specWarnPechat  = mod:NewSpecialWarningSoak(310487, nil, nil, nil, 1, 2)
local specWarnPepel   = mod:NewSpecialWarningSwitch(310514, "Healer", nil, nil, 1, 4)
local specWarnPepely  = mod:NewSpecialWarningYou(310514, nil, nil, nil, 1, 4)

local timerRass       = mod:NewTargetTimer(40, 310480, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerKogti      = mod:NewTargetTimer(40, 310502, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerVsp        = mod:NewTargetTimer(60, 310521, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerKlei       = mod:NewTargetTimer(30, 310497, nil, nil, nil, 3)
local timerAnigCast   = mod:NewCastTimer(10, 310508, nil, nil, nil, 2)
local timerVzgCast    = mod:NewCastTimer(5, 310516, nil, nil, nil, 2)
local timerChardgCast = mod:NewCastTimer(3, 310481, nil, nil, nil, 3)
local timerMetaCast   = mod:NewCastTimer(3, 310484, nil, nil, nil, 3)
local timerNatCast    = mod:NewCastTimer(3, 310478, nil, nil, nil, 3)
local timerPepelCast  = mod:NewCastTimer(3, 310514, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnDemonTargets", 37676, true, true, { 5, 6, 7, 8 })
mod:AddSetIconOption("SetIconOnPepelTargets", 310514, true, true, { 4, 5, 6, 7 })
mod:AddSetIconOption("KleiIcon", 310496, true, true, { 8 })
mod:AddBoolOption("PepelShieldFrame", true, "misc")
mod:AddBoolOption("AnnounceKlei", false)
mod:AddBoolOption("AnnouncePepel", false)

mod.vb.phase = 0
mod.vb.PepelCount = 0
local demonTargets = {}
local warnedPhase2Soon = false
local PepelTargets = {}
local KleiIcons = 8
local PowerTr = false

do

	function mod:SetPepelIcons()
		if DBM:GetRaidRank() >= 0 then
			table.sort(PepelTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
			local PepelIcons = 7
			for _, v in ipairs(PepelTargets) do
				if mod.Options.IncinerateShieldFrame then
					if DBM:GetRaidRank() > 0 then
						SendChatMessage(L.PepelIcon:format(PepelIcons, UnitName(v)), "RAID_WARNING")
					else
						SendChatMessage(L.PepelIcon:format(PepelIcons, UnitName(v)), "RAID")
					end
				end
				if self.Options.SetIconOnPepelTargets then
					self:SetIcon(UnitName(v), PepelIcons)
				end
				PepelIcons = PepelIcons - 1
			end
			if #PepelTargets >= 4 then
				warnPepels:Show(table.concat(PepelTargets, "<, >"))
				table.wipe(PepelTargets)
			end
		end
	end
end

local setPepelTarget, clearPepelTarget, clearPepelVariables
do
	local incinerateTarget = {}
	local healed = {}

	function mod:SPELL_HEAL(_, _, _, destGUID, _, _, _, _, _, _, _, absorbed)
		if incinerateTarget[destGUID] then
			healed[destGUID] = healed[destGUID] + (absorbed or 0)
			DBM.BossHealth:Update()

		end
	end

	mod.SPELL_PERIODIC_HEAL = mod.SPELL_HEAL

	local function updatePepelTargets()
		local maxAbsorb = 150000
		DBM.BossHealth:Clear()
		for i, v in pairs(incinerateTarget) do
			DBM.BossHealth:AddBoss(function() return math.max(1, math.floor((healed[i] or 0) / maxAbsorb * 100)) end,
				L.IncinerateTarget:format(v))
		end
	end

	function setPepelTarget(guid, name)
		incinerateTarget[guid] = name
		healed[guid] = 0
		updatePepelTargets()
	end

	function clearPepelTarget(guid)
		if not incinerateTarget[guid] then return end
		incinerateTarget[guid] = nil
		healed[guid] = nil
		PowerTr = true
		updatePepelTargets()
	end

	function clearPepelVariables()
		table.wipe(incinerateTarget)
		table.wipe(healed)
		updatePepelTargets()
	end
end

do
	local last = 0
	local function getPowerPercent()
		local guid = UnitGUID("focus")
		if mod:GetCIDFromGUID(guid) == 21215 then
			last = math.floor(UnitPower("focus") / UnitPowerMax("focus") * 100)
			return last
		end
		for i = 0, GetNumRaidMembers(), 1 do
			local unitId = ((i == 0) and "target") or ("raid" .. i .. "target")
			guid = UnitGUID(unitId)
			if mod:GetCIDFromGUID(guid) == 21215 then
				last = math.floor(UnitPower(unitId) / UnitPowerMax(unitId) * 100)
				return last
			end
		end
		return last
	end
	function mod:CreateBossRPFrame()
		DBM.BossHealth:AddBoss(getPowerPercent, L.Power)
	end
end

function mod:WarnDemons()
	warnDemons:Show(table.concat(demonTargets, "<, >"))
	if self.Options.SetIconOnDemonTargets then
		table.sort(demonTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		local k = 8
		for _, v in ipairs(demonTargets) do
			self:SetIcon(v, k)
			k = k - 1
		end
	end
	table.wipe(demonTargets)
end

function mod:FlashFunc(args)
	local targetname = self:GetBossTarget(21215)
	if not targetname then return end
	if self.Options.SetIconOnStrela then
		self:SetIcon(targetname, 8, 6)
	end
	warnVsp:Show(args.destName, args.amount or 1)
end

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 21215, "Leotheras the Blind")
	table.wipe(demonTargets)
	table.wipe(PepelTargets)
	warnedPhase2Soon = false
	PowerTr = false
	self:SetStage(1)
	if mod:IsDifficulty("heroic25") then
		self.vb.PepelCount = 0
		self:ScheduleMethod(0.5, "CreateBossRPFrame")
		if self.Options.PepelShieldFrame then
			DBM.BossHealth:Show(L.name)
			DBM.BossHealth:AddBoss(21215, L.name)
			clearPepelVariables()
		end
	else
		berserkTimer:Start()
		timerDemon:Start(60)
		timerWhirlwindCD:Start(18)
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 21215, "Leotheras the Blind", wipe)
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 310481 then
		timerChardgCast:Start()
		warnChardg:Show(args.destName)
		if args:IsPlayer() then
			specWarnChardg:Show()
		end
	elseif spellId == 310484 then
		warnMeta:Show()
		timerMetaCast:Start()
	elseif spellId == 310478 then
		warnNat:Show(args.destName)
		timerNatCast:Start()
	elseif spellId == 310516 then
		specWarnVzg:Show()
		timerVzgCast:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 37640 then
		timerWhirlwind:Start()
		timerWhirlwindCD:Schedule(12)
	elseif spellId == 37676 then
		demonTargets[#demonTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnDemon:Show()
		end
		self:UnscheduleMethod("WarnDemons")
		self:ScheduleMethod(0.1, "WarnDemons")
	elseif spellId == 310480 then
		warnRass:Show(args.destName, args.amount or 1)
		timerRass:Start(args.destName)
	elseif spellId == 310502 then
		warnKogti:Show(args.destName, args.amount or 1)
		timerKogti:Start(args.destName)
	elseif spellId == 310521 then
		if (args.amount or 1) > 3 then
			warnVsp:Show(args.destName, args.amount or 1)
			timerVsp:Start(args.destName)
		end
	elseif spellId == 310496 or spellId == 310497 then
		warnKlei:Show(args.destName)
		timerKlei:Start(args.destName)
		if self.Options.KleiIcon then
			self:SetIcon(args.destName, 8, 30)
		end
		if args:IsPlayer() then
			specWarnKlei:Show()
			yellKlei:Yell()
			yellKleiFade:Countdown(spellId)
		end
		if mod.Options.AnnounceKlei then
			if DBM:GetRaidRank() > 0 then
				SendChatMessage(L.Klei:format(KleiIcons, args.destName), "RAID_WARNING")
			else
				SendChatMessage(L.Klei:format(KleiIcons, args.destName), "RAID")
			end
		end
	elseif spellId == 310514 then
		PepelTargets[#PepelTargets + 1] = args.destName
		self.vb.PepelCount = self.vb.PepelCount + 1
		if args:IsPlayer() then
			specWarnPepely:Show(args.destName)
		end
		self:ScheduleMethod(0.1, "SetPepelIcons")
		if self.Options.PepelShieldFrame then
			setPepelTarget(args.destGUID, args.destName)
			self:Schedule(12, clearPepelTarget, args.destGUID)
		end
		if PowerTr then
			PowerTr = false
			self:ScheduleMethod(0.5, "CreateBossRPFrame")
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 37676 then
		self:RemoveIcon(args.destName)
	elseif spellId == 310514 then
		self.vb.PepelCount = math.max(0, self.vb.PepelCount - 1)
		if self.Options.PepelShieldFrame then
			self:Unschedule(clearPepelTarget, args.destGUID)
			clearPepelTarget(args.destGUID)
		end
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 37676 then
		timerInnerDemons:Start()
	elseif spellId == 310510 then
		specWarnObstrel:Show()
	elseif spellId == 310508 then
		specWarnAnig:Show()
		timerAnigCast:Start()
	elseif spellId == 310503 then
		specWarnVost:Show()
	elseif spellId == 310487 then
		specWarnPechat:Show()
	elseif spellId == 310521 then

		warnVsp:Show(args.destName)
	elseif spellId == 310514 then
		specWarnPepel:Show()
		timerPepelCast:Start(2)
		warnPepel:Show()
	end
end

function mod:UNIT_HEALTH(uId)
	if self:GetStage() ~= 1 or self:GetUnitCreatureId(uId) ~= 21215 then return end
	local hp = DBM:GetBossHPByUnitID(uId)
	if not hp then return end
	local threshold = self:IsDifficulty("heroic25") and 35 or 25
	if hp <= threshold then
		self:SetStage(2)
		warnPhase2:Show()
	elseif hp <= threshold + 2 and not warnedPhase2Soon then
		warnedPhase2Soon = true
		warnPhase2Soon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellDemon then
		timerDemon:Cancel()
		timerWhirlwindCD:Cancel()
		timerDemon:Schedule(60)
		timerWhirlwindCD:Schedule(60)
		timerNormal:Start()
	elseif msg == L.YellShadow then
		timerDemon:Cancel()
		timerNormal:Cancel()
		timerWhirlwindCD:Start(22.5)
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Fathomlord.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Fathomlord", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")

mod:SetCreatureID(21214)
mod:RegisterCombat("combat", L.YellPull)
mod:SetUsedIcons(4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 38445 38330 29436 309253 309289 309256",
	"SPELL_CAST_SUCCESS 38236 38373 38306 38304 38358 38441 309262 309258",
	"SPELL_AURA_APPLIED 38373 309292 309262",
	"SPELL_AURA_REMOVED 309252 309292 309262",
	"SPELL_DAMAGE 38358",
	"UNIT_DIED"
)

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE25)
local warnNovaSoon       	= mod:NewSoonAnnounce(38445, 3)
local warnBeastInside		= mod:NewCastAnnounce(38373, 3)
local warnHealf				= mod:NewCastAnnounce(38330, 4)
local warnLeech				= mod:NewCastAnnounce(29436, 4)
local warnTide				= mod:NewCastAnnounce(38358, 4)
local warnLightning			= mod:NewCastAnnounce(38441, 4)

local specWarnNova       	= mod:NewSpecialWarningSpell(38445)
local specWarnFire      	= mod:NewSpecialWarningSpell(38236)
local specWarnKick			= mod:NewSpecialWarningInterrupt(38330, "HasInterrupt", nil, nil, 1, 2)

local timerHealCD 			= mod:NewCDTimer(16, 38330, nil, nil, nil, 4)
local timerNovaCD        	= mod:NewCDTimer(26, 38445, nil, nil, nil, 2)
local timerSpitfireCD   	= mod:NewCDTimer(30, 38236, nil, nil, nil, 2)
local timerTideCD   		= mod:NewCDTimer(15, 38358, nil, nil, nil, 2)
local timerLeechCD   		= mod:NewCDTimer(15, 29436, nil, nil, nil, 2)
local timerDispelCD    		= mod:NewCDTimer(15, 38306, nil, nil, nil, 2)
local timerBeastinsideCD    = mod:NewCDTimer(30, 38373, nil, nil, nil, 3)
local timerLightning    	= mod:NewCDTimer(10, 38441, nil, nil, nil, 3)

local berserkTimer          = mod:NewBerserkTimer(600)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE25)

local warnPhase2    		= mod:NewPhaseAnnounce(2)
local warnZeml          	= mod:NewSpellAnnounce(309289, 4)

local warnOko	            = mod:NewSpellAnnounce(309258, 2, nil, "Melee")
local warnStrela            = mod:NewTargetAnnounce(309253, 3)
local specWarnStrela	    = mod:NewSpecialWarningYou(309253, nil, nil, nil, 3, 2)
local specWarnHeal			= mod:NewSpecialWarningInterrupt(309256, "HasInterrupt", nil, 2, 1, 2)
local specWarnZeml			= mod:NewSpecialWarningMoveAway(309289, nil, nil, nil, 3, 5)

local timerPhaseCast        = mod:NewCastTimer(60, 309292, nil, nil, nil, 6)
local timerStrelaCast		= mod:NewCastTimer(6, 309253, nil, nil, nil, 3)
local timerStrelaCD			= mod:NewCDTimer(43, 309253, nil, nil, nil, 3)
local timerSvazCd			= mod:NewCDTimer(25, 309262, nil, nil, nil, 3)
local timerOkoCD	        = mod:NewCDTimer(16, 309258, nil, "Melee", nil, 2, nil, DBM_COMMON_L.DEADLY_ICON)
local timerPhaseCastCD	    = mod:NewCDTimer(90, 309289, nil, nil, nil, 6)
local timerZemlyaCast		= mod:NewCastTimer(5, 309289, nil, nil, nil, 2)
local timerCastHeal	    	= mod:NewCDTimer(29, 309256, nil, "HasInterrupt", nil, 4)
local yellStrela			= mod:NewYell(309253)

local warnSvaz              = mod:NewTargetAnnounce(309262, 3)

local specWarnSvaz          = mod:NewSpecialWarningMoveAway(309262, nil, nil, nil, 1, 3)

mod:AddBoolOption("HealthFrameBoss", true)
mod:AddSetIconOption("SetIconOnSvazTargets", 309261, true, true, {5, 6, 7})
mod:AddSetIconOption("SetIconOnStrela", 309253, true, false, {8})
mod:AddBoolOption("AnnounceSvaz", false)

local SvazTargets = {}
local SvazIcons = 7
local Sumkill = 0

do

	function mod:SetSvazIcons()
		table.sort(SvazTargets, function(v1,v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		for _, v in ipairs(SvazTargets) do
			if mod.Options.AnnounceSvaz then
				if DBM:GetRaidRank() > 0 then
					SendChatMessage(L.SvazIcon:format(SvazIcons, UnitName(v)), "RAID_WARNING")
				else
					SendChatMessage(L.SvazIcon:format(SvazIcons, UnitName(v)), "RAID")
				end
			end
			if self.Options.SetIconOnSvazTargets then
				self:SetIcon(UnitName(v), SvazIcons, 10)
			end
			SvazIcons = SvazIcons - 1
		end
		if #SvazTargets >= 3 then
			warnSvaz:Show(table.concat(SvazTargets, "<, >"))
			table.wipe(SvazTargets)
			SvazIcons = 7
		end
	end
end

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 21214, "Fathom-Lord Karathress")
	mod:SetStage(1)
	if self.Options.HealthFrameBoss and not self.Options.HealthFrame then
		DBM.BossHealth:Show(L.name)
	end
	if self.Options.HealthFrameBoss then
		DBM.BossHealth:AddBoss(21966, L.Shark)
		DBM.BossHealth:AddBoss(21965, L.Volni)
		DBM.BossHealth:AddBoss(21964, L.Karib)
		DBM.BossHealth:AddBoss(21214, L.Karat)
	end
	if mod:IsDifficulty("heroic25") then
		berserkTimer:Start()
		timerOkoCD:Start()
		timerSvazCd:Start()
		timerCastHeal:Start()
		timerStrelaCD:Start()
	else
		timerBeastinsideCD:Start(6.6)
		berserkTimer:Start()
		timerNovaCD:Start()
		timerSpitfireCD:Start(21.8)
		timerDispelCD:Start(6.7)
		warnNovaSoon:Show(23)
		Sumkill = 0
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 21214, "Fathom-Lord Karathress", wipe)
	DBM.BossHealth:Clear()
	DBM.RangeCheck:Hide()
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 38445 then
		warnNovaSoon:Show(23)
		specWarnNova:Show()
		timerNovaCD:Start()
	elseif spellId == 309253 then
		self:ScheduleMethod(1.5, "strelafunc")
		timerStrelaCD:Start()
		timerStrelaCast:Start()
	elseif spellId == 309256 then
		specWarnHeal:Show()

		timerCastHeal:Start()
	elseif spellId == 309289 then
		warnZeml:Show()
		timerZemlyaCast:Start()
		specWarnZeml:Show()
	elseif spellId == 38330 then
		warnHealf:Show()
		timerHealCD:Start()
		specWarnKick:Show(args.sourceName)
	elseif spellId == 29436 then
		warnLeech:Show()
		timerLeechCD:Start()
	end
end

function mod:strelafunc()
	local targetname = self:GetBossTarget(21214)
		if not targetname then return end
		if self.Options.SetIconOnStrela then
			self:SetIcon(targetname, 8, 6)
		end
		warnStrela:Show(targetname)
		if targetname == UnitName("player") then
			specWarnStrela:Show()
			yellStrela:Yell()
		end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 38236 then
		specWarnFire:Show()
		timerSpitfireCD:Start()
	elseif spellId == timerDispelCD.spellId then
		timerDispelCD:Start()
	elseif spellId == 309258 then
		warnOko:Show()
		timerOkoCD:Start()
	elseif spellId == 309262 then
		timerSvazCd:Start()
	elseif spellId == 38373 then
		warnBeastInside:Show(args.destName)
		timerBeastinsideCD:Start()
	elseif spellId == 38358 then
		warnTide:Show()
		timerTideCD:Start()
	elseif spellId == 38441 and self:GetStage() == 2 then
		warnLightning:Show()
		timerLightning:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 309292 then
	timerPhaseCast:Start()
	elseif spellId == 309262 then
		SvazTargets[#SvazTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnSvaz:Show()
		end
		self:ScheduleMethod(0.1, "SetSvazIcons")
	elseif spellId == 38373 and args:GetDestCreatureID() == 21214 then
		warnBeastInside:Show(args.destName)
		timerBeastinsideCD:Start(48)
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if spellId == 38358 and Sumkill == 3 and self:AntiSpam(4, 5) then
		warnTide:Show()
		timerTideCD:Start(22)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 309252 then
	    self:SetStage(2)
	    warnPhase2:Show()
		timerPhaseCastCD:Start(95)
		timerCastHeal:Cancel()
		timerOkoCD:Cancel()
		berserkTimer:Cancel()
		berserkTimer:Start(360)
	elseif spellId == 309292 then
		timerPhaseCastCD:Start()
	elseif spellId == 309262 and args:IsPlayer() then
		if self.Options.SetIconOnSvazTargets then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 21966 or cid == 21965 or cid == 21964 then
		if mod:IsDifficulty("normal25") then
			Sumkill = Sumkill+1
			if Sumkill == 3 then
				self:SetStage(2)
			end
		end
		if self.Options.HealthFrameBoss then
			DBM.BossHealth:RemoveBoss(cid)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Tidewalker.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Tidewalker", addon)
local L   = mod:GetLocalizedStrings()

local CL = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(21213)

mod:RegisterCombat("yell", L.YellPull)
mod:SetUsedIcons(4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 310152 310151",
	"SPELL_CAST_SUCCESS 310140",
	"SPELL_AURA_APPLIED 310136 310144 310155 310138 37850 38023 38024 38025 38049",
	"SPELL_AURA_APPLIED_DOSE 310136 310144 310155 310138 37850 38023 38024 38025 38049",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_HEALTH"
)

local warnMurlocksSoon = mod:NewAnnounce("WarnMurlocksSoon", 3, "Interface\\Icons\\INV_Misc_MonsterHead_02")
local warnGraves       = mod:NewTargetAnnounce(37850, 3)
local warnGlobes       = mod:NewAnnounce("WarnGlobes", 3)

local timerMurlocks = mod:NewTimer(50, "TimerMurlocks", "Interface\\Icons\\INV_Misc_MonsterHead_02")
local timerGravesCD = mod:NewCDTimer(30, 37850)

local berserkTimer = mod:NewBerserkTimer(480)

local warnVzglad     = mod:NewStackAnnounce(310136, 5, nil, "Tank")
local warnZemla      = mod:NewSoonAnnounce(310152, 2)
local warnHwat       = mod:NewTargetAnnounce(310144, 3)

local warnKrik       = mod:NewSpellAnnounce(310151, 2)
local warnTop        = mod:NewSpellAnnounce(310140, 2)
local warnMon        = mod:NewSpellAnnounce(310137, 4)
local warnPhase2Soon = mod:NewPrePhaseAnnounce(2)
local warnPhase2     = mod:NewPhaseAnnounce(2)

local specWarnZemla = mod:NewSpecialWarningMoveAway(310152, nil, nil, nil, 3, 5)
local specWarnKrik  = mod:NewSpecialWarningCast(310151, "SpellCaster", nil, nil, 1, 2)

local timerVzglad    = mod:NewTargetTimer(60, 310136, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerHwatCD    = mod:NewCDTimer(32, 310144, nil, nil, nil, 3)
local timerHwat      = mod:NewTargetTimer(3, 310144, nil, nil, nil, 3)
local timerZemlaCast = mod:NewCastTimer(8, 310152, nil, nil, nil, 1)
local timerZemlaCD   = mod:NewCDTimer(45, 310152, nil, nil, nil, 1)
local timerTopCast   = mod:NewCastTimer(3, 310140, nil, nil, nil, 2)
local timerTopCD     = mod:NewCDTimer(20, 310140, nil, nil, nil, 2)
local timerKrikCast  = mod:NewCastTimer(3, 310151, nil, nil, nil, 2)
local timerMonCD     = mod:NewCDTimer(12, 310137, nil, nil, nil, 4)
local timerKrikCD    = mod:NewCDTimer(28, 310151, nil, nil, nil, 2)
local timerSuhCD     = mod:NewCDTimer(20, 310155, nil, nil, nil, 1)

mod:AddSetIconOption("SetIconOnSuhTargets", 310155, true, true, { 4, 5, 6, 7, 8 })

mod.vb.phase = 0

local graveTargets = {}
local warned_preP1 = false
local warned_preP2 = false

function mod:AnnounceGraves()
	warnGraves:Show(table.concat(graveTargets, "<, >"))
	table.wipe(graveTargets)
end

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 21213, "Morogrim Tidewalker")
	if mod:IsDifficulty("heroic25") then
		berserkTimer:Start(360)
		self.vb.phase = 1
		warned_preP1 = false
		warned_preP2 = false
	else
		warnMurlocksSoon:Schedule(37)
		timerMurlocks:Start(42)
		timerGravesCD:Start()
		berserkTimer:Start()
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 21213, "Morogrim Tidewalker", wipe)
	DBM.RangeCheck:Hide()
end

function mod:UNIT_HEALTH(uId)
	if mod:IsDifficulty("heroic25") then
		if self.vb.phase == 1 and not warned_preP1 and self:GetUnitCreatureId(uId) == 21213 and
			UnitHealth(uId) / UnitHealthMax(uId) <= 0.52 then
			warned_preP1 = true
			warnPhase2Soon:Show()
		end
		if self.vb.phase == 1 and not warned_preP2 and self:GetUnitCreatureId(uId) == 21213 and
			UnitHealth(uId) / UnitHealthMax(uId) <= 0.50 then
			warned_preP2 = true
			self.vb.phase = 2
			warnPhase2:Show()
			berserkTimer:Cancel()
			berserkTimer:Start(360)
		end
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 310152 then
		warnZemla:Show(10)
		timerZemlaCast:Start()
		timerZemlaCD:Start()
		specWarnZemla:Show()
		DBM.RangeCheck:Show(8)
	elseif spellId == 310151 then
		specWarnKrik:Show()
		warnKrik:Show()
		timerKrikCD:Start()
		timerKrikCast:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 310140 then
		warnTop:Show()
		timerTopCast:Start()
		timerTopCD:Start()
	end
end

local spellIds = {
	["37850"] = true,
	["38023"] = true,
	["38024"] = true,
	["38025"] = true,
	["38049"] = true

}
function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 310136 then
		warnVzglad:Show(args.destName, args.amount or 1)
		timerVzglad:Start(args.destName)
	elseif spellId == 310144 then
		timerHwat:Start(args.destName)
		timerHwatCD:Start()
		warnHwat:Show(args.destName)
	elseif spellId == 310155 then
		timerSuhCD:Start()
	elseif spellId == 310138 then
		timerMonCD:Start()
		warnMon:Show()
	elseif spellIds[spellId] then
		graveTargets[#graveTargets + 1] = args.destName
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.EmoteMurlocs then
		warnMurlocksSoon:Cancel()
		warnMurlocksSoon:Schedule(45)
		timerMurlocks:Start(50)
	elseif msg == L.EmoteGraves then
		timerGravesCD:Start()
		self:ScheduleMethod(0.2, "AnnounceGraves")
	elseif msg == L.EmoteGlobes then
		warnGlobes:Show()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Vashj.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Vashj", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")

mod:SetCreatureID(21212)
mod:RegisterCombat("combat", 21212)
mod:SetUsedIcons(7, 8)

mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_AURA_APPLIED 310636 310659 38132 38281",
	"UNIT_DIED",
	"UNIT_TARGET",
	"UNIT_HEALTH",
	"SPELL_CAST_SUCCESS 38280 38509 38316",
	"SPELL_AURA_REMOVED 310636 310659 38281",
	"SWING_DAMAGE",
	"SPELL_SUMMON 310635 310657"
)

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local warnCore      = mod:NewAnnounce("WarnCore", 3, 38132)
local warnCharge    = mod:NewTargetAnnounce(38280, 4)
local warnShock	    = mod:NewTargetAnnounce(38509, 4)
local warnPhase     = mod:NewAnnounce("WarnPhase", 1)
local warnElemental = mod:NewAnnounce("WarnElemental", 4)

local specWarnCore   = mod:NewSpecialWarningYou(38132)
local specWarnCharge = mod:NewSpecialWarningRun(38280)

local timerShockNext = mod:NewNextTimer(10, 38509, nil, nil, nil, 5)
local timerTangling	 = mod:NewNextTimer(32, 38316, nil, nil, nil, 2)
local timerElemFade	 = mod:NewBuffFadesTimer(15, 24991)
local timerStrider   = mod:NewTimer(45, "Strider", "Interface\\Icons\\INV_Misc_Fish_13", nil, nil, 1)
local timerElemental = mod:NewTimer(45, "TaintedElemental", "Interface\\Icons\\Spell_Nature_ElementalShields", nil, nil, 1)
local timerNaga      = mod:NewTimer(30, "Naga", "Interface\\Icons\\INV_Misc_MonsterHead_02", nil, nil, 1)
local timerCharge    = mod:NewTargetTimer(20, 38280, nil, nil, nil, 4)

local berserkTimer   = mod:NewBerserkTimer(600)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local warnStaticAnger = mod:NewTargetAnnounce(310636, 3)
local warnElemAnonce  = mod:NewSoonAnnounce(310635, 1)
local warnStartElem   = mod:NewSpellAnnounce(310635, 1)
local warnScat        = mod:NewSpellAnnounce(310657, 1)
local warnPhase2Soon  = mod:NewPrePhaseAnnounce(2)
local warnPhase3Soon  = mod:NewPrePhaseAnnounce(3)
local warnPhase2      = mod:NewPhaseAnnounce(2)
local warnPhase3      = mod:NewPhaseAnnounce(3)

local specWarnStaticAnger       = mod:NewSpecialWarningMove(310636, nil, nil, nil, 4, 5)
local specWarnStaticAngerNear   = mod:NewSpecialWarning("SpecWarnStaticAngerNear", 310636, nil, nil, 1, 2)
local yellStaticAnger           = mod:NewYell(310636)
local yellStaticAngerFade       = mod:NewShortFadesYell(310636)
local yellStaticAngerPhase2     = mod:NewYell(310659)
local yellStaticAngerPhase2Fade = mod:NewShortFadesYell(310659)
local timerStaticAngerCD        = mod:NewCDTimer(15, 310636, nil, nil, nil, 3)
local timerStaticAnger          = mod:NewTargetTimer(8, 310636, nil, nil, nil, 3)
local timerElemCD               = mod:NewCDTimer(60, 310635, nil, nil, nil, 1)

mod:AddNamePlateOption("Nameplate1", 310636, true)
mod:AddNamePlateOption("Nameplate2", 310659, true)
mod:AddNamePlateOption("Nameplate3", 38281, true)

mod:AddBoolOption("Elem")
mod:AddSetIconOption("SetIconOnStaticTargets", 310636, true, true, { 7, 8 })
mod:AddBoolOption("AnnounceStatic", false)

local ti = true
local warned_elem = false
local warned_preP1 = false
local warned_preP2 = false
local warned_preP3 = false
local warned_preP4 = false
local StaticTargets = {}
local StaticIcons = 8

do
	function mod:StaticAngerIcons()
		if DBM:GetRaidRank() >= 0 then
			table.sort(StaticTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
			for _, v in ipairs(StaticTargets) do
				if mod.Options.AnnounceStatic then
					if DBM:GetRaidRank() > 0 then
						SendChatMessage(L.StaticIcon:format(StaticIcons, UnitName(v)), "RAID_WARNING")
					else
						SendChatMessage(L.StaticIcon:format(StaticIcons, UnitName(v)), "RAID")
					end
				end
				if self.Options.SetIconOnStaticTargets then
					self:SetIcon(UnitName(v), StaticIcons, 8)
				end
				StaticIcons = StaticIcons - 1
			end
			warnStaticAnger:Show(table.concat(StaticTargets, "<, >"))
			if self.vb.phase == 3 then
				timerStaticAngerCD:Start(30)
			else
				timerStaticAngerCD:Start()
			end
			table.wipe(StaticTargets)
			StaticIcons = 8
		end
	end
end

function mod:NextStrider()
	timerStrider:Start()
	self:UnscheduleMethod("NextStrider")
	self:ScheduleMethod(45, "NextStrider")
end

function mod:NextNaga()
	timerNaga:Start()
	self:UnscheduleMethod("NextNaga")
	self:ScheduleMethod(30, "NextNaga")
end

function mod:NextElem()
	timerElemCD:Start()
	self:ScheduleMethod(45, "NextElemAnonce")
end

function mod:NextElemental()
	timerElemental:Start()
	timerElemFade:Start()
	self:UnscheduleMethod("NextElemental")
	self:ScheduleMethod(45, "NextElemental")

end

function mod:NextElemAnonce()
	warnElemAnonce:Show()
	warned_elem = false
end

function mod:ElementalSoon()
	ti = true
	warnElemental:Show()
end

function mod:UNIT_TARGET()
	if ti then
		self:TaintedIcon()
	end
end

function mod:SWING_DAMAGE(_, sourceName, sourceFlags, destGUID)
	if not self.Options.Elem or not sourceName or sourceName == UnitName("player") then return end
	if self:GetCIDFromGUID(destGUID) == 36899 and bit.band(sourceFlags or 0, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 then
		DBM.Arrow:ShowRunTo(sourceName, 0, 0)
	end
end

function mod:TaintedIcon()
	if DBM:GetRaidRank() >= 1 then
		for i = 1, GetNumRaidMembers() do
			if UnitName("raid" .. i .. "target") == L.TaintedElemental then
				ti = false
				SetRaidTarget("raid" .. i .. "target", 8)
				break
			end
		end
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 21212, "Lady Vashj")
	ti = true
	self:SetStage(1)
	if mod:IsDifficulty("heroic25") then
		DBM.RangeCheck:Show(20)
		timerElemCD:Start(10)
		timerStaticAngerCD:Start(-delay)
	else
		berserkTimer:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 38132 then
		warnCore:Show(args.destName)
		if args:IsPlayer() then
			specWarnCore:Show()
		end
	elseif args:IsSpellID(38281) then
		if self.Options.Nameplate3 then
			DBM.Nameplate:Show(args.destGUID, 38281)
		end
	elseif spellId == 310636 then
		if args:IsPlayer() then
			specWarnStaticAnger:Show()
			yellStaticAnger:Yell()
			yellStaticAngerFade:Countdown(spellId)
		else
			local uId = DBM:GetRaidUnitId(args.destName)
			if uId and self.vb.phase == 1 then
				if CheckInteractDistance(uId, 3) then
					specWarnStaticAngerNear:Show()
				end
			end
		end
		timerStaticAnger:Start(args.destName)
		StaticTargets[#StaticTargets + 1] = args.destName
		self:UnscheduleMethod("StaticAngerIcons")
		self:ScheduleMethod(0.1, "StaticAngerIcons")
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 310636)
		end
	elseif spellId == 310659 then
		if args:IsPlayer() then
			specWarnStaticAnger:Show()
			yellStaticAngerPhase2:Yell()
			yellStaticAngerPhase2Fade:Countdown(spellId)
		else
			local uId = DBM:GetRaidUnitId(args.destName)
			if uId and self.vb.phase == 1 then
				if CheckInteractDistance(uId, 3) then
					specWarnStaticAngerNear:Show()
				end
			end
			if self.Options.Nameplate2 then
				DBM.Nameplate:Show(args.destGUID, 310659)
			end
		end
		timerStaticAnger:Start(args.destName)
		StaticTargets[#StaticTargets + 1] = args.destName

		if self.Options.SetIconOnStaticTargets then

			self:SetSortedIcon("roster", args.destName, 7, 8)
		end
	end
end

function mod:SPELL_SUMMON(args)
	local spellId = args.spellId
	if spellId == 310635 and warned_elem == false then
		warnStartElem:Show()
		self:ScheduleMethod(0, "NextElem")
		warned_elem = true
	elseif spellId == 310657 then
		warnScat:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)

	if args:IsSpellID(310659, 310636) then
		if self.Options.SetIconOnStaticTargets then
			self:RemoveIcon(args.destName)
		end
		if (self.Options.Nameplate1 or self.Options.Nameplate2) then
			DBM.Nameplate:Hide(args.destGUID, args.spellId)
		end
	elseif args:IsSpellID(38281) then
		if self.Options.Nameplate3 then
			DBM.Nameplate:Hide(args.destGUID, 38281)
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 38280 then
		warnCharge:Show(args.destName)
		timerCharge:Start(args.destName)
		if args:IsPlayer() then
			specWarnCharge:Show()
		end
	elseif spellId == 38509 then
		warnShock:Show(args.destName)
		timerShockNext:Start()
	elseif spellId == 38316 then
		timerTangling:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellPhase2 then
		warnPhase:Show(2)
		timerStrider:Start()
		timerElemental:Start()
		timerNaga:Start()
		self:ScheduleMethod(45, "NextElemental")
		self:ScheduleMethod(45, "NextStrider")
		self:ScheduleMethod(30, "NextNaga")
		self:ScheduleMethod(42, "ElementalSoon")
	elseif msg == L.YellPhase3 then
		warnPhase:Show(3)
		timerStrider:Cancel()
		timerElemental:Cancel()
		timerNaga:Cancel()
		self:UnscheduleMethod("NextElemental")
		self:UnscheduleMethod("NextStrider")
		self:UnscheduleMethod("NextNaga")
	end
end

function mod:UNIT_DIED(args)
if args.destName == L.TaintedElemental then
		timerElemFade:Cancel()

end
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) == 21212 then
		if not DBM:GetBossHPByUnitID(uId) then return end
		local stage = self:GetStage()
		if stage == 1 then
			if not warned_preP1 and DBM:GetBossHPByUnitID(uId) <= 72 then
				warned_preP1 = true
				warnPhase2Soon:Show()
			end
			if not warned_preP2 and DBM:GetBossHPByUnitID(uId) <= 70 then
				warned_preP2 = true
				self:SetStage(2)
				warnPhase2:Show()
			end
		end
		if mod:IsDifficulty("heroic25") then
			if stage == 2 and not warned_preP3 and DBM:GetBossHPByUnitID(uId) <= 42 then
				warned_preP3 = true
				warnPhase3Soon:Show()
			end
			if stage == 2 and not warned_preP4 and DBM:GetBossHPByUnitID(uId) <= 40 then
				warned_preP4 = true
				self:SetStage(3)
				warnPhase3:Show()
				timerElemCD:Cancel()
			end
		else
			if stage == 2 and not warned_preP4 and DBM:GetBossHPByUnitID(uId) <= 50 then
				warned_preP4 = true
				self:SetStage(3)
				warnPhase3:Show()
			end
		end
	end

end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 21212, "Lady Vashj", wipe)
	self:UnscheduleMethod("NextStrider")
	self:UnscheduleMethod("NextNaga")
	self:UnscheduleMethod("ElementalSoon")
	self:UnscheduleMethod("NextElemental")
	DBM.RangeCheck:Hide()
end
end
loadModule(pack.modId, pack.private)
end

-- Gorelac.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Gorelac", addon)

local CL = DBM_COMMON_L

mod:SetRevision("20261220000000")

mod:SetCreatureID(121217)
mod:RegisterCombat("combat", 121217)
mod:SetUsedIcons(7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 310566 310549 310564 310565 310557",
	"SPELL_CAST_SUCCESS 310548 310560 310561 310562 310563",
	"SPELL_AURA_APPLIED 310546 310547 310548 310549 310566",
	"SPELL_AURA_REMOVED 310549 310548"
)

local warnStrongBeat    = mod:NewStackAnnounce(310548, 1, nil, "Tank")
local warnPoisonous     = mod:NewSpellAnnounce(310549, 4)

local warnMassiveShell  = mod:NewTargetAnnounce(310560, 2)
local warnPowerfulShot  = mod:NewTargetAnnounce(310564, 4)
local warnShrillScreech = mod:NewSpellAnnounce(310566, 4)
local warnCallGuardians = mod:NewSpellAnnounce(310557, 4)

local specWarnRippingThorn   = mod:NewSpecialWarningStack(310546, "Melee", 7)
local specWarnPoisonousBlood = mod:NewSpecialWarningStack(310547, "SpellCaster", 7)
local specWarnStrongBeat     = mod:NewSpecialWarningYou(310548, nil, nil, nil, 2, 2)
local specWarnPoisonous      = mod:NewSpecialWarningYou(310549, nil, nil, nil, 2, 2)
local specwarnCallGuardians  = mod:NewSpecialWarningSwitch(310557, "Ranged|Tank", nil, nil, 1, 2)
local specWarnShrillScreech  = mod:NewSpecialWarningYou(310566, nil, nil, nil, 2, 2)

local timerStrongBeat      = mod:NewBuffFadesTimer(30, 310548, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerPoisonous       = mod:NewBuffFadesTimer(30, 310549, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerShrillScreech   = mod:NewBuffFadesTimer(6, 310566, nil, nil, nil, 5, nil, CL.INTERRUPT_ICON)
local timerPoisonousCD     = mod:NewCDTimer(25, 310549, nil, nil, nil, 3, nil, CL.TANK_ICON)
local timerStrongBeatCD    = mod:NewCDTimer(25, 310548, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local timerCallGuardiansCD = mod:NewNextTimer(45, 310557, nil, nil, nil, 1, nil, CL.DAMAGE_ICON)

local enrageTimer = mod:NewBerserkTimer(750)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 121217, "Gorelac")
	enrageTimer:Start()
	timerCallGuardiansCD:Start(45 - delay)
	DBM.RangeCheck:Show(6)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 121217, "Gorelac", wipe)
	DBM.RangeCheck:Hide()
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 310566 then
		warnShrillScreech:Show()
	elseif spellId == 310549 then
		warnPoisonous:Show()
		timerPoisonousCD:Start()
	elseif args:IsSpellID(310565, 310564) then
		warnPowerfulShot:Show(args.destName)
	elseif spellId == 310557 then
		warnCallGuardians:Show()
		specwarnCallGuardians:Show()
		timerCallGuardiansCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 310546 then
		local amount = args.amount or 1
		if amount >= 10 then
			if args:IsPlayer() then
				specWarnRippingThorn:Show(args.amount)

			end
		end
	elseif spellId == 310547 then
		local amount = args.amount or 1
		if amount >= 10 then
			if args:IsPlayer() then
				specWarnPoisonousBlood:Show(args.amount)

			end
		end
	elseif spellId == 310548 then
		warnStrongBeat:Show(args.destName, args.amount or 1)
		if args:IsPlayer() then
			specWarnStrongBeat:Show()
			timerStrongBeat:Start(args.destName)
		end
	elseif spellId == 310549 then
		timerPoisonous:Start(args.destName)
		if args:IsPlayer() then
			specWarnPoisonous:Show()
		end
	elseif spellId == 310566 then
		timerShrillScreech:Start()
		if args:IsPlayer() then
			specWarnShrillScreech:Show()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 310548 then
		timerStrongBeatCD:Start()
	elseif args:IsSpellID(310560, 310561, 310562, 310563) then
		warnMassiveShell:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 310549 then
		if args:IsPlayer() then
			timerPoisonous:Cancel()
		end
	elseif spellId == 310548 then
		if args:IsPlayer() then
			timerStrongBeat:Cancel()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TrashMobs.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("TrashMobs", addon)

mod:SetRevision("20261220000000")

mod:SetCreatureID(21251)

mod:RegisterEvents(
	"SPELL_AURA_APPLIED 39042"

)

local specWarnRange = mod:NewSpecialWarningMoveAway(39042)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39042) then
		DBM.RangeCheck:Show(10)
		if args:IsPlayer() and self:AntiSpam(4) then
			specWarnRange:Show()
		end
	end
end

function mod:OnCombatEnd()
	DBM.RangeCheck:Hide()
end
end
loadModule(pack.modId, pack.private)
end
