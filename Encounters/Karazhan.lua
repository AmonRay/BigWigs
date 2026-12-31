-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Karazhan", kind = "RAID",
  name = ru and "Каражан" or "Karazhan",
  mapId = {868, 998},
  zone = ru and {"Каражан"} or {"Karazhan"},
  subTabs = ru and {} or {},
  zonesEN = {"Karazhan"}, zonesRU = {"Каражан"},
})

-- localization.en.lua
do
local function loadModule(...)
local L
local LDB = DBM_CORE_L

L = DBM:GetModLocalization("Attumen")

L:SetGeneralLocalization{
	name = "Attumen the Huntsman"
}

L:SetMiscLocalization{
	DBM_ATH_YELL_1		= "Come Midnight, let's disperse this petty rabble!",
	KillAttumen			= "Always knew... someday I would become... the hunted."
}

L = DBM:GetModLocalization("Moroes")

L:SetGeneralLocalization{
	name = "Moroes"
}

L:SetWarningLocalization{
	DBM_MOROES_VANISH_FADED	= "Vanish faded"
}

L:SetOptionLocalization{
	DBM_MOROES_VANISH_FADED	= "Show vanish fade warning"
}

L:SetMiscLocalization{
	DBM_MOROES_YELL_START	= "Hm, unannounced visitors. Preparations must be made..."
}

L = DBM:GetModLocalization("Maiden")

L:SetGeneralLocalization{
	name = "Maiden of Virtue"
}

L:SetOptionLocalization{
	RangeFrame			= "Show range frame (10)"
}

L = DBM:GetModLocalization("RomuloAndJulianne")

L:SetGeneralLocalization{
	name = "Romulo and Julianne"
}

L:SetWarningLocalization{
	warningPosion	= "%s on >%s< (%d)",
}

L:SetTimerLocalization{
	TimerCombatStart	= "Combat starts"
}

L:SetOptionLocalization{
	TimerCombatStart	= "Show time for start of combat",
	warningPosion	= LDB.AUTO_ANNOUNCE_OPTIONS.spell:format(30830, GetSpellInfo(30830) or "unknown")
}

L:SetMiscLocalization{
	Event				= "Tonight... we explore a tale of forbidden love!",
	RJ_Pull				= "What devil art thou, that dost torment me thus?",
	DBM_RJ_PHASE2_YELL	= "Come, gentle night; and give me back my Romulo!",
	Romulo				= "Romulo",
	Julianne			= "Julianne"
}

L = DBM:GetModLocalization("BigBadWolf")

L:SetGeneralLocalization{
	name = "The Big Bad Wolf"
}

L:SetOptionLocalization{
	RRHIcon		= LDB.AUTO_ICONS_OPTION_TARGETS:format(30753)
}

L:SetMiscLocalization{
	DBM_BBW_YELL_1			= "The better to own you with!"
}

L = DBM:GetModLocalization("Curator")

L:SetGeneralLocalization{
	name = "The Curator"
}

L:SetOptionLocalization{
	RangeFrame			= "Show range frame (10)"
}

L:SetMiscLocalization{
	DBM_CURA_YELL_PULL		= "The Menagerie is for guests only.",
	DBM_CURA_YELL_OOM		= "Your request cannot be processed."
}

L = DBM:GetModLocalization("TerestianIllhoof")

L:SetGeneralLocalization{
	name = "Terestian Illhoof"
}

L:SetMiscLocalization{
	DBM_TI_YELL_PULL		= "Ah, you're just in time. The rituals are about to begin!",
	Kilrek					= "Kil'rek",
	DChains					= "Demon Chains"
}

L = DBM:GetModLocalization("Aran")

L:SetGeneralLocalization{
	name = "Shade of Aran"
}

L:SetWarningLocalization{
	DBM_ARAN_DO_NOT_MOVE	= "Flame Wreath - Do not move!"
}

L:SetTimerLocalization{
	timerSpecial			= "Special ability CD"
}

L:SetOptionLocalization{
	timerSpecial			= "Show timer for special ability cooldown",
	DBM_ARAN_DO_NOT_MOVE	= "Show special warning for $spell:30004",
	ElementalIcons			= "Set icons on $spell:37053",
	WreathIcons				= LDB.AUTO_ICONS_OPTION_TARGETS:format(29946)
}

L = DBM:GetModLocalization("Netherspite")

L:SetGeneralLocalization{
	name = "Netherspite"
}

L:SetWarningLocalization{
	DBM_NS_WARN_PORTAL_SOON	= "Portal Phase in 5",
	DBM_NS_WARN_BANISH_SOON	= "Banish Phase in 5",
	warningPortal			= "Portal Phase",
	warningBanish			= "Banish Phase"
}

L:SetTimerLocalization{
	timerPortalPhase	= "Portal Phase",
	timerBanishPhase	= "Banish Phase"
}

L:SetOptionLocalization{
	DBM_NS_WARN_PORTAL_SOON	= "Show pre-warning for Portal phase",
	DBM_NS_WARN_BANISH_SOON	= "Show pre-warning for Banish phase",
	warningPortal			= "Show warning for Portal phase",
	warningBanish			= "Show warning for Banish phase",
	timerPortalPhase		= "Show timer for Portal Phase duration",
	timerBanishPhase		= "Show timer for Banish Phase duration"
}

L:SetMiscLocalization{
	DBM_NS_EMOTE_PHASE_2	= "%s goes into a nether-fed rage!",
	DBM_NS_EMOTE_PHASE_1	= "%s cries out in withdrawal, opening gates to the nether."
}

L = DBM:GetModLocalization("Prince")

L:SetGeneralLocalization{
	name = "Prince Malchezaar"
}

L:SetMiscLocalization{
	DBM_PRINCE_YELL_PULL	= "Madness has brought you here to me. I shall be your undoing!",
	DBM_PRINCE_YELL_P2		= "Simple fools! Time is the fire in which you'll burn!",
	DBM_PRINCE_YELL_P3		= "How can you hope to stand against such overwhelming power?",
	DBM_PRINCE_YELL_INF1	= "All realities, all dimensions are open to me!",
	DBM_PRINCE_YELL_INF2	= "You face not Malchezaar alone, but the legions I command!"
}

L = DBM:GetModLocalization("Nightbane")

L:SetGeneralLocalization{
	name = "Nightbane"
}

L:SetWarningLocalization{
	DBM_NB_DOWN_WARN 		= "Ground Phase in 15 sec",
	DBM_NB_DOWN_WARN2 		= "Ground Phase in 5 sec",
	DBM_NB_AIR_WARN			= "Air Phase"
}

L:SetTimerLocalization{
	timerNightbane			= "Nightbane incoming",
	timerAirPhase			= "Air Phase"
}

L:SetOptionLocalization{
	SetIconOnPyromancer     = "Set icons on Pyromancers",
	AnnouncePyromancerIcons = "Announce Pyromancers",
	DBM_NB_AIR_WARN			= "Show warning for Air Phase",
	PrewarnGroundPhase		= "Show pre-warnings for Ground Phase",
	timerNightbane			= "Show timer for Nightbane summon",
	timerAirPhase			= "Show timer for Air Phase duration"
}

L:SetMiscLocalization{
	PyromancerIconSet       = "Pyromancer icon {rt%d} set on %s",
	DBM_NB_EMOTE_PULL		= "An ancient being awakens in the distance...",
	DBM_NB_YELL_PULL		= "What fools! I shall bring a quick end to your suffering!",
	DBM_NB_YELL_AIR			= "Miserable vermin. I shall exterminate you from the air!",
	DBM_NB_YELL_GROUND		= "Enough! I shall land and crush you myself!",
	DBM_NB_YELL_GROUND2		= "Insects! Let me show you my strength up close!"
}

L = DBM:GetModLocalization("Oz")

L:SetGeneralLocalization{
	name = "Wizard of Oz"
}

L:SetOptionLocalization{
	AnnounceBosses			= "Show warnings for boss spawns",
	ShowBossTimers			= "Show timers for boss spawns",
	DBM_OZ_OPTION_1			= "Show range check frame in phase 2"
}

local actors = {
	DBM_OZ_WARN_TITO		= "Tito",
	DBM_OZ_WARN_ROAR		= "Roar",
	DBM_OZ_WARN_STRAWMAN	= "Strawman",
	DBM_OZ_WARN_TINHEAD		= "Tinhead",
	DBM_OZ_WARN_CRONE		= "The Crone",
}
L:SetWarningLocalization(actors)
L:SetTimerLocalization(actors)

L:SetMiscLocalization{
	DBM_OZ_YELL_DOROTHEE	= "Oh Tito, we simply must find a way home! The old wizard could be our only hope! Strawman, Roar, Tinhead, will you - wait... oh golly, look we have visitors!",
	DBM_OZ_YELL_ROAR		= "I'm not afraid a' you! Do you wanna' fight? Huh, do ya'? C'mon! I'll fight ya' with both paws behind my back!",
	DBM_OZ_YELL_STRAWMAN	= "Now what should I do with you? I simply can't make up my mind.",
	DBM_OZ_YELL_TINHEAD		= "I could really use a heart. Say, can I have yours?",
	DBM_OZ_YELL_CRONE		= "Woe to each and every one of you, my pretties!"
}

L = DBM:GetModLocalization("Shadikith")

L:SetGeneralLocalization{
	name = "Shadikith the Glider"
}

L = DBM:GetModLocalization("Hyakiss")

L:SetGeneralLocalization{
	name = "Hyakiss the Lurker"
}

L = DBM:GetModLocalization("Rokad")

L:SetGeneralLocalization{
	name = "Rokad the Ravager"
}

