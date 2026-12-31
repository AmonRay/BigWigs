-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Coliseum", kind = "RAID",
  name = ru and "Колизей Авангарда" or "Crusader's Coliseum",
  mapId = {544},
  zone = ru and {"Испытание крестоносца"} or {"Trial of the Crusader"},
  subTabs = ru and {} or {},
  zonesEN = {"Trial of the Crusader"}, zonesRU = {"Испытание крестоносца"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("NorthrendBeasts")

L:SetGeneralLocalization({
	name = "Northrend Beasts"
})

L:SetWarningLocalization({
	WarningSnobold		= "Snobold Vassal spawned on >%s<"
})

L:SetTimerLocalization({
	TimerNextBoss		= "Next boss",
	TimerEmerge			= "Emerge",
	TimerSubmerge		= "Submerge"
})

L:SetOptionLocalization({
	WarningSnobold		= "Show warning for Snobold Vassal spawns",
	PingCharge			= "Ping the minimap when Icehowl is about to charge you",
	ClearIconsOnIceHowl	= "Clear all icons before charge",
	TimerNextBoss		= "Show timer for next boss spawn",
	TimerEmerge			= "Show timer for emerge",
	TimerSubmerge		= "Show timer for submerge",
	IcehowlArrow		= "Show DBM arrow when Icehowl is about to charge near you"
})

L:SetMiscLocalization({
	Charge				= "^%%s glares at (%S+) and lets out",
	CombatStart			= "Hailing from the deepest, darkest caverns of the Storm Peaks, Gormok the Impaler! Battle on, heroes!",
	Phase2				= "Steel yourselves, heroes, for the twin terrors, Acidmaw and Dreadscale, enter the arena!",
	Phase3				= "The air itself freezes with the introduction of our next combatant, Icehowl! Kill or be killed, champions!",
	Gormok				= "Gormok the Impaler",
	Acidmaw				= "Acidmaw",
	Dreadscale			= "Dreadscale",
	Icehowl				= "Icehowl"
})

L = DBM:GetModLocalization("Jaraxxus")

L:SetGeneralLocalization({
	name = "Lord Jaraxxus"
})

L:SetOptionLocalization({
	IncinerateShieldFrame	= "Show boss health with a health bar for Incinerate Flesh"
})

L:SetMiscLocalization({
	Pull20 = "A-HA! Done it! Behold the absolute power of Wilfred Fizzlebang, master summoner! You are bound to ME, demon!",
	IncinerateTarget		= "Incinerate Flesh: %s",
	FirstPull				= "Grand Warlock Wilfred Fizzlebang will summon forth your next challenge. Stand by for his entry."
})

L = DBM:GetModLocalization("Champions")

local champions = "Faction Champions"
if UnitFactionGroup("player") == "Alliance" then
	champions = "Horde Champions"
elseif UnitFactionGroup("player") == "Horde" then
	champions = "Alliance Champions"
end

L:SetGeneralLocalization({
	name = champions
})

L:SetMiscLocalization({

	Gorgrim				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:64:64:96|t Gorgrim Shadowcleave",
	Birana				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Birana Stormhoof",
	Erin				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Erin Misthoof",
	Rujkah				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:32:64|t Ruj'kah",
	Ginselle			= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:0:32|t Ginselle Blightslinger",
	Liandra				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Liandra Suncaller",
	Malithas			= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Malithas Brightblade",
	Caiphus				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Caiphus the Stern",
	Vivienne			= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Vivienne Blackwhisper",
	Mazdinah			= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:0:32|t Maz'dinah",
	Thrakgar			= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Thrakgar",
	Broln				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Broln Stouthorn",
	Harkzog				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:32:64|t Harkzog",
	Narrhok				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:0:32|t Narrhok Steelbreaker",

	Tyrius				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:64:64:96|t Tyrius Duskblade",
	Kavina				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Kavina Grovesong",
	Melador				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Melador Valestrider",
	Alyssia             = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:32:64|t Alyssia Moonstalker",
	Noozle				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:0:32|t Noozle Whizzlestick",
	Baelnor				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Baelnor Lightbearer",
	Velanaa				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Velanaa",
	Anthar				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Anthar Forgemender",
	Brienna				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Brienna Nightfell",
	Irieth				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:0:32|t Irieth Shadowstep",
	Saamul				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Saamul",
	Shaabad				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Shaabad",
	Serissa				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:32:64|t Serissa Grimdabbler",
	Shocuul				= "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:0:32|t Shocuul",

	AllianceVictory    = "GLORY TO THE ALLIANCE!",
	HordeVictory       = "That was just a taste of what the future brings. FOR THE HORDE!"

})

L = DBM:GetModLocalization("The Twin Val'kyr")

L:SetGeneralLocalization({
	name = "Val'kyr Twins"
})

L:SetTimerLocalization({
	TimerSpecialSpell	= "Next special ability",
	TimerAnubRoleplay	= "Floor breaks in"
})

L:SetWarningLocalization({
	WarnSpecialSpellSoon		= "Special ability soon",
	SpecWarnSpecial				= "Change color",
	SpecWarnSwitchTarget		= "Switch target",
	SpecWarnKickNow				= "Interrupt now",
	WarningTouchDebuff			= "Debuff on >%s<",
	WarningPoweroftheTwins2		= "Power of the Twins - More healing on >%s<"
})

L:SetMiscLocalization({

	Fjola		= "Fjola Lightbane",
	Eydis		= "Eydis Darkbane",
	AnubRP		= "A mighty blow has been dealt to the Lich King! You have proven yourselves as able bodied champions of the Argent Crusade. Together we will strike against Icecrown Citadel and destroy what remains of the Scourge! There is no challenge that we cannot face united!"
})

L:SetOptionLocalization({
	TimerSpecialSpell			= "Show timer for next special ability",
	TimerAnubRoleplay			= "Show roleplay timer for Lich King breaking the floor",
	WarnSpecialSpellSoon		= "Show pre-warning for next special ability",
	SpecWarnSpecial				= "Show special warning when you have to change color",
	SpecWarnSwitchTarget		= "Show special warning when the other Twin is casting",
	SpecWarnKickNow				= "Show special warning when you have to interrupt",
	SpecialWarnOnDebuff			= "Show change color special warning when touch debuffed (to switch debuff)",
	SetIconOnDebuffTarget		= "Set icons on Touch of Light/Darkness debuff targets (heroic)",
	WarningTouchDebuff			= "Announce Touch of Light/Darkness debuff targets",
	WarningPoweroftheTwins2		= "Announce Power of the Twins targets"
})

L = DBM:GetModLocalization("Anub'arak_Coliseum")

L:SetGeneralLocalization({
	name 					= "Anub'arak"
})

L:SetTimerLocalization({
	TimerEmerge				= "Emerge",
	TimerSubmerge			= "Submerge",
	timerAdds				= "New adds"
})

L:SetWarningLocalization({
	WarnEmerge				= "Anub'arak emerges",
	WarnEmergeSoon			= "Emerge in 10 seconds",
	WarnSubmerge			= "Anub'arak submerges",
	WarnSubmergeSoon		= "Submerge in 10 seconds",
	warnAdds				= "New adds"
})

L:SetMiscLocalization({

	Emerge				= "emerges from the ground!",
	Burrow				= "burrows into the ground!",
	YellBurrow			= "Auum na-l ak-k-k-k, isshhh. Rise, minions. Devour...",
	PcoldIconSet		= "PCold icon {rt%d} set on %s",
	PcoldIconRemoved	= "PCold icon removed from %s"
})

L:SetOptionLocalization({
	WarnEmerge					= "Show warning for emerge",
	WarnEmergeSoon				= "Show pre-warning for emerge",
	WarnSubmerge				= "Show warning for submerge",
	WarnSubmergeSoon			= "Show pre-warning for submerge",
	warnAdds					= "Announce new adds",
	timerAdds					= "Show timer for new adds",
	TimerEmerge					= "Show timer for emerge",
	TimerSubmerge				= "Show timer for submerge",
	AnnouncePColdIcons			= "Announce icons for $spell:66013 targets to raid chat (requires raid leader)",
	AnnouncePColdIconsRemoved	= "Announce when icons are removed for $spell:66013 (requires raid leader)",
	RemoveHealthBuffsInP3		= "Remove HP buffs at start of Phase 3"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("NorthrendBeasts")

L:SetGeneralLocalization({
	name = "Чудовища Нордскола"
})

L:SetWarningLocalization({
	WarningSnobold = "Призыв снобольда-вассала на >%s<",
})

L:SetTimerLocalization({
	TimerNextBoss = "Прибытие следующего босса",
	TimerEmerge   = "Появление",
	TimerSubmerge = "Зарывание"
})

L:SetOptionLocalization({
	WarningSnobold      = "Предупреждение о призыве Снобольда-вассала",
	PingCharge          = "Показать на миникарте место, куда попадает Ледяной Рев, если он избрал вас целью",
	ClearIconsOnIceHowl = "Снимать все иконки перед Топотом",
	TimerNextBoss       = "Отсчет времени до появления следующего противника",
	TimerEmerge         = "Отсчет времени до появления",
	TimerSubmerge       = "Отсчет времени до зарывания",
	IcehowlArrow        = "Показывать стрелку, когда Ледяной Рев готовится сделать рывок на цель рядом с вами"
})

L:SetMiscLocalization({
	Charge      = "^%%s глядит на (%S+) и испускает гортанный вой!",
	CombatStart = "Из самых глубоких и темных пещер Грозовой Гряды был призван Гормок Пронзающий Бивень! В бой, герои!",
	Phase2      = "Приготовьтесь к схватке с близнецами-чудовищами, Кислотной Утробой и Жуткой Чешуей!",
	Phase3      =
	"В воздухе повеяло ледяным дыханием следующего бойца: на арену выходит Ледяной Рев! Сражайтесь или погибните, чемпионы!",
	Gormok      = "Гормок Пронзающий Бивень",
	Acidmaw     = "Кислотная Утроба",
	Dreadscale  = "Жуткая Чешуя",
	Icehowl     = "Ледяной Рев"
})

L = DBM:GetModLocalization("Jaraxxus")

L:SetGeneralLocalization({
	name = "Лорд Джараксус"
})

L:SetOptionLocalization({
	IncinerateShieldFrame = "Показать здоровье босса с индикатором здоровья для Испепеления плоти"
})

L:SetMiscLocalization({
	IncinerateTarget = "Испепеление плоти: %s",
	FirstPull        = "Сейчас великий чернокнижник Вилфред Непопамс призовет вашего нового противника. Готовьтесь к бою!",
	Pull20           = "АГА! Получилось! Трепещи перед всевластным Вилфредом Непопамсом, мастером призыва! Ты покорен мне, демон!"
})

L = DBM:GetModLocalization("Champions")

L:SetGeneralLocalization({
	name = "Чемпионы фракций"
})

L:SetMiscLocalization({

	Gorgrim         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:64:64:96|t Горгрим Темный Раскол",
	Birana          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Бирана Штормовое Копыто",
	Erin            = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Эрин Мглистое Копыто",
	Rujkah          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:32:64|t Руж'ка",
	Ginselle        =
	"|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:0:32|t Гинзелль Отразительница Гнили",
	Liandra         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Лиандра Зовущая Солнце",
	Malithas        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Малитас Сияющий Клинок",
	Caiphus         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Каифа Неумолимый",
	Vivienne        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Вивьен Шепот Тьмы",
	Mazdinah        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:0:32|t Маз'дина",
	Thrakgar        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Тракгар",
	Broln           = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Бролн Крепкий Рог",
	Harkzog         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:32:64|t Харкзог",
	Narrhok         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:0:32|t Наррок Крушитель Стали",

	Tyrius          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:64:64:96|t Тирий Клинок Сумерек",
	Kavina          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Кавина Песня Рощи",
	Melador         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Меладор Дальний Гонец",
	Alyssia         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:32:64|t Алисса Лунопард",
	Noozle          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:0:32|t Нуззл Чудодей",
	Baelnor         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Бельнор Светоносный",
	Velanaa         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Веланаа",
	Anthar          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Антар Очистительный Горн",
	Brienna         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Бриенна Приход Ночи",
	Irieth          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:0:32|t Ириэт Шаг Сквозь Тень",
	Saamul          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Саамул",
	Shaabad         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Шаабад",
	Serissa         =
	"|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:32:64|t Серисса Мрачная Кропильщица",
	Shocuul         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:0:32|t Шокул",

	AllianceVictory = "СЛАВА АЛЬЯНСУ!",
	HordeVictory    = "Это было лишь пробой того, что ждет нас в будущем! ЗА ОРДУ!"

})

L = DBM:GetModLocalization("The Twin Val'kyr")

L:SetGeneralLocalization({
	name = "Валь'киры-близнецы"
})

L:SetTimerLocalization({
	TimerSpecialSpell = "Следующая спец-способность",
	TimerAnubRoleplay = "Представление перед падением"
})

L:SetWarningLocalization({
	WarnSpecialSpellSoon    = "Скоро спец-способность",
	SpecWarnSpecial         = "Смена цвета",
	SpecWarnSwitchTarget    = "Смена цели",
	SpecWarnKickNow         = "Прерывание",
	WarningTouchDebuff      = "Отрицательный эффект на |3-5(>%s<)",
	WarningPoweroftheTwins2 = "Сила близнецов - больше исцеления на |3-3(>%s<)",
})

L:SetMiscLocalization({

	Fjola  = "Фьола Погибель Света",
	Eydis  = "Эйдис Погибель Тьмы",
	AnubRP =
	"Король-лич понес тяжелую потерю! Вы проявили себя как бесстрашные герои Серебряного Авангарда! Мы вместе нанесем удар по Цитадели Ледяной Короны и разнесем в клочья остатки Плети! Нет такого испытания, которое мы бы не могли пройти сообща!"
})

L:SetOptionLocalization({
	TimerSpecialSpell       = "Отсчет времени до перезарядки спец-способности",
	TimerAnubRoleplay       = "Таймер представления перед падением (после победы)",
	WarnSpecialSpellSoon    = "Предупреждение о следующуюей спец-способность",
	SpecWarnSpecial         = "Спец-предупреждение для смены цветов",
	SpecWarnSwitchTarget    = "Спец-предупреждение для других, когда босс читает заклинание",
	SpecWarnKickNow         = "Спец-предупреждение, когда вы должы прервать заклинание",
	SpecialWarnOnDebuff     = "Спец-предупреждение, когда отрицательный эффект",
	SetIconOnDebuffTarget   = "Установить метку на получившего отрицательный эффект (героический режим)",
	WarningTouchDebuff      = "Объявлять цели, получившие отрицательный эффект",
	WarningPoweroftheTwins2 = "Объявлять цель под воздействем Силы близнецов",
})

L = DBM:GetModLocalization("Anub'arak_Coliseum")

L:SetGeneralLocalization({
	name = "Ануб'арак"
})

L:SetTimerLocalization({
	TimerEmerge   = "Появление через",
	TimerSubmerge = "Зарывание через",
	timerAdds     = "Призыв помощников через"
})

L:SetWarningLocalization({
	WarnEmerge       = "Ануб'арак появляется",
	WarnEmergeSoon   = "Появление через 10 сек",
	WarnSubmerge     = "Ануб'арак зарывается",
	WarnSubmergeSoon = "Зарывание через 10 сек",
	warnAdds         = "Новые помощники"
})

L:SetMiscLocalization({

	Emerge           = "вылезает на поверхность!",
	Burrow           = "зарывается в землю!",
	YellBurrow       = "Ауум на-л ак-к-к-к, ишшш. Вставайте, слуги мои. Время пожирать...",
	PcoldIconSet     = "Метка холода {rt%d} установлена на: %s",
	PcoldIconRemoved = "Метка холода снята с: %s"
})

L:SetOptionLocalization({
	WarnEmerge                = "Предупреждение о появлении",
	WarnEmergeSoon            = "Предупреждать заранее о появлении",
	WarnSubmerge              = "Предупреждение о зарывании",
	WarnSubmergeSoon          = "Предупреждать заранее о зарывании",
	warnAdds                  = "Предупреждение о призыве помощников",
	timerAdds                 = "Отсчет времени до призыва помощников",
	TimerEmerge               = "Отсчет времени до появления",
	TimerSubmerge             = "Отсчет времени до зарывания",
	AnnouncePColdIcons        =
	"Объявлять метки целей заклинания $spell:68510 в рейд-чат (требуются права лидера или помощника)",
	AnnouncePColdIconsRemoved =
	"Объявлять также о снятии меток с целей заклинания $spell:68510 (требуется предыдущая опция)",
	RemoveHealthBuffsInP3     = "Удалять усиления здоровья в начале фазы 3"
})
end
loadModule(pack.modId, pack.private)
end

-- NorthrendBeasts.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("NorthrendBeasts", addon)
local L = mod:GetLocalizedStrings()

local CL = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(34796, 35144, 34799, 34797)
mod:SetMinCombatTime(30)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)
mod:SetBossHPInfoToHighest()

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 66689 67650 67651 67652 66313 66330 67647 67648 67649 66794 67644 67645 67646 66821 66818 66901 67615 67616 67617 66902 67627 67628 67629",
	"SPELL_CAST_SUCCESS 67641 66883 67642 67643 66824 67612 67613 67614 66879 67624 67625 67626",
	"SPELL_AURA_APPLIED 67477 66331 67478 67479 67657 66759 67658 67659 66823 67618 67619 67620 66869 66758 66636 68335 66407 66408",
	"SPELL_AURA_APPLIED_DOSE 67477 66331 67478 67479 66636",
	"SPELL_AURA_REMOVED 66869",
	"SPELL_DAMAGE 66320 67472 67473 67475 66317 66881 67638 67639 67640",
	"SPELL_MISSED 66320 67472 67473 67475 66317 66881 67638 67639 67640",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_DIED"
)

local warnImpaleOn			= mod:NewStackAnnounce(66331, 2, nil, "Tank|Healer")
local warnFireBomb			= mod:NewSpellAnnounce(66317, 3, nil, false)
local warnBreath			= mod:NewSpellAnnounce(66689, 2)
local warnRage				= mod:NewSpellAnnounce(67657, 3)
local warnSlimePool			= mod:NewSpellAnnounce(66883, 2, nil, "Melee")
local warnToxin				= mod:NewTargetAnnounce(66823, 3)
local warnBile				= mod:NewTargetAnnounce(66869, 3)
local WarningSnobold		= mod:NewAnnounce("WarningSnobold", 4)
local warnEnrageWorm		= mod:NewSpellAnnounce(68335, 3)
local warnCharge			= mod:NewTargetNoFilterAnnounce(52311, 4)

local specWarnImpale3		= mod:NewSpecialWarningStack(66331, nil, 3, nil, nil, 1, 6)
local specWarnAnger3		= mod:NewSpecialWarningStack(66636, "Tank|Healer", 3, nil, nil, 1, 6)
local specWarnGTFO			= mod:NewSpecialWarningGTFO(66317, nil, nil, nil, 1, 2)
local specWarnToxin			= mod:NewSpecialWarningMoveTo(66823, nil, nil, nil, 1, 2)
local specWarnBile			= mod:NewSpecialWarningYou(66869, nil, nil, nil, 1, 2)
local specWarnSilence		= mod:NewSpecialWarningSpell(66330, "SpellCaster", nil, nil, 1, 2)
local specWarnCharge		= mod:NewSpecialWarningRun(52311, nil, nil, nil, 4, 2)
local specWarnChargeNear	= mod:NewSpecialWarningClose(52311, nil, nil, nil, 3, 2)
local specWarnFrothingRage	= mod:NewSpecialWarningDispel(66759, "RemoveEnrage", nil, nil, 1, 2)

local enrageTimer			= mod:NewBerserkTimer(223)
local timerCombatStart		= mod:NewCombatTimer(16.5)
local timerNextBoss			= mod:NewTimer(190, "TimerNextBoss", 2457, nil, nil, 1)
local timerSubmerge			= mod:NewTimer(45, "TimerSubmerge", "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp", nil, nil, 6)
local timerEmerge			= mod:NewTimer(10, "TimerEmerge", "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp", nil, nil, 6)

local timerBreath			= mod:NewCastTimer(5, 66689, nil, nil, nil, 3)
local timerNextStomp		= mod:NewNextTimer(13.5, 66330, nil, nil, nil, 2, nil, CL.INTERRUPT_ICON, nil, mod:IsSpellCaster() and 3 or nil, 3)
local timerNextImpale		= mod:NewNextTimer(10, 66331, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerRisingAnger      = mod:NewNextTimer(20.5, 66636, nil, nil, nil, 1)
local timerStaggeredDaze	= mod:NewBuffActiveTimer(15, 66758, nil, nil, nil, 5, nil, CL.DAMAGE_ICON)
local timerNextCrash		= mod:NewCDTimer(51, 66683, nil, nil, nil, 2, nil, CL.MYTHIC_ICON)
local timerSweepCD			= mod:NewCDTimer(21, 66794, nil, "Melee", nil, 3)
local timerSlimePoolCD		= mod:NewCDTimer(12, 66883, nil, "Melee", nil, 3)
local timerAcidicSpewCD		= mod:NewCDTimer(21, 66819, nil, "Tank", 2, 5, nil, CL.TANK_ICON)
local timerMoltenSpewCD		= mod:NewCDTimer(21, 66820, nil, "Tank", 2, 5, nil, CL.TANK_ICON)
local timerParalyticSprayCD	= mod:NewCDTimer(21, 66901, nil, nil, nil, 3)
local timerBurningSprayCD	= mod:NewCDTimer(21, 66902, nil, nil, nil, 3)
local timerParalyticBiteCD	= mod:NewCDTimer(25, 66824, nil, "Melee", nil, 3)
local timerBurningBiteCD	= mod:NewCDTimer(15, 66879, nil, "Melee", nil, 3)

mod:AddSetIconOption("SetIconOnChargeTarget", 52311, true, 0, {8})
mod:AddSetIconOption("SetIconOnBileTarget", 66869, false, 0, {1, 2, 3, 4, 5, 6, 7, 8})
mod:AddBoolOption("ClearIconsOnIceHowl", true)
mod:AddRangeFrameOption("10")
mod:AddBoolOption("IcehowlArrow")

mod:GroupSpells(66902, 66869)
mod:GroupSpells(66901, 66823)

local bileName = DBM:GetSpellInfo(66869)
local phases = {}
mod.vb.burnIcon = 1
mod.vb.DreadscaleActive = true
mod.vb.DreadscaleDead = false
mod.vb.AcidmawDead = false

local specWarnHeadCrack = mod:NewSpecialWarningYou(66407, nil, nil, nil, 1, 2)
local specWarnBatter = mod:NewSpecialWarningYou(66408, nil, nil, nil, 1, 2)

local function updateHealthFrame(phase)
	if phases[phase] then
		return
	end
	phases[phase] = true
	mod.vb.phase = phase
	if phase == 1 then
		DBM.BossHealth:Clear()
		DBM.BossHealth:AddBoss(34796, L.Gormok)
	elseif phase == 2 then
		DBM.BossHealth:AddBoss(35144, L.Acidmaw)
		DBM.BossHealth:AddBoss(34799, L.Dreadscale)
	elseif phase == 3 then
		DBM.BossHealth:AddBoss(34797, L.Icehowl)
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 34796, "The Beasts of Northrend")
	table.wipe(phases)
	self.vb.burnIcon = 8
	self.vb.DreadscaleActive = true
	self.vb.DreadscaleDead = false
	self.vb.AcidmawDead = false
	self:SetStage(1)
	specWarnSilence:Schedule(14-delay)
	specWarnSilence:ScheduleVoice(14-delay, "silencesoon")
	if self:IsHeroic() then
		timerNextBoss:Start(152-delay)
		timerNextBoss:Schedule(147)
		timerRisingAnger:Start(18-delay)
	else
		timerRisingAnger:Start(27-delay)
	end
	timerNextStomp:Start(15-delay)
	updateHealthFrame(1)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 34796, "The Beasts of Northrend", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:WormsEmerge()
	timerSubmerge:Show()
	if not self.vb.AcidmawDead then
		if self.vb.DreadscaleActive then
			timerSweepCD:Start(22)
			timerParalyticSprayCD:Start(18)
		else
			timerSlimePoolCD:Start(14)
			timerParalyticBiteCD:Start(5)
			timerAcidicSpewCD:Start(10)
		end
	end
	if not self.vb.DreadscaleDead then
		if self.vb.DreadscaleActive then
			timerSlimePoolCD:Start(15)
			timerMoltenSpewCD:Start(26)
			timerBurningBiteCD:Start(5)
		else
			timerSweepCD:Start(16)
			timerBurningSprayCD:Start(17)
		end
	end
	self:ScheduleMethod(45, "WormsSubmerge")
end

function mod:WormsSubmerge()
	timerEmerge:Show()
	timerSweepCD:Cancel()
	timerSlimePoolCD:Cancel()
	timerMoltenSpewCD:Cancel()
	timerParalyticSprayCD:Cancel()
	timerBurningBiteCD:Cancel()
	timerAcidicSpewCD:Cancel()
	timerBurningSprayCD:Cancel()
	timerParalyticBiteCD:Cancel()
	self.vb.DreadscaleActive = not self.vb.DreadscaleActive
	self:ScheduleMethod(6, "WormsEmerge")
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if args:IsSpellID(66689, 67650, 67651, 67652) then
		timerBreath:Start()
		warnBreath:Show()
	elseif spellId == 66313 then
		warnFireBomb:Show()
	elseif args:IsSpellID(66330, 67647, 67648, 67649) then
		timerNextStomp:Start()
		specWarnSilence:Schedule(19)
		specWarnSilence:ScheduleVoice(19, "silencesoon")
	elseif args:IsSpellID(66794, 67644, 67645, 67646) then
		timerSweepCD:Start()
	elseif spellId == 66821 then
		timerMoltenSpewCD:Start()
	elseif spellId == 66818 then
		timerAcidicSpewCD:Start()
	elseif args:IsSpellID(66901, 67615, 67616, 67617) then
		timerParalyticSprayCD:Start()
	elseif args:IsSpellID(66902, 67627, 67628, 67629) then
		self.vb.burnIcon = 1
		timerBurningSprayCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(67641, 66883, 67642, 67643) then
		warnSlimePool:Show()
		timerSlimePoolCD:Show()
	elseif args:IsSpellID(66824, 67612, 67613, 67614) then
		timerParalyticBiteCD:Start()
	elseif args:IsSpellID(66879, 67624, 67625, 67626) then
		timerBurningBiteCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 66407 and args:IsPlayer() then
		specWarnHeadCrack:Show()
		specWarnHeadCrack:Play("targetyou")
	elseif args.spellId == 66408 and args:IsPlayer() then
		specWarnBatter:Show()
		specWarnBatter:Play("targetyou")
	end
	local spellId = args.spellId
	if args:IsSpellID(67477, 66331, 67478, 67479) then
		timerNextImpale:Start()
		warnImpaleOn:Show(args.destName, 1)
	elseif args:IsSpellID(67657, 66759, 67658, 67659) then
		warnRage:Show()
		specWarnFrothingRage:Show()
		specWarnFrothingRage:Play("trannow")
	elseif args:IsSpellID(66823, 67618, 67619, 67620) then
		warnToxin:CombinedShow(0.3, args.destName)
		if args:IsPlayer() then
			specWarnToxin:Show(bileName)
			specWarnToxin:Play("targetyou")
		end
	elseif spellId == 66869 then
		warnBile:CombinedShow(0.3, args.destName)
		if args:IsPlayer() then
			specWarnBile:Show()
			specWarnBile:Play("targetyou")
		end
		if self.Options.SetIconOnBileTarget and self.vb.burnIcon < 9 then
			self:SetIcon(args.destName, self.vb.burnIcon)
			self.vb.burnIcon = self.vb.burnIcon + 1
		end
	elseif spellId == 66758 then
		timerStaggeredDaze:Start()
	elseif spellId == 66636 then
		WarningSnobold:Show(args.destName)
		timerRisingAnger:Show()
	elseif spellId == 68335 then
		warnEnrageWorm:Show()
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(67477, 66331, 67478, 67479) then
		local amount = args.amount or 1
		timerNextImpale:Start()
		if (amount >= 3) or (amount >= 2 and self:IsHeroic()) then
			if args:IsPlayer() then
				specWarnImpale3:Show(amount)
				specWarnImpale3:Play("stackhigh")
			else
				warnImpaleOn:Show(args.destName, amount)
			end
		end
	elseif args.spellId == 66636 then
		local amount = args.amount or 1
		WarningSnobold:Show()
		if amount <= 3 then
			timerRisingAnger:Show()
		elseif amount >= 3 then
			specWarnAnger3:Show(amount)
			specWarnAnger3:Play("stackhigh")
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 66869 then
		if self.Options.SetIconOnBileTarget then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
	if (spellId == 66320 or spellId == 67472 or spellId == 67473 or spellId == 67475 or spellId == 66317) and destGUID == UnitGUID("player") then
		specWarnGTFO:Show(spellName)
		specWarnGTFO:Play("runaway")
	elseif (spellId == 66881 or spellId == 67638 or spellId == 67639 or spellId == 67640) and destGUID == UnitGUID("player") then
		specWarnGTFO:Show(spellName)
		specWarnGTFO:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
	if (msg:match(L.Charge) or msg:find(L.Charge)) and target then
		target = DBM:GetUnitFullName(target)
		warnCharge:Show(target)
		timerNextCrash:Start(59)
		if self.Options.ClearIconsOnIceHowl then
			self:ClearIcons()
		end
		if target == UnitName("player") then
			specWarnCharge:Show()
			specWarnCharge:Play("justrun")
			if self.Options.PingCharge then
				Minimap:PingLocation()
			end
		else
			local uId = DBM:GetRaidUnitId(target)
			if uId then
				local inRange = CheckInteractDistance(uId, 2)
				local x, y = GetPlayerMapPosition(uId)
				if x == 0 and y == 0 then
					SetMapToCurrentZone()
					x, y = GetPlayerMapPosition(uId)
				end
				if inRange then
					specWarnChargeNear:Show()
					specWarnChargeNear:Play("runaway")
					if self.Options.IcehowlArrow then
						DBM.Arrow:ShowRunAway(x, y, 12, 5)
					end
				end
			end
		end
		if self.Options.SetIconOnChargeTarget then
			self:SetIcon(target, 8, 5)
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.CombatStart or msg:find(L.CombatStart) then
		timerCombatStart:Start()
	elseif msg == L.Phase2 or msg:find(L.Phase2) then
		self:ScheduleMethod(13.5, "WormsEmerge")
		timerCombatStart:Start(11)
		updateHealthFrame(2)
		self:SetStage(2)
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(10)
		end
	elseif msg == L.Phase3 or msg:find(L.Phase3) then
		updateHealthFrame(3)
		self:SetStage(3)
		if self:IsHeroic() then
			enrageTimer:Start()
		end
		self:UnscheduleMethod("WormsSubmerge")
		self:UnscheduleMethod("WormsEmerge")
		timerCombatStart:Start(5)
		timerNextCrash:Start()
		timerNextBoss:Cancel()
		timerSubmerge:Cancel()
		timerEmerge:Cancel()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 34796 then
		specWarnSilence:Cancel()
		specWarnSilence:CancelVoice()
		timerNextStomp:Stop()
		timerNextImpale:Stop()
		timerRisingAnger:Stop()
		DBM.BossHealth:RemoveBoss(cid)
	elseif cid == 35144 then
		self.vb.AcidmawDead = true
		timerParalyticSprayCD:Cancel()
		timerParalyticBiteCD:Cancel()
		timerAcidicSpewCD:Cancel()
		if self.vb.DreadscaleActive then
			timerSweepCD:Cancel()
		else
			timerSlimePoolCD:Cancel()
		end
		if self.vb.DreadscaleDead then
			timerNextBoss:Cancel()
			DBM.BossHealth:RemoveBoss(35144)
			DBM.BossHealth:RemoveBoss(34799)
		end
	elseif cid == 34799 then
		self.vb.DreadscaleDead = true
		timerBurningSprayCD:Cancel()
		timerBurningBiteCD:Cancel()
		timerMoltenSpewCD:Cancel()
		if self.vb.DreadscaleActive then
			timerSlimePoolCD:Cancel()
		else
			timerSweepCD:Cancel()
		end
		if self.vb.AcidmawDead then
			timerNextBoss:Cancel()
			DBM.BossHealth:RemoveBoss(35144)
			DBM.BossHealth:RemoveBoss(34799)
		end
	elseif cid == 34797 then
		DBM:EndCombat(self)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Jaraxxus.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Jaraxxus", addon)
local L = mod:GetLocalizedStrings()

local CL  = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(34780)
mod:SetMinCombatTime(30)
mod:SetUsedIcons(7, 8)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 66532 66963 66964 66965",
	"SPELL_CAST_SUCCESS 66228 67106 67107 67108 67901 67902 67903 66258 66269 67898 67899 67900 66197 68123 68124 68125",
	"SPELL_AURA_APPLIED 67051 67050 67049 66237 66197 68123 68124 68125 66334 67905 67906 67907 66532 66963 66964 66965",
	"SPELL_AURA_REMOVED 67051 67050 67049 66237",
	"SPELL_DAMAGE 66877 67070 67071 67072 66496 68716 68717 68718",
	"SPELL_MISSED 66877 67070 67071 67072 66496 68716 68717 68718",
	"SPELL_HEAL",
	"SPELL_PERIODIC_HEAL"
)

