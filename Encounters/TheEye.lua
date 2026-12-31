-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-TheEye", kind = "RAID",
  name = ru and "Крепость Бурь" or "The Eye",
  mapId = {862},
  zone = ru and {"Крепость Бурь"} or {"Tempest Keep"},
  subTabs = ru and {} or {},
  zonesEN = {"Tempest Keep"}, zonesRU = {"Крепость Бурь"},
})

-- localization.en.lua
do
local function loadModule(...)
local L
local DBML = DBM_CORE_L

L = DBM:GetModLocalization("Alar")

L:SetGeneralLocalization{
	name = "Al'ar"
}

L:SetTimerLocalization{
	NextPlatform	= "Next Platform"
}

L:SetOptionLocalization{
	NextPlatform	= "Show timer for when Al'ar changes platforms"
}

L = DBM:GetModLocalization("VoidReaver")

L:SetGeneralLocalization{
	name = "Void Reaver"
}

L:SetOptionLocalization{
	YellOnOrb	= "Yell on $spell:34172"
}

L:SetMiscLocalization{
	YellOrb	= "Arcane Orb on ME!"
}

L = DBM:GetModLocalization("Solarian")

L:SetGeneralLocalization{
	name = "High Astromancer Solarian"
}

L:SetWarningLocalization{
	WarnSplit		= "Split",
	WarnSplitSoon	= "Split in 5 seconds",
	WarnAgent		= "Agents spawned",
	WarnPriest		= "Priests and Solarian spawned"

}

L:SetTimerLocalization{
	TimerSplit		= "Next Split",
	TimerAgent		= "Agents incoming",
	TimerPriest		= "Priests & Solarian incoming"
}

L:SetOptionLocalization{
	TimerNextPlat = "Show time until the next platform",
	TwilightCutterCast = "Show an early warning for $spell:308631",
	WarnSplit		= "Show warning for Split",
	WarnSplitSoon	= "Show pre-warning for Split",
	WarnAgent		= "Show warning for Agents spawn",
	WarnPriest		= "Show warning for Priests and Solarian spawn",
	TimerSplit		= "Show timer for Split",
	TimerAgent		= "Show timer for Agents spawn",
	TimerPriest		= "Show timer for Priests and Solarian spawn",
	WrathIcon		= DBML.AUTO_ICONS_OPTION_TARGETS:format(42783),
	WrathWhisper	= "Send whisper to $spell:42783 targets (requires Raid Leader)"
}

L:SetMiscLocalization{
	WrathWhisper	= "Wrath on you!",
	YellSplit1		= "I will crush your delusions of grandeur!",
	YellSplit2		= "You are hopelessly outmatched!",
	YellPhase2		= "I become"
}

L = DBM:GetModLocalization("KaelThas")

L:SetGeneralLocalization{
	name = "Kael'thas Sunstrider"
}

L:SetWarningLocalization{
	WarnGaze		= "Gaze on >%s<",
	WarnMobDead		= "%s down",
	WarnEgg			= "Pheonix Egg spawned",
	SpecWarnGaze	= "Gaze on YOU - Run away!",
	SpecWarnEgg		= "Pheonix Egg spawned - Change Target!"
}

L:SetTimerLocalization{
	TimerPhase		= "Next Phase",
	TimerPhase1mob	= "%s",
	TimerNextGaze	= "New Gaze target",
	TimerRebirth	= "Phoenix Rebirth"
}

L:SetOptionLocalization{
	WarnGaze		= "Show warning for Thaladred's Gaze target",
	WarnMobDead		= "Show warning for Phase 2 mob down",
	WarnEgg			= "Show warning when Phoenix Egg spawn",
	SpecWarnGaze	= "Show special warning when Gaze on you",
	SpecWarnEgg		= "Show special warning when Phoenix Egg spawn",
	TimerPhase		= "Show time for next phase",
	TimerPhase1mob	= "Show time for Phase 1 mob active",
	TimerNextGaze	= "Show timer for Thaladred's Gaze target changes",
	TimerRebirth	= "Show timer for Phoenix Egg rebirth remaining",
	RangeFrame		= "Show range frame (10 yards)",
	GazeWhisper		= "Send whisper to Thaladred's Gaze target (requires Raid Leader)",
	MCIcon			= DBML.AUTO_ICONS_OPTION_TARGETS:format(36797),
	GazeIcon		= "Set icon on Thaladred's Gaze target"
}

L:SetMiscLocalization{
	YellPull1	= "Energy. Power. My people are addicted to it... a dependence made manifest after the Sunwell was destroyed. Welcome... to the future. A pity you are too late to stop it. No one can stop me now! Selama ashal'anore!",
	YellPull2	= "Energy. Power. My people are addicted to it... a dependence made manifest after the Sunwell was destroyed. Welcome to the future. A pity you are too late to stop it. No one can stop me now! Selama ashal'anore!",
	YellPhase2	= "As you see, I have many weapons in my arsenal....",
	YellPhase3	= "Perhaps I underestimated you. It would be unfair to make you fight all four advisors at once, but... fair treatment was never shown to my people. I'm just returning the favor.",
	YellPhase4	= "Alas, sometimes one must take matters into one's own hands. Balamore shanal!",
	YellPhase5	= "I have not come this far to be stopped! The future I have planned will not be jeopardized! Now you will taste true power!!",
	YellSang	= "You have persevered against some of my best advisors... but none can withstand the might of the Blood Hammer. Behold, Lord Sanguinar!",
	YellCaper	= "Capernian will see to it that your stay here is a short one.",
	YellTelo	= "Well done, you have proven worthy to test your skills against my master engineer, Telonicus.",
	EmoteGaze	= "sets eyes on ([^%s]+)!",
	GazeWhisper	= "Gaze on YOU!",
	Thaladred	= "Thaladred the Darkener",
	Sanguinar	= "Lord Sanguinar",
	Capernian	= "Grand Astromancer Capernian",
	Telonicus	= "Master Engineer Telonicus",
	Bow			= "Netherstrand Longbow",
	Axe			= "Devastation",
	Mace		= "Cosmic Infuser",
	Dagger		= "Infinity Blades",
	Sword		= "Warp Slicer",
	Shield		= "Phaseshift Bulwark",
	Staff		= "Staff of Disintegration",
	Egg			= "Phoenix Egg"
}

L = DBM:GetModLocalization("Alar")

L:SetTimerLocalization({
	TimerNextPlat = "Next platform"
})

L:SetWarningLocalization({
	WarnPlatSoon = "New platform soon",
	WarnPhase2Soon = "Phase 2 soon",
	WarnPhase2 = "Phase 2 - run!",
	WarnFireSign = "Mark of Fire"
})

L:SetOptionLocalization({
	TimerNextPlat = "Show timer for Next platform",
	WarnPlatSoon = "Show warning for New platform soon",
	YellOnFeather = "Yell when targeted by a feather",
	FeatherIcon = "Mark feather targets",
	FeatherArrow = "Show the arrow for feathers",
	WarnPhase2Soon = "Show warning for Phase 2 soon",
	WarnPhase2 = "Show warning for Phase 2 - run!",
	WarnFireSign = "Show warning for Mark of Fire"
})

L = DBM:GetModLocalization("Solarian")

L:SetTimerLocalization({
	TimerAdds = "Agents",
	TimerPriests = "Priests"
})

L:SetOptionLocalization({
	TimerAdds = "Show timer for Agents",
	TimerPriests = "Show timer for Priests",
	Zrec = "Show priests",
	SetPriestIcon = "Mark priests"
})

L:SetMiscLocalization({
	YellPull = "Tal anu'men no Sin'dorei!",
	YellAdds = "You are hopelessly outmatched!",
	YellPriests = "I will crush your delusions of grandeur!",
	PriestH = "Solarian Priest",
	PriestN = "Solarium Priest",
	Provid = "Solarian Seer"
})

L = DBM:GetModLocalization("VoidReaver")

L:SetWarningLocalization({
	Phase1 = "Reduced damage phase",
	Phase2 = "Increased damage phase"
})