L = DBM:GetModLocalization("Attumen")

L:SetOptionLocalization({
	InvIcons = "Mark $spell:305252 targets"
})

L = DBM:GetModLocalization("Moroes")

L:SetTimerLocalization({
	Phase2 = "Phase 2"
})

L:SetOptionLocalization({
	Phase2 = "Show timer for Phase 2",
	MarkIcon = "Mark $spell:305470 targets"
})

L = DBM:GetModLocalization("Maiden")

L:SetOptionLocalization({
	HealthFrame = "Show boss health and remaining shield"
})

L:SetMiscLocalization({
	Heroic = "Heroic",
	Normal = "Normal"
})

L = DBM:GetModLocalization("Curator")

L:SetWarningLocalization({
	WarnUnstableTar = "Unstable Energy on >%s<"
})

L:SetTimerLocalization({
	TimerRunesBam = "Rune explosion"
})

L:SetOptionLocalization({
	WarnUnstableTar = "Show warning for Unstable Energy on >target<",
	TimerRunesBam = "Show timer for Rune explosion"
})

L = DBM:GetModLocalization("Aran")

L:SetWarningLocalization({
	SpecWarnFreeze = "You are about to freeze!",
	WarnFreeze = "%s is frozen!"
})

L:SetTimerLocalization({
	TimerSpecialHeroic = "Next special ability"
})

L:SetOptionLocalization({
	TimerSpecialHeroic = "Show timer for Next special ability",
	SpecWarnFreeze = "Show warning for You are about to freeze!",
	WarnFreeze = "Show warning for target is frozen!"
})

L:SetMiscLocalization({
	Familliar = "Familiar"
})

L = DBM:GetModLocalization("Netherspite")

L:SetTimerLocalization({
	TimerGates = "Green beams",
	TimerGhostPhase = "Ghost phase",
	TimerRepentance = "Repentance",
	TimerPortals = "Portals",
	TimerNormalPhase = "Normal phase",
	TimerNextVoid = "Next void zone"
})

L:SetOptionLocalization({
	TimerNextVoid = "Show timer for Next void zone",
	TimerGates = "Show timer for Green beams",
	TimerGhostPhase = "Show timer for Ghost phase",
	TimerRepentance = "Show timer for Repentance",
	TimerPortals = "Show timer for Portals",
	TimerNormalPhase = "Show timer for Normal phase",
	specWarnVoid = "Special warning for $spell:28865"
})

L = DBM:GetModLocalization("Prince")

L:SetWarningLocalization({
	WarnNextPhaseSoon = "Phase %s"
})

L:SetOptionLocalization({
	WarnNextPhaseSoon = "Show warning for Phase target",
	AnnouncePorch = "Announce $spell:305429 targets to the raid"
})

L:SetMiscLocalization({
	FlameWorld = "Firelands",
	IceWorld = "Frozen wasteland",
	BlackForest = "Black Forest",
	Porch = "Vengeful Corruption {rt%d} on %s",
	LastPhase = "Final phase"
})

L = DBM:GetModLocalization("Zluker")

L:SetGeneralLocalization({
	name = "Zluker"
})

L:SetMiscLocalization({
	YellZluker = "Together we are unstoppable!",
	YellPull = "Our play... Zluker!"
})

L = DBM:GetModLocalization("Chess")

L:SetGeneralLocalization({
	name = "Chess Event"
})

L = DBM:GetModLocalization("Chess")
L:SetMiscLocalization({EchoCheats = "Echo of Medivh cheats"})
L:SetTimerLocalization({timerCheat = "Next cheat"})
L:SetOptionLocalization({timerCheat = "Next cheat"})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L
local LDB = DBM_CORE_L

L = DBM:GetModLocalization("Attumen")

L:SetGeneralLocalization{
	name = "Аттумен Охотник"
}

L:SetWarningLocalization{
	WarnPhase2Soon = "Скоро фаза 2"
}

L:SetOptionLocalization{
	WarnPhase2Soon = "Предупреждать о переходе на пешую фазу",
	InvIcons         = "Устанавливать метки на цели заклинания $spell:305252"
}

L:SetMiscLocalization{
	DBM_ATH_YELL_1		= "Давай, Полночь, разгоним этот сброд!",
	KillAttumen			= "Всегда знал... когда-нибудь... я стану... добычей.",
	YellInv				= "Диспел меня!"
}

L = DBM:GetModLocalization("Moroes")

L:SetGeneralLocalization{
	name = "Мороуз"
}

L:SetWarningLocalization{
	DBM_MOROES_VANISH_FADED		= "Исчезновение рассеивается",
	WarnPhase2Soon				= "Скоро фаза 2",
}

L:SetTimerLocalization{
	Phase2						= "Фаза 2"
}

L:SetOptionLocalization{
	DBM_MOROES_VANISH_FADED		= "Показывать предупреждение о ванише Мороуза",
	WarnPhase2Soon				= "Предупреждать о приближении второй фазы",
	WarnDeathMark				= LDB.AUTO_ANNOUNCE_OPTIONS.you:format(305470, GetSpellInfo(305470) or "unknown"),
	Phase2						= "Отсчитывать время до второй фазы.",
	MarkIcon					= "Устанавливать метки на цели заклинания $spell:305470"
}

L:SetMiscLocalization{
	DBM_MOROES_YELL_START		= "Хмм, неожиданные посетители. Нужно подготовиться..."
}

L = DBM:GetModLocalization("Maiden")

L:SetGeneralLocalization{
	name = "Благочестивая дева"
}

L:SetOptionLocalization{
	RangeFrame				= "Показывать рендж (10)",
	HealthFrame         	= "Отображать здоровье босса и прочность щита"
}

L:SetMiscLocalization{
	Heroic					= "Героический режим",
	Normal					= "Обычный режим"
}

L = DBM:GetModLocalization("RomuloAndJulianne")

L:SetGeneralLocalization{
	name = "Ромуло и Джулианна"
}

L:SetMiscLocalization{
	Event = "Сегодня мы расскажем вам историю запретной любви!",
	DBM_RJ_PHASE2_YELL = "Ночь, добрая и строгая, приди! Верни мне моего Ромуло!",
	Romulo					= "Ромуло",
	Julianne				= "Джулианна"
}

L = DBM:GetModLocalization("BigBadWolf")

L:SetGeneralLocalization{
	name = "Злой и страшный серый волк"
}

L:SetOptionLocalization{
	RRHIcon					= LDB.AUTO_ICONS_OPTION_TARGETS:format(30753)
}

L:SetMiscLocalization{
	DBM_BBW_YELL_1			= "Так вам и надо!"
}

L = DBM:GetModLocalization("Curator")

L:SetGeneralLocalization{
	name = "Смотритель"
}

L:SetWarningLocalization{
	WarnUnstableTar			= "Нестабильная энергия на >%s<"
}

L:SetTimerLocalization{
	TimerRunesBam			= "Взрыв!"
}

L:SetOptionLocalization{
	RangeFrame				= "Показывать рендж (10)",
	WarnUnstableTar			=   LDB.AUTO_ANNOUNCE_OPTIONS.you:format(305309, GetSpellInfo(305309) or "unknown"),
	TimerRunesBam			= "Отсчет времени до взрыва рун"
}

L:SetMiscLocalization{
	DBM_CURA_YELL_PULL		= "Галерея только для гостей.",
	DBM_CURA_YELL_OOM		= "Ваш запрос не может быть выполнен."
}

L = DBM:GetModLocalization("TerestianIllhoof")

L:SetGeneralLocalization{
	name = "Терестиан Больное Копыто"
}

L:SetMiscLocalization{
	DBM_TI_YELL_PULL		= "А, вы как раз вовремя! Ритуалы скоро начнутся!",
	Kilrek					= "Kil'rek",
	DChains					= "Демонические цепи"
}

L = DBM:GetModLocalization("Aran")

L:SetGeneralLocalization{
	name = "Тень Арана"
}

L:SetWarningLocalization{
	DBM_ARAN_DO_NOT_MOVE	= "Не двигайтесь!",
	SpecWarnFreeze = "Вы будете заморожены!",
	WarnFreeze = "%s заморожен!"
}

L:SetTimerLocalization{
	TimerSpecialHeroic = "Следующая спец-способность"
}

L:SetOptionLocalization{
	DBM_ARAN_DO_NOT_MOVE	= "Спец-предупреждение для $spell:30004",
	TimerSpecialHeroic = "Отсчет времени до следующей спец-способности",
	SpecWarnFreeze = "Предупреждение о том что вы будете заморожены",
	WarnFreeze = "Обьявление замороженой цели"
}

L:SetMiscLocalization{
	Familliar = "Фамильяр"
}

L = DBM:GetModLocalization("Netherspite")

L:SetGeneralLocalization{
	name = "Гнев пустоты"
}

L:SetWarningLocalization{
	DBM_NS_WARN_PORTAL_SOON	= "Фаза порталов через 5 секунд",
	DBM_NS_WARN_BANISH_SOON	= "Фаза изгнания через 5 секунд",
	warningPortal			= "Фаза порталов",
	warningBanish			= "Фаза изгнания",
	SpecWarnKickNow			= "Прерывание"
}

L:SetTimerLocalization{
	timerPortalPhase	= "Фаза порталов",
	timerBanishPhase	= "Фаза изгнания",
	TimerGates          = "Зеленые лучи",
	TimerGhostPhase     = "Призрачная фаза",
	TimerRepentance     = "Возмездие",
	TimerPortals        = "Появление порталов",
	TimerNormalPhase    = "Обычная фаза",
	TimerNextVoid		= "Портал бездны"
}