local warnPortalSoon            = mod:NewSoonAnnounce(66269, 3)
local warnVolcanoSoon           = mod:NewSoonAnnounce(66258, 3)
local warnFlame                 = mod:NewTargetAnnounce(66197, 4)
local warnFlesh                 = mod:NewTargetNoFilterAnnounce(66237, 4, nil, "Healer")

local specWarnFlame             = mod:NewSpecialWarningRun(66877, nil, nil, 2, 4, 2)
local specWarnFlameGTFO         = mod:NewSpecialWarningMove(66877, nil, nil, 2, 4, 2)
local specWarnFlesh             = mod:NewSpecialWarningYou(66237, nil, nil, nil, 1, 2)
local specWarnKiss              = mod:NewSpecialWarningCast(66334, "SpellCaster", nil, 2, 1, 2)
local specWarnNetherPower       = mod:NewSpecialWarningDispel(67009, "MagicDispeller", nil, nil, 1, 2)
local specWarnFelInferno        = mod:NewSpecialWarningMove(66496, nil, nil, nil, 1, 2)
local SpecWarnFelFireball       = mod:NewSpecialWarningInterrupt(66532, "HasInterrupt", nil, 2, 1, 2)
local SpecWarnFelFireballDispel = mod:NewSpecialWarningDispel(66532, "RemoveMagic", nil, 2, 1, 2)