L:SetOptionLocalization({
	Phase1 = "Show warning for Reduced damage phase",
	Phase2 = "Show warning for Increased damage phase",
	SetIconOnSignTargets = "Mark Arcane Sign targets",
	AnnounceSign = "Announce Arcane Sign targets"
})

L:SetMiscLocalization({
	YellPull = "Alert! You are marked for extermination!",
	SignIcon = "Arcane Sign {rt%d} on %s"
})

L = DBM:GetModLocalization("KaelThas")

L:SetTimerLocalization({
	TimerNextAdd = "%s",
	TimerPhase3 = "Phase 3",
	TimerPhase4 = "Phase 4",
	TimerTalaTarget = "Gaze on %s",
	Keltac = "Kael'thas"
})

L:SetWarningLocalization({
	WarnNextAdd = "%s soon",
	WarnPhase = "%s",
	WarnTalaTarget = "Thaladred is watching %s",
	SpecWarnTalaTarget = "Thaladred is watching you - run!"
})

L:SetOptionLocalization({
	WarnNextAdd = "Show warning for target soon",
	TimerNextAdd = "Show timer for next add",
	WarnPhase = "Show warning for target",
	TimerPhase3 = "Show timer for Phase 3",
	TimerPhase4 = "Show timer for Phase 4",
	WarnTalaTarget = "Show warning for Thaladred is watching target",
	SpecWarnTalaTarget = "Show warning for Thaladred is watching you - run!",
	TimerTalaTarget = "Show timer for Gaze on next add",
	SetIconOnMC = "Mark mind-controlled players",
	SayBoom = "Announce explosions in say",
	BoomIcon = "Mark explosion targets",
	SayBomb = "Announce bombs in say",
	SetIconOnBombTargets = "Mark bomb targets",
	Avenger = "Show Avenger's Shield",
	YellOnAvenger = "Yell when targeted by Avenger's Shield",
	AvengerLatencyCheck = "Check latency for Avenger's Shield",
	Keltac = "Show timer for Kael'thas"
})

L:SetMiscLocalization({
	YellTelon = "Well done. You have proven worthy to test your skills against my master engineer, Telonicus.",
	NamesAdds = {Thaladred = "Thaladred", ["Lord Sanguinar"] = "Lord Sanguinar", Capernian = "Capernian", Telonicus = "Telonicus"},
	WarnPhase1 = "Phase 1 - Thaladred",
	WarnPhase2 = "Phase 2 - Weapons",
	WarnPhase3 = "Phase 3 - Advisors",
	WarnPhase4 = "Phase 4 - Kael'thas",
	WarnPhase5 = "Phase 5",
	TalaTarget = "sets eyes on (%S+)",
	Kel = "Kael'thas Sunstrider",
	Vzriv = "Explosion {rt%d} on %s",
	YellAvenger = "{rt8} Avenger's Shield on me! {rt8}"
})

L = DBM:GetModLocalization("Trash")

L:SetGeneralLocalization({
	name = "Tempest Keep trash"
})

L = DBM:GetModLocalization("KaelThas")
L:SetWarningLocalization({
	StopCastingNear = "Avenger's Shield nearby - stop casting!"
})
L:SetOptionLocalization({
	StopCastingNear = "Avenger's Shield nearby - stop casting!"
})