L:SetOptionLocalization{
	DBM_NS_WARN_PORTAL_SOON	= "Показать предупреждение о приближении Фазы порталов",
	DBM_NS_WARN_BANISH_SOON	= "Показать предупреждение о приближении Призрачной фазы",
	warningPortal			= "Показать предупреждение для Фазы порталов",
	warningBanish			= "Показать предупреждение для Призрачной фазы",
	timerPortalPhase		= "Таймер длительности Фазы порталов",
	timerBanishPhase		= "Таймер длительности Призрачной фазы",
	SpecWarnKickNow			= "Спец-предупреждение, когда вы должы прервать заклинание",
	TimerNextVoid			= "Отсчёт времени до $spell:30533",
	TimerGates          	= "Зеленые лучи",
	TimerGhostPhase     	= "Призрачная фаза",
	TimerRepentance     	= "Возмездие",
	TimerPortals        	= "Появление порталов",
	TimerNormalPhase    	= "Обычная фаза",
	specWarnVoid			= "Спец-предупреждение для $spell:28865"
}

L:SetMiscLocalization{
	DBM_NS_EMOTE_PHASE_2	= "%s впадает в предельную ярость!",
	DBM_NS_EMOTE_PHASE_1	= "%s издает крик, отступая, открывая путь Пустоте."
}

L = DBM:GetModLocalization("Prince")

L:SetGeneralLocalization{
	name = "Принц Малчезар"
}

L:SetWarningLocalization{
	WarnNextPhaseSoon = "Фаза %s"
}

L:SetOptionLocalization{
	WarnNextPhaseSoon = "Предупреждать о переходе на следующую фазу",
	AnnouncePorch	  = "Объявлять игроков, на кого установлен $spell:305429, в рейд чат"
}

L:SetMiscLocalization{
	DBM_PRINCE_YELL_PULL    = "Безумие привело вас сюда, я стану вашей погибелью.",
    DBM_PRINCE_YELL_P2      = "Глупцы! Время – это огонь, сжигающий вас!",
    DBM_PRINCE_YELL_P3      = "Как вы осмелились бросить вызов столь колоссальной мощи?",
    DBM_PRINCE_YELL_INF1    = "Мне открыты все реальности, все измерения!",
    DBM_PRINCE_YELL_INF2    = "Вы противостоите не только Мальчезаару, но и всем подвластным мне легионам!",
	FlameWorld              = "Огненные просторы",
	IceWorld                = "Ледяная пустошь",
	BlackForest             = "Черный лес",
	Porch					= "Мстительная порча {rt%d} установлена на: %s",
	LastPhase               = "Финал"
}

L = DBM:GetModLocalization("Nightbane")

L:SetGeneralLocalization{
	name = "Ночная Погибель"
}

L:SetWarningLocalization{
	DBM_NB_DOWN_WARN 		= "Наземная фаза через 15 секунд",
	DBM_NB_DOWN_WARN2 		= "Наземная фаза через 5 секунд",
	DBM_NB_AIR_WARN			= "Воздушная фаза"
}

L:SetTimerLocalization{
	timerNightbane			= "Начало",
	timerAirPhase			= "Воздушная фаза"
}

L:SetOptionLocalization{
	SetIconOnPyromancer     = "Устанавливать иконки на Пиромантов",
	AnnouncePyromancerIcons = "Анонсировать Пиромантов",
	DBM_NB_AIR_WARN			= "Показать предупреждение для воздушной фазы",
	PrewarnGroundPhase		= "Показать предварительные предупреждения для наземной фазы",
	timerNightbane			= "Показать таймер для вызова",
	timerAirPhase			= "Показать таймер продолжительности воздушной фазы"
}

L:SetMiscLocalization{
	Pyromancer              = "Пиромант",
	Hypothermia             = "Переохлаждение",
	PyromancerIconSet       = "Знак пироманта {rt%d} установлен на %s",
	DBM_NB_EMOTE_PULL		= "Древнее существо пробуждается вдалеке...",
	DBM_NB_YELL_PULL		= "Ну и глупцы! Я быстро покончу с вашими страданиями!",
	DBM_NB_YELL_AIR			= "Жалкий гнус! Я изгоню тебя из воздуха!",
	DBM_NB_YELL_GROUND		= "Довольно! Я сойду на землю и сам раздавлю тебя!",
	DBM_NB_YELL_GROUND2		= "Ничтожества! Я вам покажу мою силу поближе!"
}

L = DBM:GetModLocalization("Oz")

L:SetGeneralLocalization{
	name = "Страна Оз"
}

L:SetOptionLocalization{
	AnnounceBosses			= "Показать предупреждение для спавна босса",
	ShowBossTimers			= "Показать таймер спавна босса",
	DBM_OZ_OPTION_1			= "Показать область границы контроля в фазе 2"
}

local actors = {
	DBM_OZ_WARN_TITO		= "*** Тито ***",
	DBM_OZ_WARN_ROAR		= "*** Хохотун ***",
	DBM_OZ_WARN_STRAWMAN	= "*** Балбес ***",
	DBM_OZ_WARN_TINHEAD		= "*** Медноголовый ***",
	DBM_OZ_WARN_CRONE		= "*** Ведьма ***",
}
L:SetWarningLocalization(actors)
L:SetTimerLocalization(actors)

L:SetMiscLocalization{
	DBM_OZ_YELL_DOROTHEE	= "О, Тито, нам просто надо найти дорогу домой!",
	DBM_OZ_YELL_ROAR		= "I'm not afraid a' you! Do you wanna' fight? Huh, do ya'? C'mon! I'll fight ya' with both paws behind my back!",
	DBM_OZ_YELL_STRAWMAN	= "Now what should I do with you? I simply can't make up my mind.",
	DBM_OZ_YELL_TINHEAD		= "I could really use a heart. Say, can I have yours?",
	DBM_OZ_YELL_CRONE		= "Woe to each and every one of you, my pretties!"
}

L = DBM:GetModLocalization("Zluker")

L:SetGeneralLocalization{
	name = "Злюкер"
}

L:SetMiscLocalization{
	YellZluker = "Вместе мы неудержимы!",
	YellPull = "Обидишь нас - получишь в дукер! Об этом наша пьеса... Злюкер!"
}

L = DBM:GetModLocalization("Shadikith")

L:SetGeneralLocalization{
	name = "Шадикит Скользящий"
}

L = DBM:GetModLocalization("Hyakiss")

L:SetGeneralLocalization{
	name = "Хиакисс Скрытень"
}

L = DBM:GetModLocalization("Rokad")

L:SetGeneralLocalization{
	name = "Рокад Опустошитель"
}

L = DBM:GetModLocalization("Chess")

L:SetGeneralLocalization{
    name = "Шахматы"
}

L = DBM:GetModLocalization("Chess")
L:SetMiscLocalization({EchoCheats = "Эхо Медива жульничает"})
L:SetTimerLocalization({timerCheat = "Следующее жульничество"})
L:SetOptionLocalization({timerCheat = "Следующее жульничество"})
end
loadModule(pack.modId, pack.private)
end

-- Attumen.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Attumen", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(15550, 34972, 100507)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 43127 29833 305265 305253",
	"SPELL_AURA_REMOVED 305265 305253",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 305258 305263 305251 305259 305264",
	"UNIT_HEALTH"
)

local warnPhase2     = mod:NewPhaseAnnounce(2)
local warnPhase3     = mod:NewPhaseAnnounce(3)
local warnPhase2Soon = mod:NewPrePhaseAnnounce(2)

local warningCurseSoon = mod:NewSoonAnnounce(43127, 2)
local warningCurse     = mod:NewSpellAnnounce(43127, 3)

local timerCurseCD = mod:NewNextTimer(31, 43127, nil, nil, nil, 3)

local specWarnMezair 	= mod:NewSpecialWarningDodge(305258, nil, nil, nil, 2, 2)
local warningTramp		= mod:NewCastAnnounce(305264, 3)

local timerInvCD       = mod:NewCDTimer(21, 305251, nil, nil, nil, 3)
local timerChargeCD    = mod:NewCDTimer(11, 305258, nil, nil, nil, 2)
local timerCharge2CD   = mod:NewCDTimer(15, 305263, nil, nil, nil, 2)
local timerChargeCast  = mod:NewCastTimer(3, 305258, nil, nil, nil, 2)
local timerSufferingCD = mod:NewCDTimer(21, 305259, nil, nil, nil, 3)
local timerTrampCD     = mod:NewCDTimer(15, 305264, nil, nil, nil, 3)

local TrampTimers = {
	[2] = 17,
	[3] = 16,
	[4] = 15,
	[5] = 14,
	[6] = 13,
	[7] = 13,
	[8] = 13
}

mod:AddSetIconOption("InvIcons", 305253, true, true, { 8 })

mod.vb.phase = 0
mod.vb.lastCurse = 0
mod.vb.phaseCounter = true
local cast = 1