local timerCombatStart          = mod:NewCombatTimer(20)
local timerFlame                = mod:NewTargetTimer(8, 66197, nil, nil, nil, 3)
local timerFlameCD              = mod:NewCDTimer(30, 66197, nil, nil, nil, 3)
local timerNetherPowerCD        = mod:NewCDTimer(42.5, 67009, nil, "MagicDispeller", nil, 5, nil, CL.MAGIC_ICON)
local timerFlesh                = mod:NewTargetTimer(12, 66237, nil, "Healer", 2, 5, nil, CL.HEALER_ICON)
local timerFleshCD              = mod:NewCDTimer(23, 66237, nil, "Healer", 2, 5, nil, CL.HEALER_ICON)
local timerPortalCD             = mod:NewCDTimer(120, 66269, nil, nil, nil, 1)
local timerVolcanoCD            = mod:NewCDTimer(120, 66258, nil, nil, nil, 1)

local enrageTimer               = mod:NewBerserkTimer(600)

mod:AddSetIconOption("LegionFlameIcon", 66197, true, 0, { 7 })
mod:AddSetIconOption("IncinerateFleshIcon", 66237, true, 0, { 8 })
mod:AddInfoFrameOption(66237, true)
mod:RemoveOption("HealthFrame")
mod:AddBoolOption("IncinerateShieldFrame", false, "misc")