L = DBM:GetModLocalization("KaelThas")
L:SetMiscLocalization({
	YellBomb = "{rt8} Living Bomb of Terror on me! {rt8}"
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

L = DBM:GetModLocalization("Alar")

L:SetGeneralLocalization({
	name = "Ал'ар"
})

L:SetTimerLocalization({
	TimerNextPlat = "След. платформа"
})

L:SetWarningLocalization({
	WarnPlatSoon = "Скоро следующая платформа",
	SpecWarnFeatherNear = "Падающее перо феникса около вас - остерегайтесь",
	WarnSupernova = "Супернова >%d<",
	WarnPhase2Soon = "Скоро 2-я фаза",
	WarnPhase2 = "ФАЗА 2 БЕЕГИИТЕЕ",
	WarnFlamefal0 = "Перья полетели, БЕГИТЕ!!!",

	WarnFireSign = "Знак огня"
})

L:SetOptionLocalization({
	TimerNextPlat = "Отсчет времени до перелета на следующую платформу",
	TwilightCutterCast = "Предупреждать заранее о $spell:308631",
	WarnPlatSoon = "Предупреждение о перелете на следующую платформу",
	SpecWarnFeather = "Спец-предупреждение, когда $spell:308632 на вас",
	SpecWarnFeatherNear = "Спец-предупреждение, когда $spell:308632 около вас",
	YellOnFeather = "Кричать, когда $spell:308632 на вас",
	FeatherIcon = DBML.AUTO_ICONS_OPTION_TARGETS:format(308632),
	FeatherArrow = "Показывать стрелку, когда $spell:308632 около вас",
	WarnPhase2Soon = "Предупреждать заранее о переходе в фазу 2 (на ~7%)",
	WarnPhase2 = "Начало фазы 2 $spell:308649 ",
	WarnSupernova = "Предупреждение о ваших стаках $spell:308636",
	WarnFlamefal0 = "Предупреждение, что перья полетели!!!",
	WarnFireSign = "Объявить в рейд о касте знака огня"
})

L:SetMiscLocalization({
	YellFeather = "Перо падает на меня!",
})

L = DBM:GetModLocalization("Solarian")

L:SetGeneralLocalization({
	name = "Верховный звездочет Солариан"
})

L:SetTimerLocalization({
	TimerNextRing = "Ослепление",
	TimerNextStar = "Звездное пламя",
	TimerNextHelp = "Вызов послушников",
	TimerNextGates = "Призыв врат бездны",
	TimerNextHeal = "Высшее исцеление",
	TimerAdds = "Вызов послушников",
	TimerPriests = "Вызов жрецов"
})

L:SetWarningLocalization({
	WarnAddsSoon = "Скоро вызов послушников"
})

L:SetOptionLocalization({
	WarnAddsSoon   = "Предупреждение о скором вызове послушников",
	TimerNextRing  = "Отсчет времени до следующего $spell:308563 ",
	TimerNextStar  = "Отсчет времени до следующего $spell:308565 ",
	TimerNextHelp  = "Отсчет времени до следующего $spell:308559 ",
	TimerNextHeal  = "Отсчет времени до следующего $spell:308561 ",
	TimerNextGates = "Отсчет времени до следующего $spell:308545 ",
	TimerAdds      = "Отсчет времени до следующих послушников",
	TimerPriests   = "Отсчет времени до следующих жрецов",
	Zrec           = "Показывать стрелку на Жреца",
	SetPriestIcon  = "Расстановка меток на Жреца из Зала Звездочета \n(требуются права лидера или помощника)"
})

L:SetMiscLocalization({
	YellPull = "Тал ану-мен но син-дорай!",
	YellAdds = "Вы безнадежно слабы!",
	YellPriests = "Я навсегда избавлю вас от мании величия!",
	PriestH = "Жрец из зала Солориана",
	PriestN = "Жрец из Зала Звездочета",
	Provid = "Провидец из зала Солориана",
	BeaconIconSet = "{Череп}{Череп}{rt%d}Гнев на:{Череп}{Череп}{Череп}%s{Череп}{Череп}{Череп}",

})

L = DBM:GetModLocalization("VoidReaver")

L:SetGeneralLocalization({
	name = "Страж Бездны"
})

L:SetWarningLocalization({
	Phase1 = "ВНИМАНИЕ!!! ФАЗА пониженного УРОНА!!!",
	Phase2 = "ВНИМАНИЕ!!! ФАЗА ПОВЫШЕННОГО УРОНА!!!"
})

L:SetOptionLocalization({
	Phase1               = "Предупреждать о фазе с пониженным уроном",
	Phase2               = "Предупреждать о фазе с повышенным уроном",
	SetIconOnSignTargets = "Устанавливать иконки на цели $spell:308471",
	AnnounceSign         = "Объявлять игроков, на кого установлен $spell:308471, в рейд чат"
})

L:SetMiscLocalization({
	YellPull = "Внимание! Вы подлежите уничтожению!",
	SignIcon = "Чародейский знак {rt%d} установлен на: %s"
})

L = DBM:GetModLocalization("KaelThas")

L:SetGeneralLocalization({
	name = "Кель'тас Солнечный Скиталец"
})

L:SetTimerLocalization({
	TimerNextAdd = "%s",
	TimerPhase3 = "Фаза 3",
	TimerPhase4 = "Фаза 4",
	TimerTalaTarget = "Преследование на %s",
	TimerGravity = "Падение",
	Keltac = "Отсчет появления келя"

})

L:SetWarningLocalization({
	WarnNextAdd = "%s на подходе",
	WarnPhase = "%s",
	WarnTalaTarget = "Таладред преследует %s",
	SpecWarnTalaTarget = "Вас преследует Таладред - бегите"

})

L:SetOptionLocalization({
	WarnNextAdd               = "Объявление о скорой активации следующего помощника",
	TimerNextAdd              = "Отсчет времени до следующего помощника",
	WarnPhase                 = "Анонс перехода на след. фазу",
	TimerPhase3               = "Отсчет времени до 3й фазы",
	TimerPhase4               = "Отсчет времени до 4й фазы",
	WarnTalaTarget            = "Обьявлять цели преследуемые Таладредом",
	SpecWarnTalaTarget        = "Спец. предупреждение для преследуемого Таладредом",
	TimerTalaTarget           = "Отсчет времени до смены цели Таладреда",
	TimerGravity              = DBML.AUTO_YELL_OPTION_TEXT.fade:format(35941),
	SetIconOnMC               = DBML.AUTO_ICONS_OPTION_TARGETS:format(36797),
	VzrivIcon                 = DBML.AUTO_ICONS_OPTION_TARGETS:format(308797),
	AnnounceVzriv             = "Объявлять игроков, на кого установлен взрыв, в рейд чат",
	SayBoom                   = DBML.AUTO_YELL_OPTION_TEXT.shortyell:format(308797),
	BoomIcon                  = DBML.AUTO_ICONS_OPTION_TARGETS:format(308797),
	SayBomb                   = DBML.AUTO_YELL_OPTION_TEXT.shortyell:format(308750),
	SetIconOnBombTargets      = DBML.AUTO_ICONS_OPTION_TARGETS:format(308750),
	Avenger                   = DBML.AUTO_ARROW_OPTION_TEXT:format(308743),
	YellOnAvenger             = DBML.AUTO_YELL_OPTION_TEXT.shortyell:format(308743),
	AvengerLatencyCheck       = "Отключить синхр-цию для $spell:308743\n(используйте только в случае возникновения проблем)",
	Keltac                    = "Отсчет до появления Кель'таса"
})

L:SetMiscLocalization({
	YellPhase1  = "Мне очень жаль, но вы не сможете ничего изменить. Теперь меня никто не остановит! Селама ашаль-аноре!",
	YellSang    = "Вы справились с моими лучшими советниками... Но перед мощью Кровавого Молота не устоит никто. Узрите лорда Сангвинара!",
	YellCaper   = "Каперниан проследит, чтобы вы не задержались здесь надолго.",
	YellTelon   = "Неплохо, теперь вы можете потягаться с моим главным инженером Телоникусом.",
	YellPhase2  = "Как видите, оружия у меня предостаточно...",
	YellPhase3  = "Возможно, я недооценил вас. Было бы несправедливо заставлять вас драться с четырьмя советниками сразу, но... Мои люди тоже никогда не знали справедливости. Я лишь возвращаю долг.",
	YellPhase4  = "Увы, иногда приходится брать все в свои руки. Баламоре шаналь!",
	YellPhase5  = "Я не затем ступил на этот путь, чтобы остановиться на полдороги! Мои планы должны сбыться – и они сбудутся! Узрите же истинную мощь!",
	NamesAdds   = { ["Thaladred"] = "Таладред", ["Lord Sanguinar"] = "Лорд Сангвинар",
		["Capernian"] = "Каперниан", ["Telonicus"] = "Телоникус" },
	WarnPhase1  = "Фаза 1 - Таладред на подходе",
	WarnPhase2  = "Фаза 2 - Орудия на подходе",
	WarnPhase3  = "Фаза 3 - Приспешники на подходе",
	WarnPhase4  = "Фаза 4 - Кель'тас на подходе",
	WarnPhase5  = "Фаза 5",
	TalaTarget  = "смотрит на |3%-3%([%w\128-\255]+%).",
	Axe         = "Сокрушение",
	Kel         = "Кель'тас Солнечный Скиталец",
	Vzriv       = "Взрыв {rt%d} установлен на %s",
	YellAvenger = "{череп}|cff71d5ff|Hspell:308743|h[Щит мстителя]|h|r{череп}ЛЕТИТ В МЕНЯ!{череп}"
})

L = DBM:GetModLocalization("Trash")

L:SetGeneralLocalization({
	name = "Трэш мобы"
})

L = DBM:GetModLocalization("KaelThas")
L:SetWarningLocalization({
	StopCastingNear = "|cff71d5ff|Hspell:308743|hЩит мстителя|h|r около вас - Стоп каст!"
})
L:SetOptionLocalization({
	StopCastingNear = "|cff71d5ff|Hspell:308743|hЩит мстителя|h|r около вас - Стоп каст!"
})

L = DBM:GetModLocalization("KaelThas")
L:SetMiscLocalization({
	YellBomb = "{rt8} Живая бомба ужаса на мне! {rt8}"
})
end
loadModule(pack.modId, pack.private)
end

-- VoidReaver.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("VoidReaver", addon)
local L   = mod:GetLocalizedStrings()

local CL  = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(19516)
mod:RegisterCombat("combat")
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)
mod:RegisterCombat("yell", L.YellPull)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED_DOSE 308469",
	"SPELL_CAST_SUCCESS 25778 34162",
	"SPELL_AURA_REMOVED 308471",
	"SPELL_AURA_APPLIED 308465 308473 308471 308467 308469 308479",

	"SPELL_AURA_REFRESH 308465 308473 308471 308467",
	"UNIT_HEALTH"

)

local timerNextPounding  = mod:NewCDTimer(14, 34162, nil, nil, nil, 1)
local timerNextKnockback = mod:NewCDTimer(20, 25778, nil, "Healer", nil, 5, CL.HEALER_ICON)

local warnPhase1         = mod:NewAnnounce("Phase1", 2)
local warnPhase2         = mod:NewAnnounce("Phase2", 2)

local warnMagnet         = mod:NewTargetAnnounce(308467, 4)
local warnSign           = mod:NewTargetAnnounce(308471, 4)

local specWarnSign       = mod:NewSpecialWarningRun(308471, nil, nil, nil, 3, 4)
local specWarnMagnet     = mod:NewSpecialWarningRun(308467, nil, nil, nil, 1, 4)
local yellSign           = mod:NewYell(308471)
local yellSignFades      = mod:NewShortFadesYell(308471)