function mod:OnCombatStart(delay)
	self:RegisterKill("kill", self:IsHeroic() and 100507 or 15550)
	DBM:FireCustomEvent("DBM_EncounterStart", 100507, "Attumen the Huntsman")
	self:SetStage(1)
	self.vb.phaseCounter = true
	cast = 1
	if self:IsHeroic() then
		if delay < 20 then timerInvCD:Start(20 - delay) end
		cast = 2
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 100507, "Attumen the Huntsman", wipe)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305253 and self.Options.InvIcons then
		self:SetIcon(args.destName, 8)
	elseif args:IsSpellID(43127, 29833) and GetTime() - self.vb.lastCurse > 5 then
		warningCurse:Show()
		warningCurseSoon:Cancel()
		if self.vb.phase == 2 then
			timerCurseCD:Start(41)
			warningCurseSoon:Schedule(36)
		else
			timerCurseCD:Start()
			warningCurseSoon:Schedule(26)
		end
		mod.vb.lastCurse = GetTime()
	elseif args:IsSpellID(305265) then
		timerChargeCD:Start()
		timerSufferingCD:Start()
		timerInvCD:Cancel()
		warnPhase2:Show()

	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 305253 and self.Options.InvIcons then
		self:RemoveIcon(args.destName)
	elseif args:IsSpellID(305265) then
		timerCharge2CD:Start()
		timerTrampCD:Start(20)
		warnPhase3:Show()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305258) then
		timerChargeCD:Start()
		timerChargeCast:Start()
		specWarnMezair:Show()
	elseif args:IsSpellID(305263) then
		timerCharge2CD:Start()
		timerChargeCast:Start()
		specWarnMezair:Show()
	elseif args:IsSpellID(305264) then
		warningTramp:Show()
		if cast >= 2 then
			timerTrampCD:Start(TrampTimers[cast])
			cast = math.min(cast + 1, 8)
		end
	elseif args:IsSpellID(305251) then
		timerInvCD:Start()
	elseif args:IsSpellID(305259) then
		timerSufferingCD:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.DBM_ATH_YELL_1 then
		self.vb.phase = 2
		warnPhase2:Show()
		warningCurseSoon:Cancel()
		timerCurseCD:Start(25)
	end
end

function mod:UNIT_HEALTH(uId)
	if (self:GetUnitCreatureId(uId) == 15550 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.52 and self.vb.phaseCounter) then
		self.vb.phaseCounter = false
		warnPhase2Soon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Moroes.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Moroes", addon)
local CL  = DBM_COMMON_L

mod:SetRevision("20261220000000")
mod:SetCreatureID(15687, 19875, 19874, 19872, 17007, 19876, 19873)

mod:RegisterCombat("combat")
mod:RegisterKill("kill", 15687)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305464 305463 305472",
	"SPELL_AURA_APPLIED 305470 305479 305486",
	"SPELL_CAST_SUCCESS 305460"

)

local warnPhase2    = mod:NewPhaseAnnounce(2)
local warnDanceSoon = mod:NewSoonAnnounce(305472, 3)
local warnDeathMark = mod:NewTargetAnnounce(305470, 4)

local specWarnDance = mod:NewSpecialWarningSoak(305472, nil, nil, nil, 1, 2)
local specWarnMark  = mod:NewSpecialWarningRun(305470, nil, nil, nil, 1, 3)

local timerPierceCD    = mod:NewCDTimer(10, 305464, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerWoundCD     = mod:NewCDTimer(10, 305463, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerDeathMark   = mod:NewTargetTimer(7, 305470, nil, nil, nil, 5, nil, CL.HEALER_ICON)
local timerDeathMarkCD = mod:NewCDTimer(25, 305470, nil, nil, nil, 3, nil, CL.HEALER_ICON)
local timerPhase2      = mod:NewPhaseTimer(180)
local timerDanceCD     = mod:NewCDTimer(20, 305472, nil, nil, nil, 7)
local timerSpreeCD     = mod:NewCDTimer(85, 305461, nil, nil, 6)

local berserkTimer = mod:NewBerserkTimer(525)

mod:AddSetIconOption("MarkIcon", 305470, true, true, { 8 })

function mod:phase2(delay)
	self:SetStage(2)
	timerDanceCD:Cancel()
	warnDanceSoon:Cancel()
	if delay == 0 then warnPhase2:Show() end
	if delay < 25 then timerDeathMarkCD:Start(25 - delay) end
	if delay < 79 then timerSpreeCD:Start(79 - delay) end
end

local warnFatigue = mod:NewYouAnnounce(305479, 2)
local warnPudding = mod:NewYouAnnounce(305486, 3)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 15687, "Moroes")
	if not self:IsHeroic() then return end
	if delay < 525 then berserkTimer:Start(-delay) end
	if delay >= 180 then
		self:phase2(delay - 180)
		return
	end
	self:SetStage(1)
	if delay < 20 then timerDanceCD:Start(20 - delay) end
	if delay < 17 then warnDanceSoon:Schedule(17 - delay) end
	timerPhase2:Start(180 - delay)
	self:ScheduleMethod(180 - delay, "phase2", 0)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 15687, "Moroes", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305464) and self:GetStage() == 2 then
		timerPierceCD:Start()
	elseif args:IsSpellID(305463) and self:GetStage() == 2 then
		timerWoundCD:Start()
	elseif args:IsSpellID(305472) then
		warnDanceSoon:Schedule(17)
		timerDanceCD:Start()
		specWarnDance:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(305460) then
		timerSpreeCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305479 and args:IsPlayer() then
		warnFatigue:Show()
	elseif args.spellId == 305486 and args:IsPlayer() then
		warnPudding:Show()
	elseif args:IsSpellID(305470) then
		if args:IsPlayer() then
			specWarnMark:Show()
		end
		warnDeathMark:Show(args.destName)
		timerDeathMark:Start(args.destName)
		timerDeathMarkCD:Start()
		if self.Options.MarkIcon then
			self:SetIcon(args.destName, 8, 7)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MaidenOfVirtue.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Maiden", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(16457)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305286 29511 305276",
	"SPELL_AURA_APPLIED 305271 305285 29522",
	"SPELL_AURA_REMOVED 305285 29522"

)
mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)
local warningRepentanceSoon	= mod:NewSoonAnnounce(29511, nil, nil, nil, 2)
local warningRepentance		= mod:NewSpellAnnounce(29511, nil, nil, nil, 3)
local warningHolyFire		= mod:NewTargetAnnounce(29522, nil, nil, nil, 3)

local timerRepentance		= mod:NewBuffActiveTimer(12.6, 29511)
local timerRepentanceCDob		= mod:NewCDTimer(33, 29511)
local timerHolyFire			= mod:NewTargetTimer(12, 29522)

mod:AddBoolOption("RangeFrame", true)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)
local timerRepentanceCD = mod:NewCDTimer(60, 305277, nil, nil, nil, 2)
local timerGroundCD     = mod:NewCDTimer(20, 305271, nil, nil, nil, 3)

local WarnGround = mod:NewTargetNoFilterAnnounce(305271, nil, nil, nil, 3, 3)
local specWarnGround = mod:NewSpecialWarningYou(305271, nil, nil, nil, 3, 2)

local soundGroundOnYou				= mod:NewSoundYou(305271)

mod.vb.ground = true

mod:AddSetIconOption("GroundIcon", 305271, true, true, { 8 })
mod:AddBoolOption("HealthFrame", true)

local warnShock = mod:NewSpellAnnounce(305276, 3)
local timerShock = mod:NewCDTimer(16, 305276)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 16457, "Maiden of Virtue")
	if self:IsDifficulty("normal10") then
		timerRepentanceCDob:Start(45-delay)
		warningRepentanceSoon:Schedule(40-delay)
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(10)
		end
	elseif self:IsDifficulty("heroic10") then
		timerRepentanceCD:Start(56.5 - delay)
		timerGroundCD:Start(20 - delay)
	end
	if self.Options.HealthFrame then
		DBM.BossHealth:Show(L.name)
	end
	self.vb.ground = true
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 16457, "Maiden of Virtue", wipe)
	DBM.BossHealth:Clear()
	if self:IsDifficulty("normal10") then
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 305276 then
		warnShock:Show()
		timerShock:Start()
	elseif args:IsSpellID(305286) then

		timerRepentanceCD:Start()
		timerGroundCD:Start(30)
		timerShock:Start(21)
		self.vb.ground = true
	elseif args:IsSpellID(29511) then
		warningRepentanceSoon:Cancel()
		warningRepentance:Show()
		timerRepentance:Start()
		timerRepentanceCDob:Start()
		warningRepentanceSoon:Schedule(28)
	end
end