mod.vb.fleshCount = 0
local incinerateFleshTargetName

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 34780, "Lord Jaraxxus")
	if self.Options.IncinerateShieldFrame then
		DBM.BossHealth:Show(L.name)
		DBM.BossHealth:AddBoss(34780, L.name)
	end
	self.vb.fleshCount = 0
	timerPortalCD:Start(22 - delay)
	warnPortalSoon:Schedule(17 - delay)
	timerVolcanoCD:Start(82 - delay)
	warnVolcanoSoon:Schedule(77 - delay)
	timerNetherPowerCD:Start(15 - delay)
	timerFleshCD:Start(14 - delay)
	timerFlameCD:Start(20 - delay)
	enrageTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 34780, "Lord Jaraxxus", wipe)
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
	DBM.BossHealth:Clear()
end

local setIncinerateTarget, clearIncinerateTarget, updateInfoFrame
local diffMaxAbsorb = { heroic25 = 85000, heroic10 = 40000, normal25 = 60000, normal10 = 30000 }
do
	local incinerateTarget
	local healed = 0
	local maxAbsorb = diffMaxAbsorb[DBM:GetCurrentInstanceDifficulty()] or 0

	local twipe = table.wipe
	local lines, sortedLines = {}, {}
	local function addLine(key, value)

		lines[key] = value
		sortedLines[#sortedLines + 1] = key
	end

	local function getShieldHP()
		return math.max(1, math.floor(healed / maxAbsorb * 100))
	end

	function mod:SPELL_HEAL(_, _, _, destGUID, _, _, _, _, _, _, _, absorbed)
		if destGUID == incinerateTarget then
			healed = healed + (absorbed or 0)
		end
	end

	mod.SPELL_PERIODIC_HEAL = mod.SPELL_HEAL

	function setIncinerateTarget(_, target, name)
		incinerateTarget = target
		healed = 0
		DBM.BossHealth:RemoveBoss(getShieldHP)
		DBM.BossHealth:AddBoss(getShieldHP, L.IncinerateTarget:format(name))
	end

	function clearIncinerateTarget(self, name)
		DBM.BossHealth:RemoveBoss(getShieldHP)
		healed = 0
		if self.Options.IncinerateFleshIcon then
			self:RemoveIcon(name)
		end
	end

	updateInfoFrame = function()
		twipe(lines)
		twipe(sortedLines)
		if incinerateFleshTargetName then
			addLine(incinerateFleshTargetName, getShieldHP() .. "%")
		end
		return lines, sortedLines
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(66532, 66963, 66964, 66965) and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		SpecWarnFelFireball:Show(args.sourceName)
		SpecWarnFelFireball:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(66228, 67106, 67107, 67108) then
		specWarnNetherPower:Show(args.sourceName)
		specWarnNetherPower:Play("dispelboss")
		timerNetherPowerCD:Start()
	elseif args:IsSpellID(67901, 67902, 67903, 66258) then
		timerVolcanoCD:Start()
		warnVolcanoSoon:Schedule(110)
	elseif args:IsSpellID(66269, 67898, 67899, 67900) then
		timerPortalCD:Start()
		warnPortalSoon:Schedule(110)
	elseif args:IsSpellID(66197, 68123, 68124, 68125) then
		warnFlame:Show(args.destName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(67051, 67050, 67049, 66237) then
		self.vb.fleshCount = self.vb.fleshCount + 1
		timerFlesh:Start(args.destName)
		timerFleshCD:Start()
		if self.Options.IncinerateFleshIcon then
			self:SetIcon(args.destName, 8, 15)
		end
		if args:IsPlayer() then
			specWarnFlesh:Show()
			specWarnFlesh:Play("targetyou")
		else
			warnFlesh:Show(args.destName)
		end
		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			incinerateFleshTargetName = args.destName
			DBM.InfoFrame:SetHeader(args.spellName)
			DBM.InfoFrame:Show(6, "function", updateInfoFrame, false, true)
		end
		setIncinerateTarget(self, args.destGUID, args.destName)
	elseif args:IsSpellID(66197, 68123, 68124, 68125) then
		timerFlame:Start(args.destName)
		timerFlameCD:Start()
		if args:IsPlayer() then
			specWarnFlame:Show()
			specWarnFlame:Play("runout")
			specWarnFlame:ScheduleVoice(1.5, "keepmove")
		end
		if self.Options.LegionFlameIcon then
			self:SetIcon(args.destName, 7, 8)
		end
	elseif args:IsSpellID(66334, 67905, 67906, 67907) and args:IsPlayer() then
		specWarnKiss:Show()
		specWarnKiss:Play("stopcast")
	elseif args:IsSpellID(66532, 66963, 66964, 66965) then
		SpecWarnFelFireballDispel:Show(args.destName)
		SpecWarnFelFireballDispel:Play("helpdispel")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(67051, 67050, 67049, 66237) then
		self.vb.fleshCount = self.vb.fleshCount - 1
		if self.Options.InfoFrame and self.vb.fleshCount == 0 then
			DBM.InfoFrame:Hide()
		end
		timerFlesh:Stop(args.destName)
		if self.Options.IncinerateFleshIcon then
			self:RemoveIcon(args.destName)
		end
		clearIncinerateTarget(self, args.destName)
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 66877 or spellId == 67070 or spellId == 67071 or spellId == 67072) and destGUID == UnitGUID("player") and
		self:AntiSpam(3, 1) then
		specWarnFlameGTFO:Show()
		specWarnFlameGTFO:Play("runaway")
	elseif (spellId == 66496 or spellId == 68716 or spellId == 68717 or spellId == 68718) and destGUID == UnitGUID("player")
		and self:AntiSpam(3, 1) then
		specWarnFelInferno:Show()
		specWarnFelInferno:Play("runaway")
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.Pull20 or msg:find(L.Pull20) then
		timerCombatStart:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Champions.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Champions", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(34458, 34451, 34459, 34448, 34449, 34445, 34456, 34447, 34441, 34454, 34444, 34455, 34450, 34453, 34461, 34460, 34469, 34467, 34468, 34471, 34465, 34466, 34473, 34472, 34470, 34463, 34474, 34475)

mod:RegisterCombat("combat")
mod:RegisterKill("yell", L.AllianceVictory, L.HordeVictory)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 66017 68753 68754 68755 66020 68758 68757 68756 66115 66009 66008 66613 66007 66011 65793 65790 65816 68145 68146 68147 65820 68141 68139 68140 65947 65932 65931 66063 65983 65980 65544 65543 65545 65542 65860 66086 67974 67975 67976 66178 68759 68760 68761 65960 65961 66207 65880 65869",
	"SPELL_AURA_APPLIED 66010 65802 65801 65809 65927 65929 66054 65859 65857 65871 65878 65877",
	"SPELL_DAMAGE 65817 68142 68143 68144",
	"SPELL_MISSED 65817 68142 68143 68144",
	"UNIT_DIED"
)