local timerOrbCD    = mod:NewCDTimer(30, 308466, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local timerLoadCD   = mod:NewCDTimer(60, 308465, nil, nil, nil, 1, nil, CL.ENRAGE_ICON)
local timerReloadCD = mod:NewCDTimer(60, 308474, nil, nil, nil, 2, nil, CL.DAMAGE_ICON)
local timerSignCD   = mod:NewCDTimer(16, 308471, nil, nil, nil, 7)

local berserkTimer = mod:NewBerserkTimer(360)

mod:AddSetIconOption("SetIconOnSignTargets", 308471, true, true, { 3, 4, 5, 6, 7, 8 })
mod:AddBoolOption("AnnounceSign", false)
mod:AddRangeFrameOption(15)
mod:AddInfoFrameOption(308471, true)
mod:AddNamePlateOption("Nameplate1", 308471, true)
local beaconIconTargets = {}
local MagnetTargets = {}
local SignTargets = {}
local SignIcons = 8

mod.vb.phase = 0

do

	function mod:SetSignIcons()
		table.sort(SignTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		if #SignTargets <= 6 then
			for _, v in ipairs(SignTargets) do
				if mod.Options.AnnounceSign then
					if DBM:GetRaidRank() > 0 then
						SendChatMessage(L.SignIcon:format(SignIcons, UnitName(v)), "RAID_WARNING")
					else
						SendChatMessage(L.SignIcon:format(SignIcons, UnitName(v)), "RAID")
					end
				end
				if self.Options.SetIconOnSignTargets then
					self:SetIcon(UnitName(v), SignIcons, 8)
				end
				SignIcons = SignIcons - 1
			end
		end
		warnSign:Show(table.concat(SignTargets, "<, >"))
		table.wipe(SignTargets)
		SignIcons = 8
	end
end

local timerSensitivity = mod:NewBuffActiveTimer(10, 308469)

function mod:OnCombatStart(delay)
	table.wipe(beaconIconTargets)
	self:SetStage(1)
	DBM:FireCustomEvent("DBM_EncounterStart", 19516, "Void Reaver")
	if mod:IsDifficulty("heroic25") then
		timerLoadCD:Start()
		timerOrbCD:Start(28)

		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(15)
		end
	else
		berserkTimer:Start()
		timerNextPounding:Start()
		timerNextKnockback:Start()
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 19516, "Void Reaver", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(25778) then
		timerNextKnockback:Start()
	elseif args:IsSpellID(34162) then
		timerNextPounding:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 308469 then
		timerSensitivity:Start()
	elseif args:IsSpellID(308465) then
		self:SetStage(1)
		timerLoadCD:Start()
		warnPhase1:Schedule(0)
		timerOrbCD:Start(60)
	elseif args:IsSpellID(308473, 308479) and self:GetStage() ~= 2 then
		self:SetStage(2)
		timerReloadCD:Start()
		warnPhase2:Schedule(0)
	elseif args:IsSpellID(308471) then
		if args:IsPlayer() then
			specWarnSign:Show()
			yellSign:Yell()
			yellSignFades:Countdown(308471)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 308471)
		end
		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			DBM.InfoFrame:SetHeader(args.spellName)
			DBM.InfoFrame:Show(8, "playerdebuffremaining", 308471)
		end
		SignTargets[#SignTargets + 1] = args.destName

		if self.Options.SetIconOnSignTargets then

			self:SetSortedIcon("roster", args.destName, 4, 8)
		end
		timerSignCD:Start()
	elseif args:IsSpellID(308467) then
		MagnetTargets[#MagnetTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnMagnet:Show()
		end
		timerOrbCD:Start()
		self:UnscheduleMethod("Magnet")
		self:ScheduleMethod(0.1, "Magnet")
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args.spellId == 308469 then timerSensitivity:Start() end
end

function mod:SPELL_AURA_REFRESH(args)
	if args:IsSpellID(308471) and args:IsPlayer() then
		specWarnSign:Show()
		yellSign:Yell()
		yellSignFades:Countdown(308471)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(308471) then
		if self.Options.SetIconOnSignTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 308471)
		end
	end
end

function mod:Magnet()
	warnMagnet:Show(table.concat(MagnetTargets, "<, >"))
	table.wipe(MagnetTargets)
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) == 19516 and DBM:GetBossHPByUnitID(uId) <= 50 and self:IsDifficulty("heroic25") then

		self:SetStage(3)

	end
end
end
loadModule(pack.modId, pack.private)
end

-- Solarian.lua
do
local function loadModule(...)
local addon = ...
local mod   = DBM:NewMod("Solarian", addon)
local L     = mod:GetLocalizedStrings()
local CL    = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(18805)
mod:RegisterCombat("yell", L.YellPull)
mod:SetUsedIcons(2, 6, 7, 8)

mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_TARGET",

	"SPELL_CAST_START 308562 308558 308585 308576",

	"SPELL_AURA_REMOVED 308548 308544 308563 42783",
	"SPELL_AURA_APPLIED 308548 308544 308563 42783",
	"SPELL_AURA_APPLIED_DOSE 308548 308544 308563 42783",

	"UNIT_HEALTH"

)

local warnWrathN        = mod:NewTargetAnnounce(42783, 4)
local warnAddsSoon      = mod:NewSpecialWarningAdds(55342, nil, nil, nil, 1, 2)

local specWarnWrathN    = mod:NewSpecialWarningRun(42783, nil, nil, nil, 1, 2)

local yellWrathHOb      = mod:NewYell(42783)
local yellWrathHObFades = mod:NewShortFadesYell(42783)

local timerAdds         = mod:NewTimer(60, "TimerAdds", 55342, nil, nil, 1, CL.ENRAGE_ICON)
local timerPriestsN     = mod:NewTimer(15, "TimerPriests", 47788, nil, nil, 1, CL.HEALER_ICON)
local timerWrathN       = mod:NewTargetTimer(6, 42783, nil, nil, nil, 5, nil, CL.ENRAGE_ICON)
local timerNextWrathN   = mod:NewCDTimer(21, 42783, nil, nil, 5, nil, CL.ENRAGE_ICON)

local warnRing          = mod:NewSoonAnnounce(308563, 3)

local warnPhase2        = mod:NewPhaseAnnounce(2)
local warnKol           = mod:NewTargetAnnounce(308563, 2)
local warnFlashVoid     = mod:NewSoonAnnounce(308585, 3)

local specWarnHelp      = mod:NewSpecialWarningAdds(308559, nil, nil, nil, 1, 2)
local specWarnDebaf     = mod:NewSpecialWarningRun(308544, nil, nil, nil, 3, 4)
local specWarnFlashVoid = mod:NewSpecialWarningLookAway(308585, nil, nil, nil, 2, 2)

local yellWrathH        = mod:NewYell(308548)
local yellWrathHFades   = mod:NewShortFadesYell(308548)

local timerRing       = mod:NewCDTimer(17, 308562, nil, nil, nil, 1, nil, CL.ENRAGE_ICON)
local timerNextHelp   = mod:NewCDTimer(40, 308558, nil, nil, nil, 3, nil, CL.TANK_ICON)
local timerWrathH     = mod:NewTargetTimer(6, 308548, nil, "RemoveEnrage", nil, 1, nil, CL.ENRAGE_ICON, nil, 1, 5)
local timerNextWrathH = mod:NewCDTimer(43, 308548, nil, "RemoveEnrage", nil, 1, nil, CL.ENRAGE_ICON)
local timerFlashVoid  = mod:NewCDTimer(75, 308585, nil, nil, nil, 6, nil, CL.HEROIC_ICON)

mod:AddNamePlateOption("Nameplate1", 42783, true)
mod:AddNamePlateOption("Nameplate2", 308548, true)
mod:AddBoolOption("SetPriestIcon")

local priestsH = true
local provid = true
local KolTargets = {}
mod.vb.PriestIcon = 7

mod:AddBoolOption("Zrec", true)

mod.vb.Fear = 0

local function Kolzo()
	warnKol:Show(table.concat(KolTargets, "<, >"))
	table.wipe(KolTargets)
end

function mod:OnCombatStart(delay)
	self:SetStage(1)
	DBM:FireCustomEvent("DBM_EncounterStart", 18805, "High Astromancer Solarian")
	if self:IsDifficulty("heroic25") then
		timerNextHelp:Start(38 - delay)
		timerNextWrathH:Start(43 - delay)

		self:RegisterShortTermEvents(
			"SPELL_DAMAGE",
			"SPELL_MISSED",
			"SWING_DAMAGE",
			"SWING_MISSED"
		)
	else
		self.vb.Fear = 0
		timerAdds:Start()
		warnAddsSoon:Schedule(52)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 18805, "High Astromancer Solarian", wipe)
	self:UnregisterShortTermEvents()
end