local showShieldHealthBar, hideShieldHealthBar
do
	local frame = CreateFrame("Frame")
	local shieldedMob
	local absorbRemaining = 0
	local maxAbsorb = 0
	local function getShieldHP()
		return math.max(1, math.floor(absorbRemaining / maxAbsorb * 100))
	end

	frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
	frame:SetScript("OnEvent",
		function(self, event, timestamp, subEvent, sourceGUID, sourceName, sourceFlags, destGUID, destName, destFlags, ...)
			if shieldedMob == destGUID then
				local absorbed
				if subEvent == "SWING_MISSED" then
					absorbed = select(2, ...)
				elseif subEvent == "RANGE_MISSED" or subEvent == "SPELL_MISSED" or subEvent == "SPELL_PERIODIC_MISSED" then
					absorbed = select(5, ...)
				end
				if absorbed then
					absorbRemaining = absorbRemaining - absorbed
				end
			end
		end)

	function showShieldHealthBar(self, mob, shieldName, absorb)
		shieldedMob = mob
		absorbRemaining = absorb
		maxAbsorb = absorb
		DBM.BossHealth:RemoveBoss(getShieldHP)
		DBM.BossHealth:AddBoss(getShieldHP, shieldName)
		self:Schedule(26, hideShieldHealthBar)
	end

	function hideShieldHealthBar()
		DBM.BossHealth:RemoveBoss(getShieldHP)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(305271) then
		if self.vb.ground then
			timerGroundCD:Start()
			self.vb.ground = false
		end
		if args:IsPlayer() then
			specWarnGround:Show()
			soundGroundOnYou:Play("runaway")
		else
			WarnGround:Show(args.destName)
		end
		if self.Options.GroundIcon then
			self:SetIcon(args.destName, 8, 5)
		end
	elseif args:IsSpellID(305285) then
		showShieldHealthBar(self, args.destGUID, args.spellName, 600000)
	elseif args:IsSpellID(29522) then
		warningHolyFire:Show(args.destName)
		timerHolyFire:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(305285) then
		hideShieldHealthBar()
	end
	if args:IsSpellID(29522) then
		timerHolyFire:Cancel(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- BigBadWolf.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("BigBadWolf", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(17521)
mod:RegisterCombat("yell", L.DBM_BBW_YELL_1)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 30753 30752"
)

local warningFearSoon = mod:NewSoonAnnounce(30752, 2)
local warningFear     = mod:NewSpellAnnounce(30752, 3)
local warningRRHSoon  = mod:NewSoonAnnounce(30753, 3)
local warningRRH      = mod:NewTargetAnnounce(30753, 4)

local specWarnRRH = mod:NewSpecialWarningYou(30753, nil, nil, nil, 4, 2)

local timerRRH    = mod:NewTargetTimer(20, 30753, nil, nil, nil, 3)
local timerRRHCD  = mod:NewNextTimer(30, 30753, nil, nil, nil, 3)
local timerFearCD = mod:NewNextTimer(24, 30752, nil, nil, nil, 2)

mod:AddBoolOption("RRHIcon")
mod:AddSetIconOption("RRHIcon", 69762, true, true, { 8 })

local lastFear = 0

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(30753) then
		warningRRH:Show(args.destName)
		timerRRH:Start(args.destName)
		timerRRHCD:Start()
		warningRRHSoon:Cancel()
		warningRRHSoon:Schedule(25)
		if args:IsPlayer() then
			specWarnRRH:Show()
		end
		if self.Options.RRHIcon then
			local targetname = self:GetBossTarget(17521)
			self:SetIcon(targetname, 8, 20)
		end
	elseif args:IsSpellID(30752) and GetTime() - lastFear > 2 then
		warningFear:Show()
		warningFearSoon:Cancel()
		warningFearSoon:Schedule(19)
		timerFearCD:Start()
		lastFear = GetTime()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- RomuloAndJulianne.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("RomuloAndJulianne", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(17534, 17533)

mod:RegisterCombat("combat")
mod:DisableBossDeathKill()

mod:SetWipeTime(25)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 30878",
	"SPELL_AURA_APPLIED 30822 30830 30841 30887",
	"SPELL_AURA_APPLIED_DOSE 30822 30830 30841 30887",
	"SPELL_AURA_REMOVED 30841 30887",
	"UNIT_DIED"
)
local warnPhase2      = mod:NewPhaseAnnounce(2)
local warnPhase3      = mod:NewPhaseAnnounce(3)
local warningHeal     = mod:NewCastAnnounce(30878, 4)
local warningDaring   = mod:NewTargetAnnounce(30841, 3)
local warningDevotion = mod:NewTargetAnnounce(30887, 3)
local warningPosion   = mod:NewAnnounce("warningPosion", 2, 30830, "Tank|Healer")

local timerHeal        = mod:NewCastTimer(2.5, 30878)
local timerDaring      = mod:NewTargetTimer(8, 30841)
local timerDevotion    = mod:NewTargetTimer(10, 30887)
local timerCombatStart = mod:NewTimer(55, "TimerCombatStart", 2457)

mod:AddBoolOption("HealthFrame", true)

local phases = {}
mod.vb.JulianneDied = 0
mod.vb.RomuloDied = 0
mod.vb.phase = 0

local function updateHealthFrame(phase)
	if phases[phase] then
		return
	end
	phases[phase] = true
	mod.vb.phase = phase

	if phase == 1 then
		DBM.BossHealth:Clear()
		DBM.BossHealth:AddBoss(17534, L.Julianne)
	elseif phase == 2 then
		DBM.BossHealth:AddBoss(17533, L.Romulo)
		warnPhase2:Show()
	elseif phase == 3 then
		DBM.BossHealth:AddBoss(17534, L.Julianne)
		DBM.BossHealth:AddBoss(17533, L.Romulo)
	end
end

function mod:OnCombatStart()
	table.wipe(phases)
	DBM:FireCustomEvent("DBM_EncounterStart", 17534, "RomuloAndJulianne")
	updateHealthFrame(1)
	self.vb.JulianneDied = 0
	self.vb.RomuloDied = 0
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17534, "RomuloAndJulianne", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(30878) then
		warningHeal:Show()
		timerHeal:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(30822, 30830) then
		warningPosion:Show(args.spellName, args.destName, args.amount or 1)
	elseif args:IsSpellID(30841) then
		warningDaring:Show(args.destName)
		timerDaring:Start(args.destName)
	elseif args:IsSpellID(30887) then
		warningDevotion:Show(args.destName)
		timerDevotion:Start(args.destName)
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(30841) then
		timerDaring:Cancel(args.destName)
	elseif args:IsSpellID(30887) then
		timerDevotion:Cancel(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self.inCombat and msg:find(L.DBM_RJ_PHASE2_YELL, 1, true) then
		warnPhase3:Show()
		updateHealthFrame(3)
	elseif msg:find(L.Event, 1, true) then
		timerCombatStart:Start()
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 17534 then
		if self.vb.phase == 3 then
			self.vb.JulianneDied = GetTime()
			if (GetTime() - self.vb.RomuloDied) < 10 then
				DBM:EndCombat(self)
			end
		else
			DBM.BossHealth:RemoveBoss(cid)
			updateHealthFrame(2)
		end
	elseif cid == 17533 then
		if self.vb.phase == 3 then
			self.vb.RomuloDied = GetTime()
			if (GetTime() - self.vb.JulianneDied) < 10 then
				DBM:EndCombat(self)
			end
		else
			DBM.BossHealth:RemoveBoss(cid)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- WizardOfOz.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Oz", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(18168)
mod:RegisterCombat("yell", L.DBM_OZ_YELL_DOROTHEE)
mod:SetMinCombatTime(25)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 31014"
)
local WarnRoar     = mod:NewAnnounce("DBM_OZ_WARN_ROAR", 2, nil, nil, false)
local WarnStrawman = mod:NewAnnounce("DBM_OZ_WARN_STRAWMAN", 2, nil, nil, false)
local WarnTinhead  = mod:NewAnnounce("DBM_OZ_WARN_TINHEAD", 2, nil, nil, false)
local WarnTido     = mod:NewAnnounce("DBM_OZ_WARN_TITO", 2, nil, nil, false)
local WarnCrone    = mod:NewAnnounce("DBM_OZ_WARN_CRONE", 2, nil, nil, false)

local timerRoar     = mod:NewTimer(14.5, "DBM_OZ_WARN_ROAR", "Interface\\Icons\\Ability_Druid_ChallangingRoar", nil,
	false)
local timerStrawman = mod:NewTimer(24, "DBM_OZ_WARN_STRAWMAN", "Interface\\Icons\\INV_Helmet_34", nil, false)
local timerTinhead  = mod:NewTimer(33, "DBM_OZ_WARN_TINHEAD", "Interface\\Icons\\INV_Helmet_02", nil, false)
local timerTito     = mod:NewTimer(47.5, "DBM_OZ_WARN_TITO", "Interface\\Icons\\Ability_Mount_WhiteDireWolf", nil, false)

mod:AddBoolOption("AnnounceBosses", true, "announce")
mod:AddBoolOption("ShowBossTimers", true, "timer")
mod:AddBoolOption("DBM_OZ_OPTION_1")

function mod:OnCombatStart(delay)
	if self.Options.ShowBossTimers then
		timerRoar:Start(-delay)
		timerStrawman:Start(-delay)
		timerTinhead:Start(-delay)
		timerTito:Start(-delay)
	end
end

function mod:OnCombatEnd()
	if self.Options.DBM_OZ_OPTION_1 then
		DBM.RangeCheck:Hide()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.DBM_OZ_YELL_ROAR then
		if self.Options.AnnounceBosses then
			WarnRoar:Show()
		end
	elseif msg == L.DBM_OZ_YELL_STRAWMAN then
		if self.Options.AnnounceBosses then
			WarnStrawman:Show()
		end
	elseif msg == L.DBM_OZ_YELL_TINHEAD then
		if self.Options.AnnounceBosses then
			WarnTinhead:Show()
		end
	elseif msg == L.DBM_OZ_YELL_CRONE then
		if self.Options.AnnounceBosses then
			WarnCrone:Show()
		end
		if self.Options.DBM_OZ_OPTION_1 then
			DBM.RangeCheck:Show(10)
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(31014) then
		if self.Options.AnnounceBosses then
			WarnTido:Schedule(1)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Curator.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Curator", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(99973, 99972, 99974, 15691)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 305309 305305",
	"SPELL_AURA_REMOVED 305313 305309 305305",
	"SPELL_CAST_START 305296 305312",
	"CHAT_MSG_MONSTER_YELL"
)

local timerEvo = mod:NewNextTimer(101, 30254)

local warnUnstableTar = mod:NewAnnounce("WarnUnstableTar", 3, 305309)

local specWarnCond  = mod:NewSpecialWarningYou(305305, nil, nil, nil, 1, 2)
local specWarnRunes = mod:NewSpecialWarningRun(305296, nil, nil, nil, 1, 2)

local timerAnnihilationCD = mod:NewCDTimer(23, 305312, nil, nil, nil, 2)
local timerCondCD         = mod:NewCDTimer(11, 305305, nil, nil, nil, 2)
local timerRunesCD        = mod:NewCDTimer(25, 305296, nil, nil, nil, 1)
local timerRunesBam       = mod:NewTimer(8, "TimerRunesBam", 305314, nil, nil, 2)