if UnitFactionGroup("player") == "Alliance" then

	mod:SetBossHealthInfo(

		34458, L.Gorgrim,
		34451, L.Birana,
		34459, L.Erin,
		34448, L.Rujkah,
		34449, L.Ginselle,
		34445, L.Liandra,
		34456, L.Malithas,
		34447, L.Caiphus,
		34441, L.Vivienne,
		34454, L.Mazdinah,
		34444, L.Thrakgar,
		34455, L.Broln,
		34450, L.Harkzog,
		34453, L.Narrhok
	)
else

	mod:SetBossHealthInfo(

		34461, L.Tyrius,
		34460, L.Kavina,
		34469, L.Melador,
		34467, L.Alyssia,
		34468, L.Noozle,
		34471, L.Baelnor,
		34465, L.Velanaa,
		34466, L.Anthar,
		34473, L.Brienna,
		34472, L.Irieth,
		34470, L.Saamul,
		34463, L.Shaabad,
		34474, L.Serissa,
		34475, L.Shocuul
	)
end

local FACTION_ALLIANCE, FACTION_HORDE = FACTION_ALLIANCE, FACTION_HORDE

local warnChainsofIce		= mod:NewTargetNoFilterAnnounce(66020, 2)
local warnDeathgrip			= mod:NewTargetNoFilterAnnounce(66017, 2)

local warnHandofFreedom		= mod:NewTargetNoFilterAnnounce(66115, 2)
local warnHandofProt		= mod:NewTargetNoFilterAnnounce(66009, 3)
local warnHoJ				= mod:NewTargetNoFilterAnnounce(66613, 1)
local warnRepentance		= mod:NewTargetNoFilterAnnounce(66008, 1)
local warnDivineShield		= mod:NewSpellAnnounce(66010, 3)
local warnAvengingWrath		= mod:NewSpellAnnounce(66011, 3)

local warnIceBlock			= mod:NewSpellAnnounce(65802, 3)
local warnSheep				= mod:NewTargetNoFilterAnnounce(65801, 1, nil, false)
local warnBlink				= mod:NewSpellAnnounce(65793, 3)
local warnCounterspell		= mod:NewTargetNoFilterAnnounce(65790, 1)

local warnHellfire			= mod:NewSpellAnnounce(65816, 4)
local warnFear				= mod:NewTargetNoFilterAnnounce(65809, 1)
local warnDeathCoil			= mod:NewTargetNoFilterAnnounce(65820, 1)

local preWarnBladestorm 	= mod:NewSoonAnnounce(65947, 3)
local warnBladestorm		= mod:NewSpellAnnounce(65947, 4)
local warnCharge			= mod:NewTargetNoFilterAnnounce(65927, 2)
local warnRetaliation		= mod:NewSpellAnnounce(65932, 3)
local warnIntimidatingShout	= mod:NewSpellAnnounce(65931, 1)

local warnHeroism			= mod:NewSpellAnnounce(65983, 3)
local warnBloodlust			= mod:NewSpellAnnounce(65980, 3)
local warnEarthShield		= mod:NewTargetNoFilterAnnounce(66063, 3)
local warnHex				= mod:NewTargetNoFilterAnnounce(66054, 1)

local warnDispersion		= mod:NewSpellAnnounce(65544, 3)
local warnPsychicScream		= mod:NewSpellAnnounce(65543, 1)
local warnPsychicHorror		= mod:NewTargetNoFilterAnnounce(65545, 1)
local warnSilence			= mod:NewTargetNoFilterAnnounce(65542, 1)

local warnBarkskin			= mod:NewSpellAnnounce(65860, 3)
local warnTranquility		= mod:NewSpellAnnounce(66086, 4)
local warnEntanglingRoots	= mod:NewTargetNoFilterAnnounce(65857, 1)
local warnCyclone			= mod:NewTargetNoFilterAnnounce(65859, 1, nil, false)

local warnShadowstep		= mod:NewSpellAnnounce(66178, 2)
local warnBlind				= mod:NewTargetNoFilterAnnounce(65960, 1)
local warnCloakOfShadows	= mod:NewSpellAnnounce(65961, 3)

local warnDeterrence		= mod:NewSpellAnnounce(65871, 3)
local warnWingClip			= mod:NewTargetNoFilterAnnounce(66207, 1)
local warnWyvernSting		= mod:NewTargetNoFilterAnnounce(65878, 1)
local warnFrostTrap			= mod:NewSpellAnnounce(65880, 3)
local warnDisengage			= mod:NewSpellAnnounce(65869, 3)

local specWarnHellfire		= mod:NewSpecialWarningMove(65816, nil, nil, nil, 1, 2)
local specWarnHandofProt	= mod:NewSpecialWarningDispel(66009, "RemoveInvulnerabilities", nil, nil, 1, 2)
local specWarnDivineShield	= mod:NewSpecialWarningDispel(66010, "RemoveInvulnerabilities", nil, nil, 1, 2)
local specWarnIceBlock		= mod:NewSpecialWarningDispel(65802, "RemoveInvulnerabilities", nil, nil, 1, 2)
local specWarnHandofFreedom	= mod:NewSpecialWarningDispel(68758, "MagicDispeller", nil, nil, 1, 2)
local specWarnTranquility 	= mod:NewSpecialWarningInterrupt(66086)
local specWarnEarthShield	= mod:NewSpecialWarningDispel(66063, "MagicDispeller")
local specWarnAvengingWrath = mod:NewSpecialWarningDispel(66011, "MagicDispeller")
local specWarnBloodlust 	= mod:NewSpecialWarningDispel(65980, "MagicDispeller", nil, nil, 1, 2)
local specWarnHeroism 		= mod:NewSpecialWarningDispel(65983, "MagicDispeller", nil, nil, 1, 2)