function mod:PriestNIcon()
	if DBM:GetRaidRank() >= 1 then
		for i = 1, GetNumRaidMembers() do
			if UnitName("raid" .. i .. "target") == L.PriestN then

				SetRaidTarget("raid" .. i .. "target", 6)
				break
			end
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellAdds then
		if self:IsDifficulty("normal25") then
			timerPriestsN:Start()
			timerNextWrathN:Start()
		end
	elseif msg == L.YellPriests then

		timerAdds:Start()
		warnAddsSoon:Schedule(52)
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 308562 then
		warnRing:Show()
		timerRing:Start()
	elseif spellId == 308558 then
		timerNextHelp:Start(80)
		specWarnHelp:Show(args.sourceName)
		priestsH = true
		provid   = true
	elseif spellId == 308585 then
		specWarnFlashVoid:Show(self.vb.Fear)
		timerFlashVoid:Schedule(5)
	elseif spellId == 308576 then
		self:SetStage(2)
		timerNextHelp:Stop()
		warnFlashVoid:Schedule(70)
		timerFlashVoid:Start()
		warnPhase2:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 308548 then
		timerNextWrathH:Start()
		timerWrathH:Start(args.destName)
		self:SetIcon(args.destName, 8, 6)
		if args:IsPlayer() then
			yellWrathH:Yell()
			yellWrathHFades:Countdown(spellId)
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 308548)
		end
	elseif spellId == 308544 and self.vb.phase == 1 then
		if args:IsPlayer() then
			specWarnDebaf:Show()
		end
	elseif spellId == 308563 then
		KolTargets[#KolTargets + 1] = args.destName
		self:Unschedule(Kolzo)
		self:Schedule(0.1, Kolzo, self)
	elseif spellId == 42783 then
		timerNextWrathN:Start()
		warnWrathN:Show(args.destName)
		timerWrathN:Start(args.destName)

		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 42783)
		end
		self:SetIcon(args.destName, 8, 6)
		if args:IsPlayer() then
			specWarnWrathN:Show()
			yellWrathHOb:Yell()
			yellWrathHObFades:Countdown(spellId)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(42783) then
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 42783)
		end
	elseif args:IsSpellID(308548) then
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 308548)
		end
	end
end

function mod:PriestHIcon()
	if DBM:GetRaidRank() >= 1 then
		for i = 1, GetNumRaidMembers() do
			if UnitName("raid" .. i .. "target") == L.PriestH then
				priestsH = false
				SetRaidTarget("raid" .. i .. "target", 6)
				break
			end
		end
	end
end

function mod:ProvidIcon()
	if DBM:GetRaidRank() >= 1 then
		for i = 1, GetNumRaidMembers() do
			if UnitName("raid" .. i .. "target") == L.Provid then
				provid = false
				SetRaidTarget("raid" .. i .. "target", 7)
				break
			end
		end
	end
end

function mod:UNIT_TARGET()
	if priestsH then
		self:PriestHIcon()
	end

	if provid then
		self:ProvidIcon()
	end
	if self.Options.SetPriestIcon then
		if DBM:GetRaidRank() >= 1 then
			for i = 1, GetNumRaidMembers() do
				if UnitName("raid" .. i .. "target") == L.PriestN then
					SetRaidTarget("raid" .. i .. "target", self.vb.PriestIcon)
					self.vb.PriestIcon = self.vb.PriestIcon - 1
					if self.vb.PriestIcon <= 6 then
						self.vb.PriestIcon = 7
					end
				end
			end
		end
	end
end

function mod:SPELL_DAMAGE(sourceGUID, sourceName, sourceFlags, destGUID, _, _, spellId)
	if (spellId ~= 53189 or spellId ~= 53190 or spellId ~= 53194 or spellId ~= 53195) and
		self:GetCIDFromGUID(destGUID) == 3410 and bit.band(sourceFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 and
		self:IsInCombat() then
		if sourceGUID ~= UnitGUID("player") then
			if self.Options.Zrec and self:GetStage() == 1 then
				DBM.Arrow:ShowRunTo(sourceName, 0, 0)
			end
		end
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE
function mod:SWING_DAMAGE(sourceGUID, sourceName, sourceFlags, destGUID, destName)

	if self:GetCIDFromGUID(destGUID) == 3410 and bit.band(sourceFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 and
		self:IsInCombat() then
		if sourceGUID ~= UnitGUID("player") then
			if self.Options.Zrec and self:GetStage() == 1 then
				DBM.Arrow:ShowRunTo(sourceName, 0, 0)
			end
		end
	end

end

mod.SWING_MISSED = mod.SWING_DAMAGE

local stage
function mod:UNIT_HEALTH(uId)
	local hp = self:GetUnitCreatureId(uId) == 18805 and DBM:GetBossHP(18805) or nil
	stage = self:GetStage()

	if hp and stage then
		if hp < 40 and self:IsDifficulty("heroic25") and stage == 1 then
			DBM.Arrow:Hide()
			self:SetStage(2)
			timerAdds:Cancel()
		elseif hp < 20 and self:IsDifficulty("normal25") and stage == 1 then
			self:SetStage(2)
			timerAdds:Cancel()
		end
	end

end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Alar.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Alar", addon)

local CL = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(19514)
mod:RegisterCombat("combat", 19514)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 34229 35181 308640",
	"SPELL_CAST_START 34342 46599 308638 308987 308633 308671 308663 308664 308665 308666",
	"SPELL_HEAL 34342",
	"UNIT_HEALTH"
)

local warnPlatSoon    = mod:NewAnnounce("WarnPlatSoon", 3, 46599)
local warnFeatherSoon = mod:NewSoonAnnounce(34229, 4)
local warnBombSoon    = mod:NewSoonAnnounce(35181, 3)
local warnBomb        = mod:NewTargetAnnounce(35181, 3)

local specWarnBomb = mod:NewSpecialWarningYou(35181)

local timerNextPlat    = mod:NewTimer(43, "TimerNextPlat", 46599)
local timerFeather     = mod:NewCastTimer(10, 34229)
local timerNextFeather = mod:NewCDTimer(180, 34229)
local timerNextCharge  = mod:NewCDTimer(20, 35412)
local timerNextBomb    = mod:NewCDTimer(46, 35181)

local berserkTimer = mod:NewBerserkTimer(360)

local specWarnPhase2Soon    = mod:NewSpecialWarning("WarnPhase2Soon", 1)
local specWarnPhase2        = mod:NewSpecialWarning("WarnPhase2", 1)
local specWarnFlamefall     = mod:NewSpecialWarningSpell(308987, nil, nil, nil, 1, 2)
local specWarnAnimated      = mod:NewSpecialWarningSpell(308633, nil, nil, nil, 1, 2)
local specWarnFireSign      = mod:NewSpecialWarningSpell(308638, nil, nil, nil, 1, 2)
local specWarnPhoenixScream = mod:NewSpecialWarningSpell(308671, nil, nil, nil, 1, 2)

local timerAnimatedCD      = mod:NewCDTimer(70, 308633, nil, "Healer", nil, 5, nil, CL.HEALER_ICON)
local timerFireSignCD      = mod:NewCDTimer(39, 308638, nil, "Healer", nil, 5, nil, CL.HEALER_ICON)
local timerFlamefallCD     = mod:NewCDTimer(31, 308987, nil, nil, nil, 1, nil, CL.DEADLY_ICON)
local timerPhoenixScreamCD = mod:NewCDTimer(20, 308671, nil, nil, nil, 1, nil, CL.HEROIC_ICON)

local timerAnimatedCast      = mod:NewCastTimer(2, 308633, nil, nil, nil, 2)
local timerFireSignCast      = mod:NewCastTimer(1, 308638, nil, nil, nil, 2)
local timerFlamefallCast     = mod:NewCastTimer(5, 308987, nil, nil, nil, 2, nil, CL.DEADLY_ICON, nil, 1, 5)
local timerPhase2Cast        = mod:NewCastTimer(20, 308640, nil, nil, nil, 1, nil, CL.DEADLY_ICON)

local timerPhoenixScreamCast = mod:NewCastTimer(2, 308671, nil, nil, nil, 6, nil, CL.HEROIC_ICON)
local timerScatteringCast    = mod:NewCastTimer(20, 308663)
local timerWeaknessCast      = mod:NewCastTimer(20, 308664)
local timerFuryCast          = mod:NewCastTimer(20, 308665)
local timerFatigueCast       = mod:NewCastTimer(20, 308666)

mod:AddSetIconOption("SetIconOnAlar", 308663, true, true, { 2, 6, 7, 8 })
mod:AddBoolOption("FeatherIcon")
mod:AddBoolOption("YellOnFeather", true, "announce")
mod:AddBoolOption("FeatherArrow")

mod.vb.phase = 0

local warned_preP1 = false

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 19514, "Al'ar")

	self:SetStage(1)
	if mod:IsDifficulty("heroic25") then
		timerAnimatedCD:Start()
		timerFireSignCD:Start()
		timerFlamefallCD:Start()
		berserkTimer:Start(444)
		warned_preP1 = false
	else
		berserkTimer:Start()
		timerNextPlat:Start(39)
		timerNextFeather:Start()
		warnPlatSoon:Schedule(36)
		warnFeatherSoon:Schedule(169)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 19514, "Al'ar", wipe)