mod:AddNamePlateOption("Nameplate1", 305305, true)

local function startActiveTimers()
	for i = 1, 3 do
		if not DBM:UnitDebuff("boss" .. i, 305313) then
			if i == 3 then
				timerAnnihilationCD:Start()
				timerCondCD:Start()
			elseif i == 1 then
				timerRunesCD:Start()
			end
		end
	end
end

function mod:OnCombatStart()
	self:RegisterKill("kill", self:IsHeroic() and 99974 or 15691)
	if self:IsDifficulty("normal10") then
		DBM:FireCustomEvent("DBM_EncounterStart", 15691, "The Curator")
		timerEvo:Start()
	elseif self:IsDifficulty("heroic10") then
		DBM:FireCustomEvent("DBM_EncounterStart", 99974, "The Curator")
		startActiveTimers()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.DBM_CURA_YELL_OOM then
		timerEvo:Start(101)
	end
end

function mod:OnCombatEnd(wipe)
	if self:IsDifficulty("normal10") then
		DBM:FireCustomEvent("DBM_EncounterEnd", 15691, "The Curator", wipe)
	elseif self:IsDifficulty("heroic10") then
		DBM:FireCustomEvent("DBM_EncounterEnd", 99974, "The Curator", wipe)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(305313) then

		startActiveTimers()
	elseif args:IsSpellID(305305) then
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 305305)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(305305) then
		timerCondCD:Start()
		if args:IsPlayer() then
			specWarnCond:Show()
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 305305)
		end
	elseif args:IsSpellID(305309) then
		warnUnstableTar:CombinedShow(0.3, args.destName)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305296) then
		specWarnRunes:Show()
		timerRunesCD:Start()
		timerRunesBam:Start()
	elseif args:IsSpellID(305312) then
		timerAnnihilationCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TerestianIllhoof.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("TerestianIllhoof", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(15688)

mod:SetBossHealthInfo(
	15688, L.name
)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 305354",
	"SPELL_AURA_APPLIED 305351 30115 305367 305360 305354",
	"SPELL_CAST_START 305345"
)

local warningHandCast = mod:NewCastAnnounce(305345, 3)

local timerHandCD    = mod:NewCDTimer(15, 305345)
local timerMarkCD    = mod:NewCDTimer(33, 305351)
local timerSacrifice = mod:NewCDTimer(42, 30115)

local WarnMark     = mod:NewTargetAnnounce(305351, 3)
local specWarnMark = mod:NewSpecialWarningYou(305351)
local specWarnSeed = mod:NewSpecialWarningSpell(305360, "Tank")
local specWarnDart = mod:NewSpecialWarningStack(305367, nil, 7)

mod.vb.tolik = true

function mod:resetTolik()
	self.vb.tolik = true
end

local timerMeditation = mod:NewTargetTimer(25, 305354)
local warnMeditation = mod:NewYouAnnounce(305354, 3)

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 15688, "Terestian Illhoof")
	if self:IsDifficulty("normal10") then
		timerSacrifice:Start(28)
	elseif self:IsDifficulty("heroic10") then
		self.vb.tolik = true
		timerHandCD:Start()
		timerMarkCD:Start()
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 15688, "Terestian Illhoof", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305345) then
		warningHandCast:Show()
		timerHandCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305354 then
		timerMeditation:Start(args.destName)
		if args:IsPlayer() then warnMeditation:Show() end
	elseif args:IsSpellID(305351) then
		if args.sourceName == L.name then
			timerMarkCD:Start()
			WarnMark:Show(args.destName)
		elseif self.vb.tolik then
			self.vb.tolik = false
			self:ScheduleMethod(2, "resetTolik")
		end
		if args:IsPlayer() then
			specWarnMark:Show()
		end
	elseif args:IsSpellID(30115) then
		timerSacrifice:Start()
	elseif args:IsSpellID(305367) and args:IsPlayer() and ((args.amount or 1) >= 7) then
		specWarnDart:Show(args.amount)
	elseif args:IsSpellID(305360) and args:IsPlayer() then
		specWarnSeed:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 305354 then timerMeditation:Cancel(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- ShadeOfAran.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Aran", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(16524)
mod:RegisterCombat("combat")
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 30004 29973 305338 305329 305326 29969 305324 305336 305337",
	"SPELL_AURA_APPLIED 29991 29946 305330 305328",
	"SPELL_AURA_REMOVED 29991 305328",
	"SPELL_PERIODIC_DAMAGE 29951",
	"SPELL_SUMMON 29962 37051 37052 37053",
	"UNIT_DIED"
)
mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local warningFlameCast  = mod:NewCastAnnounce(30004, 4)
local warningArcaneCast = mod:NewCastAnnounce(29973, 4)
local warningBlizzard   = mod:NewSpellAnnounce(29969, 3)
local warningElementals = mod:NewSpellAnnounce(37053, 3)
local warningChains     = mod:NewTargetAnnounce(29991, 2)

local specWarnDontMove = mod:NewSpecialWarning("DBM_ARAN_DO_NOT_MOVE")
local specWarnArcane   = mod:NewSpecialWarningRun(29973)
local specWarnBlizzard = mod:NewSpecialWarningMove(29951)

local timerSpecial         = mod:NewTimer(30, "TimerSpecialHeroic", "Interface\\Icons\\INV_Enchant_EssenceMagicLarge")
local timerFlameCast       = mod:NewCastTimer(5, 30004)
local timerArcaneExplosion = mod:NewCastTimer(10, 29973)
local timerBlizzadCast     = mod:NewCastTimer(3.7, 29969)
local timerFlame           = mod:NewBuffActiveTimer(20.5, 29946)
local timerBlizzad         = mod:NewBuffActiveTimer(40, 29951)
local timerElementals      = mod:NewBuffActiveTimer(90, 37053)
local timerChains          = mod:NewTargetTimer(10, 29991)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local warnFreeze         = mod:NewAnnounce("WarnFreeze", 4, 305328)

local specWarnWinter     = mod:NewSpecialWarningRun(305329)
local specWarnFreeze     = mod:NewSpecialWarning("SpecWarnFreeze")

local timerFreeze        = mod:NewTargetTimer(30, 305328)

local berserkTimer = mod:NewBerserkTimer(900)

mod:AddSetIconOption("ElementalIcons", 29962, true, true, { 6, 7, 8 })

local beastIcon = {}
mod.vb.famCounter = 1

local warnFrostbite = mod:NewSpellAnnounce(305324, 2)
local warnInfernal = mod:NewSpellAnnounce(305336, 3)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 16524, "Shade of Aran")
	if self:IsDifficulty("normal10") then
		berserkTimer:Start(-delay)
	elseif self:IsDifficulty("heroic10") then
		timerSpecial:Start(43)
		self.vb.famCounter = 1
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 16524, "Shade of Aran", wipe)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 305324 then
		warnFrostbite:Show()
	elseif args:IsSpellID(305336, 305337) and self:AntiSpam(1, "infernal") then
		warnInfernal:Show()
	elseif args:IsSpellID(30004) then
		warningFlameCast:Show()
		timerFlameCast:Start()
		timerSpecial:Start()
	elseif args:IsSpellID(29973) then
		warningArcaneCast:Show()
		timerArcaneExplosion:Start()
		specWarnArcane:Show()
		timerSpecial:Start()
	elseif args:IsSpellID(29969) then
		warningBlizzard:Show()
		timerBlizzadCast:Show()
		timerBlizzad:Schedule(3.7)
		timerSpecial:Start()
	elseif args:IsSpellID(305338) then
		specWarnDontMove:Show()
		timerSpecial:Start(43)
	elseif args:IsSpellID(305329) then
		specWarnWinter:Show()
		timerSpecial:Start(43)
	elseif args:IsSpellID(305326) then
		if args.destName == UnitName("player") then
			specWarnFreeze:Show()
		end

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(29991) then
		warningChains:Show(args.destName)
		timerChains:Start(args.destName)
	elseif args:IsSpellID(29946, 305330) then
		timerFlame:Start()
		if args:IsPlayer() then
			specWarnDontMove:Show()
		end
	elseif args:IsSpellID(305328) then
		timerFreeze:Start(args.destName)
		warnFreeze:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(29991) then
		timerChains:Cancel(args.destName)
	elseif args:IsSpellID(305328) then
		timerFreeze:Cancel(args.destName)
	end
end

do
	local elementalIcon = {}
	local currentIcon = 1
	local iconsSet = 0
	local function resetElementalIconState()
		table.wipe(elementalIcon)
		currentIcon = 1
		iconsSet = 0
	end

	local lastElemental = 0
	function mod:SPELL_SUMMON(args)
		if args:IsSpellID(29962, 37051, 37052, 37053) then
			if time() - lastElemental > 5 then
				warningElementals:Show()
				timerElementals:Show()
				lastElemental = time()
				if self.Options.ElementalIcons then
					resetElementalIconState()
				end
			end
			if self.Options.ElementalIcons then
				elementalIcon[args.destGUID] = currentIcon
				currentIcon = currentIcon + 1
			end
		end
	end

	mod:RegisterOnUpdateHandler(function(self)
		if self.Options.ElementalIcons and (DBM:GetRaidRank() > 0 and (iconsSet ~= 4)) then
			for i = 1, GetNumRaidMembers() do
				local uId = "raid" .. i .. "target"
				local guid = UnitGUID(uId)
				if guid then
					if beastIcon[guid] then
						SetRaidTarget(uId, elementalIcon[guid])
						iconsSet = iconsSet + 1
						elementalIcon[guid] = nil
					end
				end
			end
		end
	end, 1)
end