local timerBladestorm		= mod:NewBuffActiveTimer(8, 65947, nil, nil, nil, 2)
local timerShadowstepCD		= mod:NewCDTimer(30, 66178, nil, nil, nil, 3)
local timerBlindCD			= mod:NewCDTimer(120, 65960)
local timerDeathgripCD		= mod:NewCDTimer(35, 66017, nil, nil, nil, 3)
local timerBladestormCD		= mod:NewCDTimer(90, 65947, nil, nil, nil, 2)
local timerFrostTrapCD		= mod:NewCDTimer(30, 65880)
local timerDisengageCD		= mod:NewCDTimer(30, 65869)
local timerPsychicScreamCD	= mod:NewCDTimer(30, 65543)
local timerBlinkCD			= mod:NewCDTimer(15, 65793)
local timerHoJCD			= mod:NewCDTimer(40, 66613)
local timerRepentanceCD		= mod:NewCDTimer(60, 66008)
local timerHoPCD 			= mod:NewCDTimer(300, 66009)
local timerSilenceCD		= mod:NewCDTimer(45, 65542)
local timerHeroismCD		= mod:NewCDTimer(300, 65983)
local timerBloodlustCD		= mod:NewCDTimer(300, 65980)

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId

	if args:IsSpellID(66017, 68753, 68754, 68755) and args:IsDestTypePlayer() then
		warnDeathgrip:Show(args.destName)
		timerDeathgripCD:Start(self:IsDifficulty("heroic25") and 20 or nil)
	elseif spellId == 66020 and args:IsDestTypePlayer() then
		warnChainsofIce:Show(args.destName)

	elseif args:IsSpellID(68758, 68757, 68756, 66115) and not args:IsDestTypePlayer() then
		warnHandofFreedom:Show(args.destName)
		specWarnHandofFreedom:Show(args.destName)
		specWarnHandofFreedom:Play("dispelboss")
	elseif spellId == 66009 then
		warnHandofProt:Show(args.destName)
		specWarnHandofProt:Show(args.destName)
		specWarnHandofProt:Play("dispelboss")
		timerHoPCD:Start()
	elseif spellId == 66008 then
		warnRepentance:Show(args.destName)
		timerRepentanceCD:Start()
	elseif args:IsSpellID(66613, 66007) then
		warnHoJ:Show(args.destName)
		timerHoJCD:Start()
	elseif spellId == 66011 then
		warnAvengingWrath:Show()
		specWarnAvengingWrath:Show(args.sourceName)

	elseif spellId == 65793 then
		warnBlink:Show()
		timerBlinkCD:Start()
	elseif spellId == 65790 then
		warnCounterspell:Show(args.destName)

	elseif args:IsSpellID(65816, 68145, 68146, 68147) then
		warnHellfire:Show()
	elseif args:IsSpellID(65820, 68141, 68139, 68140) then
		warnDeathCoil:Show(args.destName)

	elseif spellId == 65947 then
		warnBladestorm:Show()
		timerBladestorm:Start()
		timerBladestormCD:Start()
		preWarnBladestorm:Schedule(85)
		elseif spellId == 65932 then
		warnRetaliation:Show()
	elseif spellId == 65931 then
		warnIntimidatingShout:Show()

	elseif spellId == 66063 then
		warnEarthShield:Show(args.destName)
		specWarnEarthShield:Show(args.destName)
	elseif spellId == 65983 then
		warnHeroism:Show()
		specWarnHeroism:Show(FACTION_ALLIANCE)
		specWarnHeroism:Play("dispelboss")
		timerHeroismCD:Start()
	elseif spellId == 65980 then
		warnBloodlust:Show()
		specWarnBloodlust:Show(FACTION_HORDE)
		specWarnBloodlust:Play("dispelboss")
		timerBloodlustCD:Start()

	elseif spellId == 65544 then
		warnDispersion:Show()
	elseif spellId == 65543 then
		warnPsychicScream:Show()
		timerPsychicScreamCD:Start()
	elseif spellId == 65545 then
		warnPsychicHorror:Show(args.destName)
	elseif spellId == 65542 then
		warnSilence:Show(args.destName)
		timerSilenceCD:Start()

	elseif spellId == 65860 then
		warnBarkskin:Show()
	elseif args:IsSpellID(66086, 67974, 67975, 67976) then
		warnTranquility:Show()
		specWarnTranquility:Show(args.sourceName)

	elseif args:IsSpellID(66178, 68759, 68760, 68761) then
		warnShadowstep:Show()
		if self:IsDifficulty("heroic25") then
			timerShadowstepCD:Start(20)
		else
			timerShadowstepCD:Start()
		end
	elseif spellId == 65960 then
		warnBlind:Show(args.destName)
		timerBlindCD:Start()
	elseif spellId == 65961 then
		warnCloakOfShadows:Show()

	elseif spellId == 66207 then
		warnWingClip:Show(args.destName)
	elseif spellId == 65880 then
		warnFrostTrap:Show()
		timerFrostTrapCD:Start()
	elseif spellId == 65869 then
		warnDisengage:Show()
		timerDisengageCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId

	if spellId == 66010 then
		warnDivineShield:Show()
		specWarnDivineShield:Show(args.destName)
		specWarnDivineShield:Play("dispelboss")

	elseif spellId == 65802 then
		warnIceBlock:Show()
		specWarnIceBlock:Show(args.sourceName)
	elseif spellId == 65801 and args:IsDestTypePlayer() then
		warnSheep:Show(args.destName)

	elseif spellId == 65809 then
		warnFear:Show(args.destName)

	elseif args:IsSpellID(65927, 65929) then
		warnCharge:Show(args.destName)

	elseif spellId == 66054 then
		warnHex:Show(args.destName)

	elseif spellId == 65859 and args:IsDestTypePlayer() then
		warnCyclone:Show(args.destName)
	elseif spellId == 65857 then
		warnEntanglingRoots:Show(args.destName)

	elseif spellId == 65871 then
		warnDeterrence:Show()
	elseif args:IsSpellID(65878, 65877) then
		warnWyvernSting:Show(args.destName)
	end
end

function mod:SPELL_DAMAGE(_, sourceName, _, destGUID, _, _, spellId)
	if (spellId == 65817 or spellId ==  68142 or spellId == 68143 or spellId == 68144) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnHellfire:Show(sourceName)
		specWarnHellfire:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 34472 or cid == 34454 then
		timerShadowstepCD:Cancel()
		timerBlindCD:Cancel()
		DBM.BossHealth:RemoveBoss(34472)
		DBM.BossHealth:RemoveBoss(34454)
	elseif cid == 34458 or cid == 34461 then
		timerDeathgripCD:Cancel()
		DBM.BossHealth:RemoveBoss(34458)
		DBM.BossHealth:RemoveBoss(34461)
	elseif cid == 34475 or cid == 34453 then
		timerBladestormCD:Cancel()
		preWarnBladestorm:Cancel()
		DBM.BossHealth:RemoveBoss(34475)
		DBM.BossHealth:RemoveBoss(34453)
	elseif cid == 34460 or cid == 34451 then
		DBM.BossHealth:RemoveBoss(34460)
		DBM.BossHealth:RemoveBoss(34451)
	elseif cid == 34469 or cid == 34459 then
		DBM.BossHealth:RemoveBoss(34469)
		DBM.BossHealth:RemoveBoss(34459)
	elseif cid == 34467 or cid == 34448 then
		timerFrostTrapCD:Cancel()
		timerDisengageCD:Cancel()
		DBM.BossHealth:RemoveBoss(34467)
		DBM.BossHealth:RemoveBoss(34448)
	elseif cid == 34468 or cid == 34449 then
		timerBlinkCD:Cancel()
		DBM.BossHealth:RemoveBoss(34468)
		DBM.BossHealth:RemoveBoss(34449)
	elseif cid == 34465 or cid == 34445 then
		timerHoJCD:Cancel()
		timerHoPCD:Cancel()
		DBM.BossHealth:RemoveBoss(34465)
		DBM.BossHealth:RemoveBoss(34445)
	elseif cid == 34471 or cid == 34456 then
		timerHoJCD:Cancel()
		timerRepentanceCD:Cancel()
		timerHoPCD:Cancel()
		DBM.BossHealth:RemoveBoss(34471)
		DBM.BossHealth:RemoveBoss(34456)
	elseif cid == 34466 or cid == 34447 then
		timerPsychicScreamCD:Cancel()
		DBM.BossHealth:RemoveBoss(34466)
		DBM.BossHealth:RemoveBoss(34447)
	elseif cid == 34473 or cid == 34441 then
		timerPsychicScreamCD:Cancel()
		timerSilenceCD:Cancel()
		DBM.BossHealth:RemoveBoss(34473)
		DBM.BossHealth:RemoveBoss(34441)
	elseif cid == 34463 or cid == 34455 then
		if cid == 34463 then
			timerHeroismCD:Cancel()
		else
			timerBloodlustCD:Cancel()
		end
		DBM.BossHealth:RemoveBoss(34463)
		DBM.BossHealth:RemoveBoss(34455)
	elseif cid == 34470 or cid == 34444 then
		if cid == 34470 then
			timerHeroismCD:Cancel()
		else
			timerBloodlustCD:Cancel()
		end
		DBM.BossHealth:RemoveBoss(34470)
		DBM.BossHealth:RemoveBoss(34444)
	elseif cid == 34474 or cid == 34450 then
		DBM.BossHealth:RemoveBoss(34474)
		DBM.BossHealth:RemoveBoss(34450)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Twins.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("The Twin Val'kyr", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(34497, 34496)
mod:SetMinCombatTime(30)
mod:SetUsedIcons(1, 2, 3, 4)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 66046 67206 67207 67208 66058 67182 67183 67184 65875 67303 67304 67305 65876 67306 67307 67308",
	"SPELL_AURA_APPLIED 65724 67213 67214 67215 65748 67216 67217 67218 65950 67296 67297 67298 66001 67281 67282 67283 67246 65879 65916 67244 67245 67248 67249 67250 65874 67256 67257 67258 65858 67259 67260 67261"
	,
	"SPELL_AURA_REMOVED 65874 67256 67257 67258 65858 67259 67260 67261",
	"SPELL_INTERRUPT"
)