end

function mod:Platform()
	timerNextPlat:Start()
	warnPlatSoon:Schedule(33)
	self:UnscheduleMethod("Platform")
	self:ScheduleMethod(36, "Platform")
end

function mod:SPELL_HEAL(_, _, _, _, _, _, spellId)
	if spellId == 34342 then
		self:SetStage(2)
		specWarnPhase2:Show()
		berserkTimer:Cancel()
		berserkTimer:Start(480)
		timerNextBomb:Start(30)
		timerNextPlat:Cancel()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 34229 then
		timerFeather:Start()
		timerNextFeather:Start()
		timerNextPlat:Cancel()
		timerNextPlat:Schedule(10)
		self:UnscheduleMethod("Platform")
		self:ScheduleMethod(46, "Platform")
	elseif spellId == 35181 then
		warnBomb:Show(args.destName)
		timerNextBomb:Start()
		if args:IsPlayer() then
			specWarnBomb:Show()
		end
	elseif spellId == 308640 then
		timerPhase2Cast:Start()
		specWarnPhase2:Show()
		berserkTimer:Cancel()
		berserkTimer:Start(500)
		self:SetStage(2)
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 34342 then
		timerFeather:Cancel()
		timerNextFeather:Cancel()
		timerNextPlat:Cancel()
		self:UnscheduleMethod("Platform")
		warnPlatSoon:Cancel()
		warnFeatherSoon:Cancel()
		timerNextCharge:Start()
		timerNextBomb:Start()
		warnBombSoon:Schedule(43)
	elseif spellId == 46599 then
		timerNextPlat:Start(33)
	elseif spellId == 308638 then
		specWarnFireSign:Show()
		timerFireSignCD:Start()
		timerFireSignCast:Start()
	elseif spellId == 308987 then
		specWarnFlamefall:Show()
		timerFlamefallCD:Start()
		timerFlamefallCast:Start()
	elseif spellId == 308633 then
		specWarnAnimated:Show()
		timerAnimatedCD:Start()
		timerAnimatedCast:Start()

	elseif spellId == 308671 then
		timerPhoenixScreamCast:Start()
		timerPhoenixScreamCD:Start()
		specWarnPhoenixScream:Show()
	elseif spellId == 308663 then
		timerScatteringCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 7, 1, 0.1, 20, "SetIconOnAlar")
		end
	elseif spellId == 308664 then
		timerWeaknessCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 6, 1, 0.1, 20, "SetIconOnAlar")
		end
	elseif spellId == 308665 then
		timerFuryCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 2, 1, 0.1, 20, "SetIconOnAlar")
		end
	elseif spellId == 308666 then
		timerFatigueCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 8, 1, 0.1, 20, "SetIconOnAlar")
		end
	end
end

function mod:UNIT_HEALTH(uId)
		if not warned_preP1 and self:GetUnitCreatureId(uId) == 19514 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.07 then
		warned_preP1 = true
		specWarnPhase2Soon:Show()
		end
end
end
loadModule(pack.modId, pack.private)
end

-- KaelThas.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("KaelThas", addon)
local L   = mod:GetLocalizedStrings()

local CL  = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(19622)
mod:RegisterCombat("combat")

mod:SetUsedIcons(5, 6, 7, 8)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL",
	"CHAT_MSG_MONSTER_EMOTE"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 35941 40636 37036 308742 308732 308790",
	"SPELL_AURA_APPLIED 36797 308732 308741 308750 308756 308797 308749",
	"SPELL_AURA_APPLIED_DOSE 36797 308732 308741 308750 308756 308797 308749",
	"UNIT_TARGET",
	"UNIT_DIED",
	"SPELL_AURA_REMOVED 308750 36797 308797 308749",
	"SPELL_CAST_SUCCESS 36797 37018 36723 308749 308743 36815 36731 308734"
)
local warnPhase           = mod:NewAnnounce("WarnPhase", 1)
local warnNextAdd         = mod:NewAnnounce("WarnNextAdd", 2)
local warnTalaTarget      = mod:NewAnnounce("WarnTalaTarget", 4)
local warnConflagrateSoon = mod:NewSoonAnnounce(37018, 2)
local warnConflagrate     = mod:NewTargetAnnounce(37018, 4)
local warnBombSoon        = mod:NewSoonAnnounce(37036, 2)
local warnBarrierSoon     = mod:NewSoonAnnounce(36815, 2)
local warnPhoenixSoon     = mod:NewSoonAnnounce(36723, 2)
local warnMCSoon          = mod:NewSoonAnnounce(36797, 2)
local warnMC              = mod:NewTargetAnnounce(36797, 3)
local warnGravitySoon     = mod:NewSoonAnnounce(35941, 2)

local specWarnTalaTarget  = mod:NewSpecialWarning("SpecWarnTalaTarget")

local timerNextAdd        = mod:NewTimer(30, "TimerNextAdd", "Interface\\Icons\\Spell_Nature_WispSplode", nil, nil, 2)
local timerPhase3         = mod:NewTimer(123, "TimerPhase3", "Interface\\Icons\\Spell_Shadow_AnimateDead", nil, nil, 2)
local timerPhase4         = mod:NewTimer(180, "TimerPhase4", 34753, nil, nil, 2)
local timerKeltacCD       = mod:NewTimer(32, "Keltac", 2457, nil, nil, 2)
local timerTalaTarget     = mod:NewTimer(8.5, "TimerTalaTarget", "Interface\\Icons\\Spell_Fire_BurningSpeed")
local timerRoarCD         = mod:NewCDTimer(31, 40636, nil, nil, nil, 3)
local timerConflagrateCD  = mod:NewCDTimer(20, 37018, nil, nil, nil, 3)
local timerBombCD         = mod:NewCDTimer(25, 37036, nil, nil, nil, 3)
local timerFlameStrike    = mod:NewCDTimer(35, 36731, nil, nil, nil, 3)

local timerBarrierCD      = mod:NewCDTimer(70, 36815, nil, nil, nil, 3)
local timerPhoenixCD      = mod:NewCDTimer(55, 36723, nil, nil, nil, 1, nil, CL.DAMAGE_ICON)
local timerMCCD           = mod:NewCDTimer(70, 36797, nil, nil, nil, 3)

local timerGravity        = mod:NewBuffFadesTimer(32.5, 35941, nil, nil, nil, 4, nil, CL.DEADLY_ICON, nil, 2, 5)
local timerGravityCD      = mod:NewCDTimer(90, 35941, nil, nil, nil, 4, nil, CL.DEADLY_ICON, nil, 2, 4)

local warnAvenger         = mod:NewTargetAnnounce(308743, 4)
local specAvenger         = mod:NewSpecialWarningYou(308743)
local specwarnVzriv       = mod:NewSpecialWarningYou(308797, nil, nil, nil, 4, 5)
local specAvengerNear     = mod:NewSpecialWarning("StopCastingNear")
local warnFurious         = mod:NewStackAnnounce(308732, 2, nil, "Tank|Healer")
local warnJustice         = mod:NewStackAnnounce(308741, 2, nil, "Tank|Healer")
local warnIsc             = mod:NewStackAnnounce(308756, 2, nil, "Tank|Healer")
local warnShadow          = mod:NewSpellAnnounce(308742, 2)
local warnBomb            = mod:NewTargetAnnounce(308750, 2)
local warnVzriv           = mod:NewTargetAnnounce(308797, 2)
local yellvzriv           = mod:NewYell(308797)