do
	local lastBlizzard = 0
	function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
		if spellId == 29951 and destGUID == UnitGUID("player") and GetTime() - lastBlizzard > 2 then
			specWarnBlizzard:Show()
			lastBlizzard = GetTime()
		end
	end
end

function mod:UNIT_DIED(args)
	if args.destName == L.Familliar then
		if self.vb.famCounter == 3 then
			timerSpecial:Start(43)
			self.vb.famCounter = 1
		else
			self.vb.famCounter = self.vb.famCounter + 1
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Netherspite.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Netherspite", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(15689)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 38523 305407",
	"SPELL_AURA_APPLIED 305402 305403 305404 305408 305409 305413 305415 305418",
	"SPELL_CAST_SUCCESS 37014 37063",
	"SPELL_PERIODIC_DAMAGE 30533",
	"SPELL_DAMAGE 28865",
	"SPELL_SUMMON 37063",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warningPortalSoon = mod:NewAnnounce("DBM_NS_WARN_PORTAL_SOON", 2, "Interface\\Icons\\Spell_Arcane_PortalIronForge")
local warningBanishSoon = mod:NewAnnounce("DBM_NS_WARN_BANISH_SOON", 2, "Interface\\Icons\\Spell_Shadow_Cripple")
local warningPortal     = mod:NewAnnounce("warningPortal", 3, "Interface\\Icons\\Spell_Arcane_PortalIronForge")
local warningBanish     = mod:NewAnnounce("warningBanish", 3, "Interface\\Icons\\Spell_Shadow_Cripple")
local warningBreathCast = mod:NewCastAnnounce(38523, 2)
local warningVoid       = mod:NewSpellAnnounce(30533, 3)

local specWarnVoid 		= mod:NewSpecialWarningMove(30533, nil, nil, 2, 4, 2)

local timerPortalPhase 	= mod:NewTimer(60, "timerPortalPhase", "Interface\\Icons\\Spell_Arcane_PortalIronForge")
local timerBanishPhase 	= mod:NewTimer(30, "timerBanishPhase", "Interface\\Icons\\Spell_Shadow_Cripple")
local timerBreathCast  	= mod:NewCastTimer(2.5, 38523)

local timerGates       	= mod:NewTimer(13, "TimerGates", 305400)
local timerGhostPhase  	= mod:NewTimer(75, "TimerGhostPhase", 305408)
local timerRepentance  	= mod:NewTimer(30, "TimerRepentance", 305408)
local timerPortals     	= mod:NewTimer(15, "TimerPortals", 33404)
local timerNormalPhase 	= mod:NewTimer(60, "TimerNormalPhase", 23684)
local timerNextVoid		= mod:NewTimer(15, "TimerNextVoid", 37063)
local specWarnGates    	= mod:NewSpecialWarningYou(305403)
local warnGates        	= mod:NewTargetAnnounce(305403, 3)
local timerBreatheCD   	= mod:NewCDTimer(13, 305407)

local berserkTimer = mod:NewBerserkTimer(540)

local gatesTargets = {}
mod.vb.breatheCount = 0

local gateWarnings = {
	[305413] = mod:NewYouAnnounce(305413, 2),
	[305415] = mod:NewYouAnnounce(305415, 2),
	[305418] = mod:NewYouAnnounce(305418, 2),
}

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 15689, "Netherspite")
	if self:IsDifficulty("normal10") then
		timerNextVoid:Start()
		berserkTimer:Start()
		timerPortalPhase:Start(60-delay)
		warningBanishSoon:Schedule(55-delay)
	elseif self:IsDifficulty("heroic10") then
		timerGates:Start()
		timerGhostPhase:Start()
	end

end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 15689, "Netherspite", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(38523) then
		warningBreathCast:Show()
		timerBreathCast:Start()
	elseif args:IsSpellID(305407) then
		if self.vb.breatheCount < 4 then
			timerBreatheCD:Show()
			self.vb.breatheCount = self.vb.breatheCount + 1
		else
			self.vb.breatheCount = 0
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(37014, 37063) then
		warningVoid:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if gateWarnings[args.spellId] and args:IsPlayer() then
		gateWarnings[args.spellId]:Show()
	elseif args:IsSpellID(305402, 305403, 305404) then
		if args:IsPlayer() then
			specWarnGates:Show()
		end
		gatesTargets[#gatesTargets + 1] = args.destName
		if #gatesTargets >= 3 then
			warnGates:Show(table.concat(gatesTargets, "<, >"))
			table.wipe(gatesTargets)
		end
	elseif args:IsSpellID(305408, 305409) then

		timerRepentance:Start()
		timerPortals:Start()
		timerNormalPhase:Start()
		timerGates:Schedule(60)
		timerGhostPhase:Schedule(60)
	end
end

local lastVoid = 0
function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if spellId == 30533 and destGUID == UnitGUID("player") and GetTime() - lastVoid > 2 then
		specWarnVoid:Show()
		lastVoid = GetTime()
	end
end

local tick = 0
function mod:SPELL_SUMMON(args)
    if args:IsSpellID(37063) then
        timerNextVoid:Start()
        tick = tick + 1
        if tick >= 3 then
            timerNextVoid:Cancel()
            tick = 0
        end
    end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if spellId == 28865 and destGUID == UnitGUID("player") and self:AntiSpam(3, 1) then
		specWarnVoid:Show()
		specWarnVoid:Play("runaway")
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.DBM_NS_EMOTE_PHASE_2 then
		timerPortalPhase:Cancel()
		warningBanish:Show()
		timerBanishPhase:Start()
		warningPortalSoon:Schedule(26)
	elseif msg == L.DBM_NS_EMOTE_PHASE_1 then
		timerNextVoid:Start()
		timerBanishPhase:Cancel()
		warningPortal:Show()
		timerPortalPhase:Start()
		warningBanishSoon:Schedule(56.5)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Chess.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Chess", addon)
local L		= mod:GetLocalizedStrings()

local playerFactoin = UnitFactionGroup("player")
mod:SetRevision("20261220000000")
if playerFactoin == "Alliance" then
	mod:SetCreatureID(21752)
else
	mod:SetCreatureID(21684)
end

mod:RegisterCombat("combat")
mod:SetWipeTime(600)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 37471 37472",
	"SPELL_AURA_APPLIED 30529",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local timerHeroism			= mod:NewBuffActiveTimer(10, 37471)
local timerBloodlust		= mod:NewBuffActiveTimer(10, 37472)
local timerRecentlyInGame	= mod:NewBuffFadesTimer(10, 30529, nil, nil, nil, 5)
local timerNextCheat		= mod:NewTimer(108, "timerCheat", 39342, nil, nil, 3)

function mod:OnCombatStart(delay)
	timerNextCheat:Start(108-delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 30529 and args:IsPlayer() then
		timerRecentlyInGame:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 37471 then
		timerHeroism:Start()
	elseif args.spellId == 37472 then
		timerBloodlust:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.EchoCheats, 1, true) then
		timerNextCheat:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- PrinceMalchezaar.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Prince", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(15690)
mod:RegisterCombat("combat", 15690)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305425 305443 305447 30852",
	"SPELL_AURA_APPLIED 305433 305434 305435 305429",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_HEALTH"
)

local warningInfernal    = mod:NewSpellAnnounce(37277, 2)
local timerInfernal      = mod:NewCDTimer(45, 37277)
local timerNova          = mod:NewCDTimer(30, 30852)

local warningNovaCast    = mod:NewCastAnnounce(305425, 3)
local timerNovaCD        = mod:NewCDTimer(12, 305425)
local timerFlameCD       = mod:NewCDTimer(30, 305433)
local specWarnFlame      = mod:NewSpecialWarningYou(305433)
local warnFlame          = mod:NewTargetAnnounce(305433, 3)
local timerCurseCD       = mod:NewCDTimer(30, 305435)

local timerIceSpikeCD    = mod:NewCDTimer(10, 305443)

local timerCallofDeadCD  = mod:NewCDTimer(10, 305447)
local warnCallofDead     = mod:NewTargetAnnounce(305447, 3)
local specWarnCallofDead = mod:NewSpecialWarningYou(305447)

local warnNextPhaseSoon  = mod:NewAnnounce("WarnNextPhaseSoon", 1)

local warnPorch          = mod:NewTargetAnnounce(305429, 3)
local yellPorch          = mod:NewYell(305429, nil, nil, nil, "YELL")
local yellPorchFades     = mod:NewShortFadesYell(305429)

local PorchTargets       = {}
mod.vb.flameCount        = 0
DBM.MindControl:Register(mod, 305447)
mod:SetUsedIcons(7, 8)
mod:AddSetIconOption("SetIconOnPorchTargets", 305429, false, false, {7, 8})
mod:AddBoolOption("AnnouncePorch", false)