mod:SetBossHealthInfo(
	34497, L.Fjola,
	34496, L.Eydis
)

local warnSpecial         = mod:NewAnnounce("WarnSpecialSpellSoon", 3)
local warnTouchDebuff     = mod:NewAnnounce("WarningTouchDebuff", 2, 66823)
local warnPoweroftheTwins = mod:NewAnnounce("WarningPoweroftheTwins2", 4, nil, "Healer")

local specWarnSpecial           = mod:NewSpecialWarning("SpecWarnSpecial")
local specWarnSwitch            = mod:NewSpecialWarning("SpecWarnSwitchTarget", nil, nil, nil, 1, 2, nil, nil, 65875)
local specWarnKickNow           = mod:NewSpecialWarning("SpecWarnKickNow", "HasInterrupt", nil, nil, 1, 2, nil, nil,
	65875)
local specWarnPoweroftheTwins   = mod:NewSpecialWarningDefensive(65916, "Tank", nil, 2, 1, 2)
local specWarnEmpoweredDarkness = mod:NewSpecialWarningYou(65724)
local specWarnEmpoweredLight    = mod:NewSpecialWarningYou(65748)

local enrageTimer     = mod:NewBerserkTimer(360)
local timerSpecial    = mod:NewTimer(45, "TimerSpecialSpell", "Interface\\Icons\\INV_Enchant_EssenceMagicLarge", nil, nil
	, 6)
local timerHeal       = mod:NewCastTimer(15, 65875, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
local timerLightTouch = mod:NewTargetTimer(20, 65950, nil, false, 2, 3)
local timerDarkTouch  = mod:NewTargetTimer(20, 66001, nil, false, 2, 3)

local timerAnubRoleplay = mod:NewTimer(47.5, "TimerAnubRoleplay", 43827, nil, nil, 6)

mod:AddBoolOption("SpecialWarnOnDebuff", false, "announce")
mod:AddBoolOption("SetIconOnDebuffTarget", false)
mod:AddInfoFrameOption(67258, true)
mod:AddBoolOption("HealthFrame", false)

local lightEssence, darkEssence = DBM:GetSpellInfo(65686), DBM:GetSpellInfo(65684)
local debuffTargets = {}
mod.vb.debuffIcon = 1

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 34497, "The Twin Val'kyr")
	timerSpecial:Start(-delay)
	warnSpecial:Schedule(40 - delay)

	if self:IsHeroic() then
		enrageTimer:Start(360 - delay)
	else
		enrageTimer:Start(480 - delay)
	end
	self.vb.debuffIcon = 1
end

function mod:OnCombatEnd(wipe, cleanup)
	if not cleanup then DBM:FireCustomEvent("DBM_EncounterEnd", 34497, "The Twin Val'kyr", wipe) end
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

do
	local function SpecialAbility(debuff)
		if not debuff then
			specWarnSpecial:Show()
		end
		timerSpecial:Start()
		warnSpecial:Schedule(40)
	end

	function mod:SPELL_CAST_START(args)
		if args:IsSpellID(66046, 67206, 67207, 67208) then
			local debuff = DBM:UnitDebuff("player", lightEssence)
			SpecialAbility(debuff)
		elseif args:IsSpellID(66058, 67182, 67183, 67184) then
			local debuff = DBM:UnitDebuff("player", darkEssence)
			SpecialAbility(debuff)
		elseif args:IsSpellID(65875, 67303, 67304, 67305) then
			timerHeal:Start()
			SpecialAbility(true)
			if self:GetUnitCreatureId("target") == 34497 then
				specWarnSwitch:Show()
				specWarnSwitch:Play("changetarget")
			end
		elseif args:IsSpellID(65876, 67306, 67307, 67308) then
			timerHeal:Start()
			SpecialAbility(true)
			if self:GetUnitCreatureId("target") == 34496 then
				specWarnSwitch:Show()
				specWarnSwitch:Play("changetarget")
			end
		end
	end
end