local specWarnBomb        = mod:NewSpecialWarningClose(308750)
local specWarnCata        = mod:NewSpecialWarningRun(308790)

local timerFuriousCD  = mod:NewCDTimer(7, 308732, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerAxeCD      = mod:NewCDTimer(22, 308734, nil, nil, nil, 1)
local timerFurious    = mod:NewTargetTimer(30, 308732, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerJusticeCD  = mod:NewCDTimer(9, 308741, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerJustice    = mod:NewTargetTimer(30, 308741, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerIsc        = mod:NewTargetTimer(15, 308756, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerIscCD      = mod:NewCDTimer(6, 308756, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerShadowCD   = mod:NewCDTimer(17, 308742, nil, nil, nil, 4)
local timerBombhmCD   = mod:NewCDTimer(35, 308749, nil, nil, nil, 1)
local timerCataCD     = mod:NewCDTimer(126, 308790, nil, nil, nil, 2)
local timerCataCast   = mod:NewCastTimer(8, 308790, nil, nil, nil, 2)
local timerVzrivCD    = mod:NewCDTimer(115, 308797, nil, nil, nil, 3)
local timerVzrivCast  = mod:NewCastTimer(5, 308797, nil, nil, nil, 3)
local timerAvengerS   = mod:NewCDTimer(22, 308743, nil, nil, nil, 3)
local berserkTimer    = mod:NewBerserkTimer(392)

DBM.MindControl:Register(mod, 36797)
mod:AddBoolOption("SetIconOnMC", true)
mod:AddBoolOption("SayBoom", true)
mod:AddBoolOption("BoomIcon", true)
mod:AddBoolOption("SayBomb", true)
mod:AddBoolOption("SetIconOnBombTargets", true)
mod:AddBoolOption("RangeFrame", true)
mod:AddBoolOption("AvengerLatencyCheck", false)
mod:AddBoolOption("Avenger", true)
mod:AddBoolOption("YellOnAvenger", true)
mod:AddNamePlateOption("Nameplate1", 308749, true)
mod:AddNamePlateOption("Nameplate2", 308797, true)

local dominateMindTargets = {}
local DeadTelon = false
local axe = true
local BombTargets = {}
local BombIcons = 8

function mod:AxeIcon()
	for i = 1, GetNumRaidMembers() do
		if UnitName("raid" .. i .. "target") == L.Axe then
			axe = false
			SetRaidTarget("raid" .. i .. "target", 8)
			break
		end
	end
end

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 19622, "Kael'thas Sunstrider")
	self:SetStage(1)
	axe = true
	DeadTelon = false
	warnPhase:Show(L.WarnPhase1)
	timerNextAdd:Start(L.NamesAdds["Thaladred"])
	table.wipe(dominateMindTargets)
	if mod:IsDifficulty("heroic25") then
		timerAxeCD:Start(52)
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 19622, "Kael'thas Sunstrider", wipe)
	DBM.RangeCheck:Hide()
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	if msg:match(L.TalaTarget) then
		local target = msg:sub(29, -3) or "Unknown"
		warnTalaTarget:Show(target)
		timerTalaTarget:Start(target)
		if target == UnitName("player") then
			specWarnTalaTarget:Show()
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if mod:IsDifficulty("heroic25") then
		if msg == L.YellSang or msg:find(L.YellSang) then
			timerTalaTarget:Cancel()
			warnNextAdd:Show(L.NamesAdds["Lord Sanguinar"])
			timerNextAdd:Start(12.5, L.NamesAdds["Lord Sanguinar"])
			timerFuriousCD:Cancel()
			timerFurious:Cancel()
			timerAxeCD:Cancel()
			timerAvengerS:Start(34.5)
		elseif msg == L.YellCaper or msg:find(L.YellCaper) then
			timerRoarCD:Cancel()
			timerAvengerS:Cancel()
			timerShadowCD:Cancel()
			timerJusticeCD:Cancel()
			timerJustice:Cancel()
			timerBombhmCD:Start(41)
			warnNextAdd:Show(L.NamesAdds["Capernian"])
			timerNextAdd:Start(7, L.NamesAdds["Capernian"])
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(10)
			end
		elseif msg == L.YellTelon or msg:find(L.YellTelon) then
			if self.Options.RangeFrame then
				DBM.RangeCheck:Hide()
			end
			timerBombhmCD:Cancel()
			warnConflagrateSoon:Cancel()
			timerConflagrateCD:Cancel()
			warnNextAdd:Show(L.NamesAdds["Telonicus"])
			timerNextAdd:Start(8.4, L.NamesAdds["Telonicus"])
		elseif msg == L.YellPhase3 or msg:find(L.YellPhase3) then
			self:SetStage(3)
			warnPhase:Show(L.WarnPhase3)
			timerPhase4:Start(210)
			timerBombhmCD:Start(39)
			timerAxeCD:Start(28)
			timerAvengerS:Start(28)
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(10)
			end
		elseif msg == L.YellPhase4 or msg:find(L.YellPhase4) then
			self:SetStage(4)
			warnPhase:Show(L.WarnPhase4)
			timerPhase4:Cancel()
			if self.Options.RangeFrame then
				DBM.RangeCheck:Hide()
			end
		elseif msg == L.YellPhase5 or msg:find(L.YellPhase5) then
			self:SetStage(5)
			warnPhase:Show(L.WarnPhase5)
			timerKeltacCD:Start()
			timerVzrivCD:Start(82)
			timerCataCD:Start(92)
			timerGravityCD:Start(122)
		end
	else
		if msg == L.YellSang or msg:find(L.YellSang) then
			timerTalaTarget:Cancel()
			warnNextAdd:Show(L.NamesAdds["Lord Sanguinar"])
			timerNextAdd:Start(12.5, L.NamesAdds["Lord Sanguinar"])
			timerRoarCD:Start(33)
		elseif msg == L.YellCaper or msg:find(L.YellCaper) then
			timerRoarCD:Cancel()
			warnNextAdd:Show(L.NamesAdds["Capernian"])
			timerNextAdd:Start(7, L.NamesAdds["Capernian"])
			DBM.RangeCheck:Show(10)
		elseif msg == L.YellTelon or msg:find(L.YellTelon) then
			DBM.RangeCheck:Hide()
			warnConflagrateSoon:Cancel()
			timerConflagrateCD:Cancel()
			warnNextAdd:Show(L.NamesAdds["Telonicus"])
			timerNextAdd:Start(8.4, L.NamesAdds["Telonicus"])
			warnBombSoon:Schedule(13)
			timerBombCD:Start(18)
		elseif msg == L.YellPhase2 or msg:find(L.YellPhase2) then
			self:SetStage(2)
			warnBombSoon:Cancel()
			timerBombCD:Cancel()
			warnPhase:Show(L.WarnPhase2)
			timerPhase3:Start()
		elseif msg == L.YellPhase3 or msg:find(L.YellPhase3) then
			self:SetStage(3)
			warnPhase:Show(L.WarnPhase3)
			timerPhase4:Start()
			timerRoarCD:Start()
			warnBombSoon:Schedule(10)
			timerBombCD:Start(15)
			DBM.RangeCheck:Show(10)
		elseif msg == L.YellPhase4 or msg:find(L.YellPhase4) then
			self:SetStage(4)
			berserkTimer:Start()
			warnPhase:Show(L.WarnPhase4)
			timerPhase4:Cancel()
			DBM.RangeCheck:Hide()
			timerRoarCD:Cancel()
			warnBombSoon:Cancel()
			timerBombCD:Cancel()
			warnConflagrateSoon:Cancel()
			timerConflagrateCD:Cancel()
			timerMCCD:Start(40)
			timerBarrierCD:Start(60)
			timerPhoenixCD:Start(45)
			warnBarrierSoon:Schedule(55)
			warnPhoenixSoon:Schedule(40)
			warnMCSoon:Schedule(35)
		elseif msg == L.YellPhase5 or msg:find(L.YellPhase5) then
			self:SetStage(5)
			warnPhase:Show(L.WarnPhase5)
			timerMCCD:Cancel()
			timerPhoenixCD:Cancel()
			warnMCSoon:Cancel()
			timerGravityCD:Start()
			timerPhoenixCD:Start(112)
			warnGravitySoon:Schedule(106)
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(35941) then
		if mod:IsDifficulty("heroic25") then
			timerGravity:Start(63)
			timerGravityCD:Start(150)
		else
			timerGravity:Start()
			timerGravityCD:Start()
			warnGravitySoon:Schedule(85)
		end
	elseif args:IsSpellID(40636) then
		timerRoarCD:Start()
	elseif args:IsSpellID(37036) then
		warnBombSoon:Schedule(20)
		timerBombCD:Start()
	elseif args:IsSpellID(308742) then
		timerShadowCD:Start()
		warnShadow:Schedule(0)
	elseif args:IsSpellID(308732) then
		timerFuriousCD:Start()
	elseif args:IsSpellID(308790) then
		timerCataCD:Start()
		timerCataCast:Start()
		specWarnCata:Show()
		DBM.RangeCheck:Show(40, GetRaidTargetIndex)
		self:ScheduleMethod(10, "Timer")
	end
end

function mod:Timer()
	DBM.RangeCheck:Hide()
end

local function announceControl(self)
	warnMC:Show(table.concat(dominateMindTargets, "<, >"))
	if self.Options.SetIconOnMC then
		table.sort(dominateMindTargets, function(a, b) return DBM:GetRaidSubgroup(a) < DBM:GetRaidSubgroup(b) end)
		for i, name in ipairs(dominateMindTargets) do
			self:SetIcon(name, 9 - i, 12)
		end
	end
	table.wipe(dominateMindTargets)
end

local function mindControl(self, name)
	if self:AntiSpam(2, 36797) then
		timerMCCD:Start()
		warnMCSoon:Cancel()
		warnMCSoon:Schedule(65)
	end
	if not name or tContains(dominateMindTargets, name) then return end
	if #dominateMindTargets == 0 then self:Schedule(0.3, announceControl, self) end
	dominateMindTargets[#dominateMindTargets + 1] = name
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(37018) then
		warnConflagrate:Show(args.destName)
		warnConflagrateSoon:Cancel()
		warnConflagrateSoon:Schedule(16)
		timerConflagrateCD:Start()
	elseif args:IsSpellID(36723) then
		timerPhoenixCD:Start(self:GetStage() == 5 and 80 or 55)
		warnPhoenixSoon:Schedule(self:GetStage() == 5 and 75 or 55)
	elseif args:IsSpellID(308749) then
		timerBombhmCD:Start()
	elseif args:IsSpellID(308743) then
		timerAvengerS:Start()
		if self.Options.AvengerLatencyCheck then
			self:ScheduleMethod(0.1, "OldAvengerTarget")
		else
			self:ScheduleMethod(0.1, "AvengerTarget")
		end
	elseif args:IsSpellID(36815) then
		timerBarrierCD:Start()
		warnBarrierSoon:Schedule(65)
	elseif args:IsSpellID(36731) then
		timerFlameStrike:Start()
	elseif args:IsSpellID(308734) then
		timerAxeCD:Start()
	elseif args:IsSpellID(36797) then
		mindControl(self, args.destName)
	end
end

function mod:AvengerTarget()
	local target = self:GetBossTarget(20060)
	if not target then return end
	if mod:LatencyCheck() then
		self:SendSync("Avenger", target)
	end
end

function mod:OldAvengerTarget()
	local targetname = self:GetBossTarget()
	if not targetname then return end
	warnAvenger:Show(targetname)
	if targetname == UnitName("player") then
		specAvenger:Show(targetname)
		if self.Options.YellOnAvenger then
			SendChatMessage(L.YellAvenger, "Say")
		end
	elseif targetname then
		local uId = DBM:GetRaidUnitId(targetname)
		if uId then
			local inRange = CheckInteractDistance(uId, 2)
			local x, y = GetPlayerMapPosition(uId)
			if x == 0 and y == 0 then
				SetMapToCurrentZone()
				x, y = GetPlayerMapPosition(uId)
			end
			if inRange then
				specAvengerNear:Show()
				if self.Options.Avenger then
					DBM.Arrow:ShowRunAway(x, y, 15, 5)
				end
			end
		end
	end
end

function mod:OnSync(msg, target)
	if msg == "Avenger" then
		if not self.Options.AvengerLatencyCheck then
			warnAvenger:Show(target)
			if target == UnitName("player") then
				specAvenger:Show()
				if self.Options.YellOnAvenger then
					SendChatMessage(L.YellAvenger, "Say")
				end
			elseif target then
				local uId = DBM:GetRaidUnitId(target)
				if uId then
					local inRange = CheckInteractDistance(uId, 2)
					local x, y = GetPlayerMapPosition(uId)
					if x == 0 and y == 0 then
						SetMapToCurrentZone()
						x, y = GetPlayerMapPosition(uId)
					end
					if inRange then
						specAvengerNear:Show()
						if self.Options.Avenger then
							DBM.Arrow:ShowRunAway(x, y, 15, 5)
						end
					end
				end
			end
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(308732) then
		warnFurious:Show(args.destName, args.amount or 1)
		timerFurious:Start(args.destName)
		timerFuriousCD:Start()
	elseif args:IsSpellID(308741) then
		timerJusticeCD:Start()
		warnJustice:Show(args.destName, args.amount or 1)
		timerJustice:Start(args.destName)
	elseif args:IsSpellID(308750) then
		BombTargets[#BombTargets + 1] = args.destName
		if args:IsPlayer() then
			if self.Options.SayBomb then
				SendChatMessage(L.YellBomb, "SAY")
			end
		else
			local uId = DBM:GetRaidUnitId(args.destName)
			if uId then
				if CheckInteractDistance(uId, 3) then
					specWarnBomb:Show(args.destName)
				end
			end
		end
		if self.Options.SetIconOnBombTargets then

			BombIcons = BombIcons - 1

			self:SetSortedIcon("roster", args.destName, 7, 8)

		end
		if #BombTargets >= 2 then
			warnBomb:Show(table.concat(BombTargets, "<, >"))
			table.wipe(BombTargets)
			BombIcons = 8
		end
	elseif args:IsSpellID(308749) then
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 308749)
		end
	elseif args:IsSpellID(308756) then
		warnIsc:Show(args.destName, args.amount or 1)
		timerIsc:Start(args.destName)
		timerIscCD:Start()
	elseif args:IsSpellID(308797) then
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 308797)
		end
		timerVzrivCD:Start()
		timerVzrivCast:Start()
		warnVzriv:Show(args.destName)
		if self.Options.BoomIcon then
			self:SetIcon(args.destName, 8, 5)
		end
		if args:IsPlayer() then
			specwarnVzriv:Show()
			yellvzriv:Yell()
		end
	elseif args:IsSpellID(36797) then
		mindControl(self, args.destName)
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(308750) then
		if self.Options.SetIconOnBombTargets then
			self:RemoveIcon(args.destName)
		end
	elseif args:IsSpellID(36797) and self.Options.SetIconOnMC then
		self:RemoveIcon(args.destName)
	elseif args:IsSpellID(308749) then
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 308749)
		end
	elseif args:IsSpellID(308797) then
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 308797)
		end
	end
end

function mod:UNIT_TARGET()
	if axe then
		self:AxeIcon()
	end
end

function mod:UNIT_DIED(args)
	if self:GetCIDFromGUID(args.destGUID) == 20063 and mod:IsDifficulty("heroic25") and not DeadTelon then
		timerPhase3:Start(33)
		DeadTelon = true
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Trash.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Trash", addon)

mod:SetRevision("20261220000000")

mod:SetCreatureID(20045)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat("SPELL_AURA_APPLIED 37135")
local warnKontr = mod:NewTargetAnnounce(37135, 4)

local KontrTargets = {}

local function Kontr()
	warnKontr:Show(table.concat(KontrTargets, "<, >"))
	table.wipe(KontrTargets)
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(37135) then
		KontrTargets[#KontrTargets + 1] = args.destName
		self:Unschedule(Kontr)
		self:Schedule(0.1, Kontr, self)
	end
end
end
loadModule(pack.modId, pack.private)
end