function mod:OnCombatStart(delay)
	self.vb.flameCount = 0
	self:SetStage(1)
	DBM:FireCustomEvent("DBM_EncounterStart", 15690, "Prince Malchezaar")
	if self:IsDifficulty("normal10") then
		timerInfernal:Start()
		timerNova:Start(35)
	elseif self:IsDifficulty("heroic10") then
		table.wipe(PorchTargets)
		timerCurseCD:Start(20 - delay)
		timerNovaCD:Start()
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 15690, "Prince Malchezaar", wipe)
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self:GetStage() == 1 and (msg == L.DBM_PRINCE_YELL_INF1 or msg == L.DBM_PRINCE_YELL_INF2) then
		warningInfernal:Show()
		timerInfernal:Start()
	elseif self:GetStage() == 2 and msg == L.DBM_PRINCE_YELL_P3 then
		self:SetStage(3)
		warnNextPhaseSoon:Show("3")
		warningInfernal:Show()
		timerInfernal:Start(15)
		timerNova:Start()
	elseif self:GetStage() == 1 and msg == L.DBM_PRINCE_YELL_P2 then
		self:SetStage(2)
		warnNextPhaseSoon:Show("2")
	elseif self:GetStage() == 3 and (msg == L.DBM_PRINCE_YELL_INF1 or msg == L.DBM_PRINCE_YELL_INF2) then
		timerInfernal:Start(17)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305425) then
		warningNovaCast:Show()
		timerNovaCD:Start()
	elseif args:IsSpellID(305443) then
		timerIceSpikeCD:Start()
	elseif args:IsSpellID(305447) then
		timerCallofDeadCD:Start()
		warnCallofDead:Show(args.destName)
		if args:IsPlayer() then
			specWarnCallofDead:Show()
		end
	elseif args:IsSpellID(30852) then
		timerNova:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(305433, 305434) then
		local early = self:GetStage() < 3
		if self:AntiSpam(1, 305433) then
			self.vb.flameCount = self.vb.flameCount + 1
			timerFlameCD:Start(early and (self.vb.flameCount % 4 == 0 and 48 or 36) or 10)
		end
		if early then
			warnFlame:CombinedShow(0.3, args.destName)
		else
			warnFlame:Show(args.destName)
		end
		if args:IsPlayer() then
			specWarnFlame:Show()
		end
	elseif args:IsSpellID(305435) then
		timerCurseCD:Start(self:GetStage() == 2 and 30 or 20)
	elseif args:IsSpellID(305429) then
		if not args.destName or tContains(PorchTargets, args.destName) then return end
		if #PorchTargets == 0 then self:ScheduleMethod(0.1, "SetPorchIcons") end
		PorchTargets[#PorchTargets + 1] = args.destName
		if args:IsPlayer() then
			yellPorch:Yell()
			yellPorchFades:Countdown(spellId)
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) == 15690 then
		local stage = self:GetStage()
		if stage and stage ~= 0 then
			local hp = DBM:GetBossHPByUnitID(uId)
			if self:IsDifficulty("heroic10") then
				if hp then
					if (stage == 1 and hp <= 80) then
						self:SetStage(2)
						warnNextPhaseSoon:Show("2")
						timerFlameCD:Start(20)
						timerCurseCD:Start(20)
					elseif (stage == 2 and hp <= 40) then
						self:SetStage(3)
						warnNextPhaseSoon:Show(L.FlameWorld)
						timerCurseCD:Cancel()
						timerNovaCD:Cancel()
						timerFlameCD:Start(10)
					elseif (stage == 3 and hp <= 30) then
						self:SetStage(4)
						warnNextPhaseSoon:Show(L.IceWorld)
						timerFlameCD:Cancel()
						timerIceSpikeCD:Start()
						timerCurseCD:Start(20)
					elseif (stage == 4 and hp <= 20) then
						self:SetStage(5)
						warnNextPhaseSoon:Show(L.BlackForest)
						timerCurseCD:Cancel()
						timerIceSpikeCD:Cancel()
						timerCallofDeadCD:Start()
					elseif (stage == 5 and hp <= 10) then
						self:SetStage(6)
						warnNextPhaseSoon:Show(L.LastPhase)
						timerCallofDeadCD:Cancel()
						timerFlameCD:Start()
					end
				end
			elseif self:IsDifficulty("normal10") then
				if hp then
					if (stage == 1 and hp <= 60) then
						self:SetStage(2)
					elseif (stage == 2 and hp <= 30) then
						self:SetStage(3)
					end
				end
			end
		elseif stage == 0 then
			self:SetStage(1)
		end
	end
end

function mod:SetPorchIcons()
	table.sort(PorchTargets, function(a, b) return DBM:GetRaidSubgroup(a) < DBM:GetRaidSubgroup(b) end)
	for i, name in ipairs(PorchTargets) do
		if self.Options.AnnouncePorch and IsInRaid() then
			SendChatMessage(L.Porch:format(9 - i, name), DBM:GetRaidRank() > 0 and "RAID_WARNING" or "RAID")
		end
		if self.Options.SetIconOnPorchTargets then self:SetIcon(name, 9 - i, 10) end
	end
	warnPorch:Show(table.concat(PorchTargets, "<, >"))
	table.wipe(PorchTargets)
end
end
loadModule(pack.modId, pack.private)
end

-- Nightbane.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Nightbane", addon)
local L   = mod:GetLocalizedStrings()
local CL  = DBM_COMMON_L

mod:SetRevision("20261220000000")
mod:SetCreatureID(17225)

mod:RegisterCombat("combat", 17225)
mod:SetUsedIcons(6, 7, 8)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_EMOTE"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305375 305377 305386",
	"SPELL_CAST_SUCCESS 305380",
	"SPELL_AURA_APPLIED 305382 305388",
	"SPELL_AURA_REMOVED 305388"
)
local warnPyromancer = mod:NewTargetAnnounce(305382, 3)

local specWarnPyromancer = mod:NewSpecialWarningYou(305382, nil, nil, nil, 1, 3)

local timerGrievingFireCD = mod:NewCDTimer(13, 305375, nil, nil, nil, 2)
local timerPyroCD         = mod:NewCDTimer(90, 305380, nil, nil, nil, 3)
local timerConflCD        = mod:NewCDTimer(30, 305377, nil, nil, nil, 3, nil, CL.TANK_ICON)
local timerNightbane      = mod:NewTimer(29, "timerNightbane", "Interface\\Icons\\Ability_Mount_Undeadhorse", nil, nil, 6)

local pyromancerTargets = {}
mod.vb.alivePyromancers = 0
mod.vb.groundPhase      = 0
mod.vb.conflCount       = 0
mod.vb.isPyroFirst      = true
mod.vb.isStart          = true

DBM.MindControl:Register(mod, 305388, 305389)
mod:AddSetIconOption("SetIconOnPyromancer", 305382, true, true, { 6, 7, 8 })
mod:AddBoolOption("AnnouncePyromancerIcons", true)

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 17225, "Nightbane")
	if mod:IsDifficulty("heroic10") and self.vb.isStart then
		timerGrievingFireCD:Start()
		timerConflCD:Start()
		timerPyroCD:Start()
		table.wipe(pyromancerTargets)
		self.vb.groundPhase = 0
		self.vb.alivePyromancers = 0
		self.vb.conflCount = 0
		self.vb.isPyroFirst = true
		self.vb.isStart = false
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 17225, "Nightbane", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305375) then
		timerGrievingFireCD:Start()
	elseif args:IsSpellID(305377) then

		if self.vb.conflCount <= 1 then
			timerConflCD:Start()
			self.vb.conflCount = self.vb.conflCount + 1
		else
			self.vb.conflCount = 0
		end
	elseif args:IsSpellID(305386) then
		if DBM:UnitDebuff("player", 305382, 305383, 305384, 305385) then
			DBM.MindControl:Disarm(self, 305388, 5)
		end
		table.wipe(pyromancerTargets)
		self.vb.isPyroFirst = true
		self.vb.groundPhase = 0
		self.vb.alivePyromancers = 0
		self.vb.conflCount = 0
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(305380) then
		timerPyroCD:Start()

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(305382) then
		if args:IsPlayer() then
			specWarnPyromancer:Show()
		end
		pyromancerTargets[#pyromancerTargets + 1] = args.destName
		if #pyromancerTargets >= 3 and self.vb.isPyroFirst then
			warnPyromancer:Show(table.concat(pyromancerTargets, "<, >"))
			if self.Options.SetIconOnPyromancer then
				table.sort(pyromancerTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
				local pyroIcons = 8
				for _, v in ipairs(pyromancerTargets) do
					if self.Options.AnnouncePyromancerIcons then
						SendChatMessage(L.PyromancerIconSet:format(pyroIcons, v), "RAID")
					end
					self:SetIcon(v, pyroIcons)
					pyroIcons = pyroIcons - 1
				end
			end
			self.vb.isPyroFirst = false
		end
	elseif args:IsSpellID(305388) then
		self.vb.alivePyromancers = self.vb.alivePyromancers + 1
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(305388) then
		if self.vb.groundPhase == self.vb.alivePyromancers - 1 then
			timerGrievingFireCD:Start(35)
			timerConflCD:Start(54)
		else
			self.vb.groundPhase = self.vb.groundPhase + 1
		end
	end
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	if msg == L.DBM_NB_EMOTE_PULL then
		timerNightbane:Start()
		self.vb.isStart = true
	end
end
end
loadModule(pack.modId, pack.private)
end

-- NamedBeasts.lua
do
local function loadModule(...)
local addon = ...
local mod1	= DBM:NewMod("Shadikith", addon)
mod1:SetCreatureID(16180)
mod1:RegisterCombat("combat")

local mod2	= DBM:NewMod("Hyakiss", addon)
mod2:SetCreatureID(16179)
mod2:RegisterCombat("combat")

local mod3	= DBM:NewMod("Rokad", addon)
mod3:SetCreatureID(16181)
mod3:RegisterCombat("combat")
end
loadModule(pack.modId, pack.private)
end

-- Zluker.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Zluker", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(10055, 100552, 100555)
mod:SetModelID(100551)
mod:RegisterCombat("yell", L.YellZluker)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305535"
)
local timerMagicCD     = mod:NewCDTimer(79, 305535)
local timerCombatStart = mod:NewCombatTimer(42)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellPull or msg:find(L.YellPull) then
		timerCombatStart:Start()
	end
end

function mod:OnCombatStart()
	timerMagicCD:Start(66)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305535) then
		timerMagicCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end