do
	local function resetDebuff(self)
		self.vb.debuffIcon = 1
	end

	local function warnDebuff(self)
		warnTouchDebuff:Show(table.concat(debuffTargets, "<, >"))
		table.wipe(debuffTargets)
		self:Unschedule(resetDebuff)
		self:Schedule(5, resetDebuff, self)
	end

	local function showPowerWarning(self, cid)
		local target = self:GetBossTarget(cid)
		if not target then return end
		if target == UnitName("player") then
			specWarnPoweroftheTwins:Show()
		else
			warnPoweroftheTwins:Show(target)
		end
	end

	local shieldValues = {
		[65874] = 175000,
		[65858] = 175000,
		[67257] = 300000,
		[67260] = 300000,
		[67256] = 700000,
		[67259] = 700000,
		[67261] = 1200000,
		[67258] = 1200000,
	}
	local showShieldHealthBar, hideShieldHealthBar, shieldedBoss, updateInfoFrame
	local frame = CreateFrame("Frame")
	local shieldedMob
	local absorbRemaining = 0
	local maxAbsorb = 0

	local twipe = table.wipe
	local lines, sortedLines = {}, {}
	local function addLine(key, value)

		lines[key] = value
		sortedLines[#sortedLines + 1] = key
	end

	local function getShieldHP()
		return math.max(1, math.floor(absorbRemaining / maxAbsorb * 100))
	end

	frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
	frame:SetScript("OnEvent", function(self, _, _, subEvent, _, _, _, destGUID, _, _, ...)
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
		self:Schedule(15, hideShieldHealthBar)
	end

	function hideShieldHealthBar()
		DBM.BossHealth:RemoveBoss(getShieldHP)
	end

	function updateInfoFrame()
		twipe(lines)
		twipe(sortedLines)
		if shieldedBoss then
			addLine(shieldedBoss, getShieldHP() .. "%")
		end
		return lines, sortedLines
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args:IsPlayer() and args:IsSpellID(65724, 67213, 67214, 67215) then
			specWarnEmpoweredDarkness:Show()
		elseif args:IsPlayer() and args:IsSpellID(65748, 67216, 67217, 67218) then
			specWarnEmpoweredLight:Show()
		elseif args:IsSpellID(65950, 67296, 67297, 67298) then
			if args:IsPlayer() and self.Options.SpecialWarnOnDebuff then
				specWarnSpecial:Show()
			end
			timerLightTouch:Start(args.destName)
			if self.Options.SetIconOnDebuffTarget then
				self:SetIcon(args.destName, self.vb.debuffIcon, 15)
			end
			self.vb.debuffIcon = self.vb.debuffIcon + 1
			debuffTargets[#debuffTargets + 1] = args.destName
			self:Unschedule(warnDebuff)
			self:Schedule(0.9, warnDebuff, self)
		elseif args:IsSpellID(66001, 67281, 67282, 67283) then
			if args:IsPlayer() and self.Options.SpecialWarnOnDebuff then
				specWarnSpecial:Show()
			end
			timerDarkTouch:Start(args.destName)
			if self.Options.SetIconOnDebuffTarget then
				self:SetIcon(args.destName, self.vb.debuffIcon)
			end
			self.vb.debuffIcon = self.vb.debuffIcon - 1
			debuffTargets[#debuffTargets + 1] = args.destName
			self:Unschedule(warnDebuff)
			self:Schedule(0.75, warnDebuff, self)
		elseif args:IsSpellID(67246, 65879, 65916, 67244) or args:IsSpellID(67245, 67248, 67249, 67250) then
			self:Schedule(0.1, showPowerWarning, self, args:GetDestCreatureID())
		elseif args:IsSpellID(65874, 67256, 67257, 67258) or args:IsSpellID(65858, 67259, 67260, 67261) then
			shieldedBoss = args.destName
			showShieldHealthBar(self, args.destGUID, args.spellName, shieldValues[args.spellId] or 0)
			DBM.InfoFrame:SetHeader(args.spellName)
			DBM.InfoFrame:Show(2, "function", updateInfoFrame, false, true)
		end
	end

	function mod:SPELL_AURA_REMOVED(args)
		if args:IsSpellID(65874, 67256, 67257, 67258) or args:IsSpellID(65858, 67259, 67260, 67261) then
			shieldedBoss = nil
			specWarnKickNow:Show()
			specWarnKickNow:Play("kickcast")
			if self.Options.InfoFrame then
				DBM.InfoFrame:Hide()
			end
			hideShieldHealthBar()
		elseif args:IsSpellID(65950, 67296, 67297, 67298) then
			timerLightTouch:Stop(args.destName)
			if self.Options.SetIconOnDebuffTarget then
				self:RemoveIcon(args.destName)
			end
		elseif args:IsSpellID(66001, 67281, 67282, 67283) then
			timerDarkTouch:Stop(args.destName)
			if self.Options.SetIconOnDebuffTarget then
				self:RemoveIcon(args.destName)
			end
		end
	end
end

function mod:SPELL_INTERRUPT(args)
	if type(args.extraSpellId) == "number" and
		(
		args.extraSpellId == 65875 or args.extraSpellId == 67303 or args.extraSpellId == 67304 or args.extraSpellId == 67305 or
			args.extraSpellId == 65876 or args.extraSpellId == 67306 or args.extraSpellId == 67307 or args.extraSpellId == 67308) then
		timerHeal:Cancel()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.AnubRP or msg:find(L.AnubRP) then
		timerAnubRoleplay:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AnubArak.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Anub'arak_Coliseum", addon)
local L = mod:GetLocalizedStrings()

local CL  = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(34564)
mod:SetUsedIcons(1, 2, 3, 4, 5, 8)
mod:SetMinSyncRevision(20220623000000)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 67574 66013 67700 68509 68510 66012 10278",
	"SPELL_AURA_REFRESH 67574 66013 67700 68509 68510 66012",
	"SPELL_AURA_REMOVED 66013 67700 68509 68510 10278",
	"SPELL_CAST_START 66118 67630 68646 68647 66134",
	"SPELL_CAST_SUCCESS 66012",
	"CHAT_MSG_MONSTER_YELL",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnAdds             = mod:NewAnnounce("warnAdds", 3, 45419)
local preWarnShadowStrike  = mod:NewSoonAnnounce(66134, 3)
local warnShadowStrike     = mod:NewSpellAnnounce(66134, 4)
local warnPursue           = mod:NewTargetNoFilterAnnounce(67574, 4)
local warnFreezingSlash    = mod:NewTargetNoFilterAnnounce(66012, 2, nil, "Tank|Healer")
local warnHoP              = mod:NewTargetNoFilterAnnounce(10278, 2, nil, false)
local warnEmerge           = mod:NewAnnounce("WarnEmerge", 3,
	"Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp")
local warnEmergeSoon       = mod:NewAnnounce("WarnEmergeSoon", 1,
	"Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp")
local warnSubmerge         = mod:NewAnnounce("WarnSubmerge", 3,
	"Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp")
local warnSubmergeSoon     = mod:NewAnnounce("WarnSubmergeSoon", 2,
	"Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp")
local warnPhase3           = mod:NewPhaseAnnounce(3)

local specWarnPursue       = mod:NewSpecialWarningRun(67574, nil, nil, 2, 4, 2)
local specWarnShadowStrike = mod:NewSpecialWarningSpell(66134, "Tank", nil, 2, 1)
local specWarnPCold        = mod:NewSpecialWarningYou(66013, false, nil, nil, 1, 2)

local timerAdds            = mod:NewTimer(45, "timerAdds", 45419, nil, nil, 1, CL.TANK_ICON)
local timerSubmerge        = mod:NewTimer(80, "TimerSubmerge",
	"Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp", nil, nil, 6, DBM_COMMON_L.IMPORTANT_ICON, nil, 1)
local timerEmerge          = mod:NewTimer(65, "TimerEmerge",
	"Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp", nil, nil, 6, DBM_COMMON_L.IMPORTANT_ICON, nil, 1)
local timerFreezingSlash   = mod:NewCDTimer(20, 66012, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerPCold           = mod:NewBuffActiveTimer(15, 66013, nil, nil, nil, 5, nil, CL.HEALER_ICON)
local timerShadowStrike    = mod:NewNextTimer(30, 66134, nil, nil, nil, 3, nil, CL.DEADLY_ICON, nil, 3)
local timerHoP             = mod:NewBuffActiveTimer(10, 10278, nil, nil, nil, 5)

local enrageTimer          = mod:NewBerserkTimer(570)

mod:AddSetIconOption("PursueIcon", 67574, true, 0, { 8 })
mod:AddSetIconOption("SetIconsOnPCold", 66013, true, 7, { 1, 2, 3, 4, 5 })
mod:AddBoolOption("AnnouncePColdIcons", false, nil, nil, nil, nil, 66013)
mod:AddBoolOption("AnnouncePColdIconsRemoved", false, nil, nil, nil, nil, 66013)
mod:AddBoolOption("RemoveHealthBuffsInP3", false)

mod.vb.Burrowed = false

local function Adds(self)
	if self:IsInCombat() then
		if not self.vb.Burrowed then
			timerAdds:Start()
			warnAdds:Schedule(45)
			self:Schedule(45, Adds, self)
		end
	end
end

local function ShadowStrike(self)
	self:Unschedule(ShadowStrike)
	if self:IsInCombat() then
		timerShadowStrike:Cancel()
		timerShadowStrike:Start()
		preWarnShadowStrike:Cancel()
		preWarnShadowStrike:Schedule(25.5)
		self:Schedule(30, ShadowStrike, self)
	end
end

local function EmergeFix(self)
	self:SetStage(1)
	self.vb.Burrowed = false
	timerEmerge:Cancel()
	timerAdds:Start(5)
	warnAdds:Schedule(5)
	self:Schedule(5, Adds, self)
	warnEmerge:Show()
	warnSubmergeSoon:Schedule(70)
	timerSubmerge:Start()
	if self:IsHeroic() then
		ShadowStrike(self)
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 34564, "Anub'arak")
	self:SetStage(1)
	self.vb.Burrowed = false
	timerAdds:Start(10 - delay)
	warnAdds:Schedule(10 - delay)
	self:Schedule(10 - delay, Adds, self)
	warnSubmergeSoon:Schedule(70 - delay)
	timerSubmerge:Start(-delay)
	if self:IsDifficulty("normal10") then
		enrageTimer:Start(660)
	else
		enrageTimer:Start(-delay)
	end
	timerFreezingSlash:Start(15 - delay)
	if self:IsHeroic() then
		timerShadowStrike:Start()
		preWarnShadowStrike:Schedule(25.5 - delay)
		self:Schedule(30 - delay, ShadowStrike, self)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 34564, "Anub'arak")
end

function mod:AnnouncePcoldIcons(uId, icon)
	if self.Options.AnnouncePColdIcons and IsInGroup() and DBM:GetRaidRank() > 1 then
		SendChatMessage(L.PcoldIconSet:format(icon, DBM:GetUnitFullName(uId)), IsInRaid() and "RAID" or "PARTY")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 67574 then
		if args:IsPlayer() then
			specWarnPursue:Show()
			specWarnPursue:Play("justrun")
			specWarnPursue:ScheduleVoice(1.5, "keepmove")
		else
			warnPursue:Show(args.destName)
		end
		if self.Options.PursueIcon then
			self:SetIcon(args.destName, 8, 15)
		end
	elseif args:IsSpellID(66013, 67700, 68509, 68510) then
		timerPCold:Show()
		if args:IsPlayer() then
			specWarnPCold:Show()
			specWarnPCold:Play("targetyou")
		end
		if self.Options.SetIconsOnPCold then
			local maxIcon = self:IsDifficulty("normal25", "heroic25") and 5 or 2
			self:SetSortedIcon("roster", 1, args.destName, 1, maxIcon, false, "AnnouncePcoldIcons")
		end
	elseif spellId == 66012 then
		warnFreezingSlash:Show(args.destName)
	elseif spellId == 10278 and self:IsInCombat() then
		warnHoP:Show(args.destName)
		timerHoP:Start(args.destName)
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(66013, 67700, 68509, 68510) then
		if self.Options.SetIconsOnPCold then
			self:RemoveIcon(args.destName)
			if self.Options.AnnouncePColdIconsRemoved and DBM:GetRaidRank() > 1 then
				SendChatMessage(L.PcoldIconRemoved:format(args.destName), "RAID")
			end
		end
	elseif args.spellId == 10278 and self:IsInCombat() then
		timerHoP:Cancel(args.destName)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(66118, 67630, 68646, 68647) then
		self:SetStage(3)
		warnPhase3:Show()
		warnEmergeSoon:Cancel()
		warnSubmergeSoon:Cancel()
		timerEmerge:Stop()
		timerSubmerge:Stop()
		if self:IsNormal() then
			timerAdds:Cancel()
			warnAdds:Cancel()
			self:Unschedule(Adds)
		end
		if self.Options.RemoveHealthBuffsInP3 then
			mod:ScheduleMethod(0.1, "RemoveBuffs")
		end
	elseif args.spellId == 66134 and self:IsHeroic() and self:AntiSpam(2, 1) then
		self:Unschedule(ShadowStrike)
		ShadowStrike(self)
		if self.Options.SpecWarn66134spell then
			specWarnShadowStrike:Show()
		else
			warnShadowStrike:Show()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 66012 then
		timerFreezingSlash:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg and msg == L.YellBurrow then
		self:SetStage(2)
		self.vb.Burrowed = true
		timerAdds:Cancel()
		warnAdds:Cancel()
		warnSubmerge:Show()
		warnEmergeSoon:Schedule(58.5)
		timerEmerge:Start()
		timerFreezingSlash:Stop()
		if self:IsHeroic() then
			self:Unschedule(ShadowStrike)
			timerShadowStrike:Cancel()
			preWarnShadowStrike:Cancel()
		end
		self:Schedule(65, EmergeFix, self)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)

	if msg and msg:find(L.Emerge) then
		self:Unschedule(EmergeFix)
		self:SetStage(1)
		self.vb.Burrowed = false
		timerEmerge:Cancel()
		timerAdds:Start(5)
		warnAdds:Schedule(5)
		self:Schedule(5, Adds, self)
		warnEmerge:Show()
		warnSubmergeSoon:Schedule(70)
		timerSubmerge:Start()
		if self:IsHeroic() then
			ShadowStrike(self)
		end
	end
end

function mod:RemoveBuffs()
	if not self.Options.RemoveHealthBuffsInP3 or not self:IsInCombat() then return end
	CancelUnitBuff("player", (GetSpellInfo(47440)))
	CancelUnitBuff("player", (GetSpellInfo(48161)))
	CancelUnitBuff("player", (GetSpellInfo(48162)))
	CancelUnitBuff("player", (GetSpellInfo(72590)))
end
end
loadModule(pack.modId, pack.private)
end
