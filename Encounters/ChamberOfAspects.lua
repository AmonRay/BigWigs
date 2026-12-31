-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-ChamberOfAspects", kind = "RAID",
  name = ru and "Палата Аспектов" or "Chamber of Aspects",
  mapId = {532, 610, 925},
  zone = ru and {"Обсидиановое святилище", "Рубиновое святилище", "Бронзовое святилище"} or {"The Obsidian Sanctum", "The Ruby Sanctum", "The Bronze Sanctum"},
  subTabs = ru and {"Обсидиановое святилище", "Рубиновое святилище", "Бронзовое Святилище"} or {"The Obsidian Sanctum", "The Ruby Sanctum", "The Bronze Sanctum"},
  zonesEN = {"The Obsidian Sanctum", "The Ruby Sanctum", "The Bronze Sanctum"}, zonesRU = {"Обсидиановое святилище", "Рубиновое святилище", "Бронзовое святилище"},
})

-- localization.en.lua
do
local function loadModule(...)
local L
local DBML = DBM_CORE_L

L = DBM:GetModLocalization("Shadron")

L:SetGeneralLocalization({
	name = "Shadron"
})

L = DBM:GetModLocalization("Tenebron")

L:SetGeneralLocalization({
	name = "Tenebron"
})

L = DBM:GetModLocalization("Vesperon")

L:SetGeneralLocalization({
	name = "Vesperon"
})

L = DBM:GetModLocalization("Sartharion")

L:SetGeneralLocalization({
	name = "Sartharion"
})

L:SetWarningLocalization({
	WarningTenebron			= "Tenebron incoming",
	WarningShadron			= "Shadron incoming",
	WarningVesperon			= "Vesperon incoming",
	WarningFireWall			= "Fire Wall",
	WarningWhelpsSoon		= "Tenebron Whelps Soon",
	WarningPortalSoon		= "Shadron Portal Soon",
	WarningReflectSoon		= "Vesperon Reflect Soon",
	WarningVesperonPortal	= "Vesperon's portal",
	WarningTenebronPortal	= "Tenebron's portal",
	WarningShadronPortal	= "Shadron's portal"
})

L:SetTimerLocalization({
	TimerTenebron			= "Tenebron arrives",
	TimerShadron			= "Shadron arrives",
	TimerVesperon			= "Vesperon arrives",
	TimerTenebronWhelps		= "Tenebron Whelps",
	TimerShadronPortal		= "Shadron Portal",
	TimerVesperonPortal		= "Vesperon Portal",
	TimerVesperonPortal2	= "Vesperon Portal 2"
})

L:SetOptionLocalization({
	AnnounceFails			= "Post player fails for Fire Wall and Shadow Fissure to raid chat<br/>(requires announce to be enabled and leader/promoted status)",
	TimerTenebron			= "Show timer for Tenebron's arrival",
	TimerShadron			= "Show timer for Shadron's arrival",
	TimerVesperon			= "Show timer for Vesperon's arrival",
	TimerTenebronWhelps		= "Show timer for Tenebron Whelps",
	TimerShadronPortal		= "Show timer for Shadron Portal",
	TimerVesperonPortal		= "Show timer for Vesperon Portal",
	TimerVesperonPortal2	= "Show timer for Vesperon Portal 2",
	WarningFireWall			= "Show special warning for Fire Wall",
	WarningTenebron			= "Announce Tenebron incoming",
	WarningShadron			= "Announce Shadron incoming",
	WarningVesperon			= "Announce Vesperon incoming",
	WarningWhelpsSoon		= "Announce Tenebron Whelps soon",
	WarningPortalSoon		= "Announce Shadron Portal soon",
	WarningReflectSoon		= "Announce Vesperon Reflect soon",
	WarningTenebronPortal	= "Show special warning for Tenebron's portal",
	WarningShadronPortal	= "Show special warning for Shadron's portal",
	WarningVesperonPortal	= "Show special warning for Vesperon's portal"
})

L:SetMiscLocalization({
	Wall			= "The lava surrounding %s churns!",
	Portal			= "%s begins to open a Twilight Portal!",
	NameTenebron	= "Tenebron",
	NameShadron		= "Shadron",
	NameVesperon	= "Vesperon",
	FireWallOn		= "Fire Wall: %s",
	VoidZoneOn		= "Shadow Fissure: %s",
	VoidZones		= "Shadow Fissure fails (this try): %s",
	FireWalls		= "Fire Wall fails (this try): %s"
})

L = DBM:GetModLocalization("Baltharus")

L:SetGeneralLocalization({
	name = "Baltharus the Warborn"
})

L:SetWarningLocalization({
	WarningSplitSoon	= "Split soon"
})

L:SetOptionLocalization({
	WarningSplitSoon	= "Show pre-warning for Split"
})

L = DBM:GetModLocalization("Saviana")

L:SetGeneralLocalization({
	name = "Saviana Ragefire"
})

L = DBM:GetModLocalization("Zarithrian")

L:SetGeneralLocalization({
	name = "General Zarithrian"
})

L:SetWarningLocalization({
	WarnAdds	= "New adds",
	warnCleaveArmor	= "%s on >%s< (%s)"
})

L:SetTimerLocalization({
	TimerAdds	= "New adds",
	AddsArrive	= "Adds arrive in"
})

L:SetOptionLocalization({
	WarnAdds		= "Announce new adds",
	TimerAdds		= "Show timer for new adds",
	AddsArrive		= "Show timer for adds arrival",
	CancelBuff		= "Remove $spell:10278 and $spell:642 if used to remove $spell:74367",
	warnCleaveArmor	= DBM_CORE_L.AUTO_ANNOUNCE_OPTIONS.spell:format(74367)
})

L:SetMiscLocalization({
	SummonMinions	= "Turn them to ash, minions!"
})

L = DBM:GetModLocalization("Halion")

L:SetGeneralLocalization({
	name = "Halion the Twilight Destroyer"
})

L:SetWarningLocalization({
	TwilightCutterCast	= "Casting Twilight Cutter: 5 sec"
})

L:SetOptionLocalization({
	WhisperOnConsumption = "Whisper players affected by Fiery Combustion or Soul Consumption",
	TwilightCutterCast		= "Show warning when $spell:74769 is being cast",
	AnnounceAlternatePhase	= "Show warnings/timers for phase you aren't in as well",
	SetIconOnConsumption	= "Set icons on $spell:74562 or $spell:74792 targets"
})

L:SetMiscLocalization({
	NormalHalion = "Physical Halion",
	TwilightHalion = "Twilight Halion",
	WhisperConsumption = "Soul Consumption on you! Run to the wall!",
	WhisperCombustion = "Fiery Combustion on you! Run to the wall!",
	Halion					= "Halion",
	PhysicalRealm			= "Physical Realm",
	MeteorCast				= "The heavens burn!",
	Phase2					= "You will find only suffering within the realm of twilight! Enter if you dare!",
	Phase3					= "I am the light and the darkness! Cower, mortals, before the herald of Deathwing!",
	twilightcutter			= "Beware the shadow!",
	Kill					= "Relish this victory, mortals, for it will be your last. This world will burn with the master's return!"
})

L = DBM:GetModLocalization("Imporus")

L:SetGeneralLocalization{
	name = "Imporus"
}

L:SetMiscLocalization{
	YellCrash			= "Temporal Bolt is targeting me!",
}

L:SetWarningLocalization{
	BurningTimeSoon				="Burning Time soon",
	RezonansSoon				="Resonance soon"
}

L:SetOptionLocalization{
	SetIconOnTemporalBeat			= "Set raid icons on $spell:316519 targets",
	YellOnTemporalCrash				= "Yell when targeted by $spell:316519",
	RezonansSoon 					= "Warn before $spell:316523",
	BossHealthFrame					= "Show boss health",
	RangeFrame						= "Show the range frame (10 yards)",
	BurningTimeSoon 				= "Warn before $spell:316526"
}

L = DBM:GetModLocalization("Elonus")

L:SetGeneralLocalization{
	name = "Elonus"
}

L:SetWarningLocalization{
	WarningReplicaSpawned = "An image of Elonus has appeared!",
	WarningReplicaSpawnedSoon = "Image of Elonus soon"
}

L:SetOptionLocalization{
	AnnounceReverCasc			= "Announce $spell:312208 targets in raid chat",
	AnnounceTempCasc			= "Announce $spell:312206 targets in raid chat",
	AnnounceErap				= "Announce $spell:312204 targets in raid chat",
	WarningReplicaSpawned		= "Warn when an image of Elonus appears",
	RangeFrame					= "Show the range frame (6 yards)",
	TempCascIcon 				= DBML.AUTO_ICONS_OPTION_TARGETS:format(312206),
	BossHealthFrame				= "Show boss health"
}

L:SetMiscLocalization{
	RevCasc				= "Reverse Cascade {rt%d} on %s",
	Erapc				= "Power Word: Erase {rt%d} on %s",
	CollapsingStar			= "Image of Elonus",
	IncinerateTarget		= "Shield",
	TempCasc			= "Temporal Cascade {rt%d} on %s"
}

L = DBM:GetModLocalization("Murozond")

L:SetGeneralLocalization{
	name           = "Murozond"
}

L:SetWarningLocalization({
	EndofTimeSoonEnd = "End Time fades in 5 seconds",
	PrePhase = "Stage change soon",
	Cernsfera = "Catch the black orb",
	BelayaSfera = "Catch the white orb",
	Perebejkai = "Move to the opposite side"
})

L:SetOptionLocalization({
	AnnounceOrb = "Warn which orb to catch",
	EndofTimeSoonEnd = "Warn when $spell:313122 is about to end",
	Cernsfera = "Warn to catch the black orb",
	BelayaSfera = "Warn to catch the white orb",
	Perebejkai = "Warn to move to the opposite side",
	BossHealthFrame		= "Show boss health",
	AnnounceFails		= "Announce $spell:317255 targets in raid chat (raid leader or assistant)",
	GibVr				= "Show the cast timer for $spell:317258 (healers)",
	AnnounceFear		= "Say a warning before fear (melee)"
})

L:SetMiscLocalization({
	Ref1 = "Watch your spells",
	Ref2 = "What does not kill me",
	Ref3 = "Can you react in time",
	FearSoon = "Fear soon!",
	FearOn	= "Fear on %s",
	Fear		= "Feared this fight: %s"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L
local DBML = DBM_CORE_L

L = DBM:GetModLocalization("Shadron")

L:SetGeneralLocalization({
	name = "Шадрон"
})

L = DBM:GetModLocalization("Tenebron")

L:SetGeneralLocalization({
	name = "Тенеброн"
})

L = DBM:GetModLocalization("Vesperon")

L:SetGeneralLocalization({
	name = "Весперон"
})

L = DBM:GetModLocalization("Sartharion")

L:SetGeneralLocalization({
	name = "Сартарион"
})

L:SetWarningLocalization({
	WarningTenebron       = "Прибытие Тенеброна",
	WarningShadron        = "Прибытие Шадрона",
	WarningVesperon       = "Прибытие Весперона",
	WarningFireWall       = "Огненная стена",
	WarningWhelpsSoon     = "Скоро дракончики тенеброна",
	WarningPortalSoon     = "Скоро портал Шадрон",
	WarningReflectSoon    = "Весперон: Скоро отражение",
	WarningVesperonPortal = "Портал Весперона",
	WarningTenebronPortal = "Портал Тенеброна",
	WarningShadronPortal  = "Портал Шадрона"
})

L:SetTimerLocalization({
	TimerTenebron        = "Прибытие Тенеброна",
	TimerShadron         = "Прибытие Шадрона",
	TimerVesperon        = "Прибытие Весперона",
	TimerTenebronWhelps  = "Тенебронские дракончики",
	TimerShadronPortal   = "Портал Шадрона",
	TimerVesperonPortal  = "Портал Весперона",
	TimerVesperonPortal2 = "Портал Весперона 2"
})

L:SetOptionLocalization({
	AnnounceFails         =
	"Объявлять игроков, потерпевших неудачу в Огненной стене и Расщелине тьмы<br/>(требуются права лидера или помощника)",
	TimerTenebron         = "Отсчет времени до прибытия Тенеброна",
	TimerShadron          = "Отсчет времени до прибытия Шадрона",
	TimerVesperon         = "Отсчет времени до прибытия Весперона",
	TimerTenebronWhelps   = "Показать таймер для тенебронских дракончиков",
	TimerShadronPortal    = "Показать таймер для портала Шадрона",
	TimerVesperonPortal   = "Показать таймер для портала Весперон",
	TimerVesperonPortal2  = "Показать таймер для портала Весперон 2",
	WarningFireWall       = "Cпец-предупреждение для Огненной стены",
	WarningTenebron       = "Объявлять прибытие Тенеброна",
	WarningShadron        = "Объявлять прибытие Шадрона",
	WarningVesperon       = "Объявлять прибытие Весперона",
	WarningWhelpsSoon     = "Скоро анонсируйте тенебронских дракончиков",
	WarningPortalSoon     = "Анонсируйте портал Шадрон в ближайшее время",
	WarningReflectSoon    = "Анонсировать Весперон, размышлять в ближайшее время",
	WarningTenebronPortal = "Cпец-предупреждение для порталов Тенеброна",
	WarningShadronPortal  = "Cпец-предупреждение для порталов Шадрона",
	WarningVesperonPortal = "Cпец-предупреждение для порталов Весперона"
})

L:SetMiscLocalization({
	Wall         = "Лава вокруг %s начинает бурлить!",
	Portal       = "%s открывает сумрачный портал!",
	NameTenebron = "Тенеброн",
	NameShadron  = "Шадрон",
	NameVesperon = "Весперон",
	FireWallOn   = "Огненная стена: %s",
	VoidZoneOn   = "Расщелина тьмы: %s",
	VoidZones    = "Потерпели неудачу в Расщелине тьмы (за эту попытку): %s",
	FireWalls    = "Потерпели неудачу в Огненной стене (за эту попытку): %s"
})

L = DBM:GetModLocalization("Baltharus")

L:SetGeneralLocalization({
	name = "Балтар Рожденный в Битве"
})

L:SetWarningLocalization({
	WarningSplitSoon = "Скоро разделение"
})

L:SetOptionLocalization({
	WarningSplitSoon = "Предупреждать заранее о разделении"
})

L = DBM:GetModLocalization("Saviana")

L:SetGeneralLocalization({
	name = "Савиана Огненная Пропасть"
})

L = DBM:GetModLocalization("Zarithrian")

L:SetGeneralLocalization({
	name = "Генерал Заритриан"
})

L:SetWarningLocalization({
	WarnAdds = "Новые помощники",
	warnCleaveArmor = "%s на |3-5(>%s<) (%s)"
})

L:SetTimerLocalization({
	TimerAdds = "Новые помощники",
	AddsArrive = "Прибытие помощников"
})

L:SetOptionLocalization({
	WarnAdds   = "Объявлять новых помощников",
	TimerAdds  = "Отсчет времени до новых помощников",
	CancelBuff = "Удалить $spell:10278 и $spell:642, если используется для удаления $spell:74367",
	AddsArrive = "Отсчет времени до прибытия помощников"
})

L:SetMiscLocalization({
	SummonMinions = "Слуги! Обратите их в пепел!"
})

L = DBM:GetModLocalization("Halion")

L:SetGeneralLocalization({
	name = "Халион Сумеречный Разрушитель"
})

L:SetWarningLocalization({
	WarnPhase2Soon     = "Скоро фаза 2",
	WarnPhase3Soon     = "Скоро фаза 3",
	TwilightCutterCast = "Применение заклинания Лезвие сумерек: 5 сек"
})

L:SetOptionLocalization({
	WarnPhase2Soon         = "Предупреждать заранее о фазе 2 (на ~79%)",
	WarnPhase3Soon         = "Предупреждать заранее о фазе 3 (на ~54%)",
	TwilightCutterCast     = "Предупреждать о применении заклинания $spell:77844",
	AnnounceAlternatePhase = "Показывать предупреждения и таймеры для обоих миров",
	SoundOnConsumption     = "Звуковой сигнал при $spell:74562 и $spell:74792",
	SetIconOnConsumption   = "Устанавливать метки на цели заклинаний $spell:74562 и\n$spell:74792",
	YellOnConsumption      = "Кричать, когда $spell:74562 или $spell:74792 на вас",
	WhisperOnConsumption   = "Шепот целям заклинаний $spell:74562 и $spell:74792"
})

L:SetMiscLocalization({
	PhysicalRealm = "Физический мир",
	NormalHalion       = "Физический Халион",
	TwilightHalion     = "Сумеречный Халион",
	MeteorCast         = "Небеса в огне!",
	Phase2             = "В мире сумерек вы найдете лишь страдания! Входите, если посмеете!",
	Phase3             = "Я есть свет и я есть тьма! Трепещите, ничтожные, перед посланником Смертокрыла!",
	twilightcutter     = "Во вращающихся сферах пульсирует темная энергия!",
	YellCombustion     = "Пылающий огонь на мне!",
	WhisperCombustion  = "Пылающий огонь на вас! Бегите к стене!",
	YellConsumption    = "Пожирание души на мне!",
	WhisperConsumption = "Пожирание души на вас! Бегите к стене!",
	Kill               =
	"Это ваша последняя победа. Насладитесь сполна ее вкусом. Ибо когда вернется мой господин, этот мир сгинет в огне!"
})

L = DBM:GetModLocalization("Imporus")

L:SetGeneralLocalization {
	name = "Импорус (1 босс)"
}

L:SetMiscLocalization {
	YellCrash = "Темпоральная стрела летит в меня!",
}

L:SetWarningLocalization {
	BurningTimeSoon = "Скоро каст Лужи",
	RezonansSoon    = "Скоро каст Резонанса"
}

L:SetOptionLocalization {
	SetIconOnTemporalBeat = "Устанавливать метку на цель заклинания $spell:316519",
	YellOnTemporalCrash   = "Кричать, когда в вас летит $spell:316519",
	RezonansSoon          = "Таймер о скором применении $spell:316523",
	BossHealthFrame       = "Показывать здоровье босса",
	RangeFrame            = "Показывать окно проверки дистанции (10м)",
	BurningTimeSoon       = "Таймер о скором применении $spell:316526"
}

L = DBM:GetModLocalization("Elonus")

L:SetGeneralLocalization {
	name = "Элонус (2 босс)"
}

L:SetWarningLocalization {
	WarningReplicaSpawned = "Появляется копия Элонуса Исказитель времени!!!",
	WarningReplicaSpawnedSoon = "Скоро появляется копия Элонуса"
}

L:SetOptionLocalization {
	AnnounceReverCasc     = "Объявлять игроков, на кого установлена метка $spell:312208, в рейд чат",
	AnnounceTempCasc      = "Объявить игрока на которого установлена метка $spell:312206, в рейд чат",
	AnnounceErap          = "Объявлять игроков, на кого установлена метка $spell:312204, в рейд чат",
	WarningReplicaSpawned = "Предупреждение о появлении копии Элонуса",
	RangeFrame            = "Показывать окно проверки дистанции (8м)",
	TempCascIcon          = DBML.AUTO_ICONS_OPTION_TARGETS:format(312206),
	BossShieldFrame       = "Щит Босса и его копии."
}

L:SetMiscLocalization {
	RevCasc          = "Обратный каскад {rt%d} установлена на %s",
	Erapc            = "Слово силы: Стереть {rt%d} установлена на %s",
	CollapsingStar   = "Копия Элониса",
	IncinerateTarget = "Щит",
	TempCasc         = "Темпоральный каскад {rt%d} установлен на %s"
}

L = DBM:GetModLocalization("Murozond")

L:SetGeneralLocalization {
	name = "Мурозонд"
}

L:SetWarningLocalization {
	PrePhase         = "Скоро Перефаза",
	Cernsfera        = "Лови - Черную Сферу",
	BelayaSfera      = "Лови - Белую Сферу",
	EndofTimeSoonEnd = "Конец времени закончится через 5 секунд",
	Perebejkai       = "Перебегите"

}

L:SetOptionLocalization {
	BossHealthFrame   = "Показывать здоровье босса",
	AnnounceFails     = "Объявлять игроков, попавших под $spell:317255, в рейд-чат\n(требуются права лидера или помощника)",
	GibVr             = "Таймер каста $spell:317258 (Для хилов)",
	AnnounceFear      = "Анонс в белый чат фира (для миликов)",
	AnnounceOrb       = "Предупреждение 'лови сферу'",
	Cernsfera         = "Предупреждение о Ловле Черной Сферы",
	BelayaSfera       = "Предупреждение о Ловле Белой Сферы",
	EndofTimeSoonEnd  = "Предупреждать заранее о $spell:313122",
	specwarnPerebejka = "Предупреждение Перебегите"
}

L:SetMiscLocalization({
	FearSoon = "Скоро страх!",
	FearOn = "Фир на: %s",
	Fear   = "Кто попал под Фир (в этом бою): %s",
	Ref1   = "Следите за своими чарами..",
	Ref2   = "То что меня не убивает.. вполне может убить вас.",
	Ref3   = "Успеете ли среагировать?.."
})
end
loadModule(pack.modId, pack.private)
end

-- Obsidian/Shadron.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Shadron", addon, 1)
local L = mod:GetLocalizedStrings()

mod.statTypes = "normal,normal25"

mod:SetRevision("20261219000000")
mod:SetCreatureID(30451)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
    "SPELL_CAST_SUCCESS 57579 59127"
)

local warnShadowFissure		= mod:NewSpellAnnounce(59127, nil, nil, nil, nil, nil, 2)
local timerShadowFissure	= mod:NewCastTimer(5, 59128, nil, nil, nil, 3)

mod:GroupSpells(59127, 59128)

function mod:SPELL_CAST_SUCCESS(args)
    if args:IsSpellID(57579, 59127) then
        warnShadowFissure:Show()
        warnShadowFissure:Play("watchstep")
        timerShadowFissure:Start()
    end
end
end
loadModule(pack.modId, pack.private)
end

-- Obsidian/Tenebron.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Tenebron", addon, 1)
local L = mod:GetLocalizedStrings()

mod.statTypes = "normal,normal25"

mod:SetRevision("20261219000000")
mod:SetCreatureID(30452)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
    "SPELL_CAST_SUCCESS 57579 59127"
)

local warnShadowFissure		= mod:NewSpellAnnounce(59127, nil, nil, nil, nil, nil, 2)
local timerShadowFissure	= mod:NewCastTimer(5, 59128, nil, nil, nil, 3)

mod:GroupSpells(59127, 59128)

function mod:SPELL_CAST_SUCCESS(args)
    if args:IsSpellID(57579, 59127) then
        warnShadowFissure:Show()
        warnShadowFissure:Play("watchstep")
        timerShadowFissure:Start()
    end
end
end
loadModule(pack.modId, pack.private)
end

-- Obsidian/Vesperon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Vesperon", addon, 1)
local L = mod:GetLocalizedStrings()

mod.statTypes = "normal,normal25"

mod:SetRevision("20261219000000")
mod:SetCreatureID(30449)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
    "SPELL_CAST_SUCCESS 57579 59127"
)

local warnShadowFissure		= mod:NewSpellAnnounce(59127, nil, nil, nil, nil, nil, 2)
local timerShadowFissure	= mod:NewCastTimer(5, 59128, nil, nil, nil, 3)

mod:GroupSpells(59127, 59128)

function mod:SPELL_CAST_SUCCESS(args)
    if args:IsSpellID(57579, 59127) then
        warnShadowFissure:Show()
        warnShadowFissure:Play("watchstep")
        timerShadowFissure:Start()
    end
end
end
loadModule(pack.modId, pack.private)
end

-- Obsidian/Sartharion.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Sartharion", addon, 1)
local L = mod:GetLocalizedStrings()

mod.statTypes = "normal,normal25"

mod:SetRevision("20261219000000")
mod:SetCreatureID(28860)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 56908 58956",
	"SPELL_CAST_SUCCESS 57579 59127",
	"SPELL_AURA_APPLIED 57491",
	"SPELL_DAMAGE 59128",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"CHAT_MSG_MONSTER_EMOTE"
)

local warnShadowFissure	    	= mod:NewSpellAnnounce(59127, 4, nil, nil, nil, nil, nil, 2)
local warnBreathSoon			= mod:NewSoonAnnounce(58956, 2, nil, "Tank|Healer")
local warnTenebron				= mod:NewAnnounce("WarningTenebron", 2, 61248, false)
local warnShadron				= mod:NewAnnounce("WarningShadron", 2, 58105, false)
local warnVesperon				= mod:NewAnnounce("WarningVesperon", 2, 61251, false)
local warnTenebronWhelpsSoon	= mod:NewAnnounce("WarningWhelpsSoon", 1, 1022, false)
local warnShadronPortalSoon		= mod:NewAnnounce("WarningPortalSoon", 1, 11420, false)
local warnVesperonPortalSoon	= mod:NewAnnounce("WarningReflectSoon", 1, 57988, false)

local specWarnFireWall			= mod:NewSpecialWarning("WarningFireWall", nil, nil, nil, 2, 2)
local specWarnVesperonPortal	= mod:NewSpecialWarning("WarningVesperonPortal", false, nil, nil, 1, 7)
local specWarnTenebronPortal	= mod:NewSpecialWarning("WarningTenebronPortal", false, nil, nil, 1, 7)
local specWarnShadronPortal		= mod:NewSpecialWarning("WarningShadronPortal", false, nil, nil, 1, 7)

local timerShadowFissure		= mod:NewCastTimer(5, 59128, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local timerBreath				= mod:NewCDTimer(10, 58956, nil, "Tank|Healer", nil, 5)
local timerWall					= mod:NewCDTimer(30, 43113, nil, nil, nil, 2)
local timerTenebron				= mod:NewTimer(30, "TimerTenebron", 61248, nil, nil, 1)
local timerShadron				= mod:NewTimer(80, "TimerShadron", 58105, nil, nil, 1)
local timerVesperon				= mod:NewTimer(120, "TimerVesperon", 61251, nil, nil, 1)
local timerTenebronWhelps		= mod:NewTimer(60, "TimerTenebronWhelps", 1022)
local timerShadronPortal		= mod:NewTimer(94, "TimerShadronPortal", 11420)
local timerVesperonPortal		= mod:NewTimer(139, "TimerVesperonPortal", 57988)
local timerVesperonPortal2		= mod:NewTimer(199, "TimerVesperonPortal2", 57988)

mod:AddBoolOption("AnnounceFails", true, "announce")

mod:GroupSpells(59127, 59128)

local lastvoids = {}
local lastfire = {}
local tsort, tinsert, twipe = table.sort, table.insert, table.wipe

local function isunitdebuffed(spellID)
	local name = DBM:GetSpellInfo(spellID)
	if not name then return false end

	for uId in DBM:GetGroupMembers() do
		local debuffname = DBM:UnitDebuff(uId, spellID)
		if debuffname == name then
			return true
		end
	end
	return false
end

local function CheckDrakes(self, delay)
	if self.Options.HealthFrame then
		DBM.BossHealth:Show(L.name)
		DBM.BossHealth:AddBoss(28860, "Sartharion")
	end
	if isunitdebuffed(61248) then
		timerTenebron:Start(26 - delay)
		warnTenebron:Schedule(21 - delay)
		timerTenebronWhelps:Start(- delay)
		warnTenebronWhelpsSoon:Schedule(55 - delay)
		if self.Options.HealthFrame then
			DBM.BossHealth:AddBoss(30452, "Tenebron")
		end
	end
	if isunitdebuffed(58105) then
		timerShadron:Start(74 - delay)
		warnShadron:Schedule(69 - delay)
		timerShadronPortal:Start(- delay)
		warnShadronPortalSoon:Schedule(89 - delay)
		if self.Options.HealthFrame then
			DBM.BossHealth:AddBoss(30451, "Shadron")
		end
	end
	if isunitdebuffed(61251) then
		timerVesperon:Start(119 - delay)
		warnVesperon:Schedule(114 - delay)
		timerVesperonPortal:Start(- delay)
		timerVesperonPortal2:Start(- delay)
		warnVesperonPortalSoon:Schedule(134 - delay)
		warnVesperonPortalSoon:Schedule(194 - delay)
		if self.Options.HealthFrame then
			DBM.BossHealth:AddBoss(30449, "Vesperon")
		end
	end
end

local sortedFails = {}
local function sortFails1(e1, e2)
	return (lastvoids[e1] or 0) > (lastvoids[e2] or 0)
end
local function sortFails2(e1, e2)
	return (lastfire[e1] or 0) > (lastfire[e2] or 0)
end

function mod:OnCombatStart(delay)

	self:Schedule(5, CheckDrakes, self, delay)
	timerWall:Start(-delay)
	warnBreathSoon:Schedule(5-delay)
	timerBreath:Start(-delay)

	twipe(lastvoids)
	twipe(lastfire)
end

function mod:OnCombatEnd()
	if not self.Options.AnnounceFails then return end
	if DBM:GetRaidRank() < 1 or not self.Options.Announce then return end

	local voids = ""
	for k, _ in pairs(lastvoids) do
		tinsert(sortedFails, k)
	end
	tsort(sortedFails, sortFails1)
	for _, v in ipairs(sortedFails) do
		voids = voids.." "..v.."("..(lastvoids[v] or "")..")"
	end
	SendChatMessage(L.VoidZones:format(voids), "RAID")
	twipe(sortedFails)
	local fire = ""
	for k, _ in pairs(lastfire) do
		tinsert(sortedFails, k)
	end
	tsort(sortedFails, sortFails2)
	for _, v in ipairs(sortedFails) do
		fire = fire.." "..v.."("..(lastfire[v] or "")..")"
	end
	SendChatMessage(L.FireWalls:format(fire), "RAID")
	twipe(sortedFails)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(56908, 58956) then
		warnBreathSoon:Schedule(5.5)
		timerBreath:Start(10.5)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(57579, 59127) then
		warnShadowFissure:Show()
		warnShadowFissure:Play("watchstep")
		timerShadowFissure:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if self.Options.AnnounceFails and self.Options.Announce and args.spellId == 57491 and DBM:GetRaidRank() >= 1 and DBM:GetRaidUnitId(args.destName) ~= "none" and args.destName then
		lastfire[args.destName] = (lastfire[args.destName] or 0) + 1
		SendChatMessage(L.FireWallOn:format(args.destName), "RAID")
	end
end

function mod:SPELL_DAMAGE(_, _, _, _, destName, _, spellId)
	if self.Options.AnnounceFails and self.Options.Announce and spellId == 59128 and DBM:GetRaidRank() >= 1 and DBM:GetRaidUnitId(destName) ~= "none" and destName then
		lastvoids[destName] = (lastvoids[destName] or 0) + 1
		SendChatMessage(L.VoidZoneOn:format(destName), "RAID")
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, mob)
	if msg == L.Wall or msg:find(L.Wall) then
		self:SendSync("FireWall")
	elseif msg == L.Portal or msg:find(L.Portal) then
		if mob == L.NameVesperon then
			self:SendSync("VesperonPortal")
		elseif mob == L.NameTenebron then
			self:SendSync("TenebronPortal")
		elseif mob == L.NameShadron then
			self:SendSync("ShadronPortal")
		end
	end
end
mod.CHAT_MSG_MONSTER_EMOTE = mod.CHAT_MSG_RAID_BOSS_EMOTE

function mod:OnSync(event)
	if event == "FireWall" then
		timerWall:Start()
		specWarnFireWall:Show()
		specWarnFireWall:Play("watchwave")
	elseif event == "VesperonPortal" then
		specWarnVesperonPortal:Show()
		specWarnVesperonPortal:Play("newportal")
	elseif event == "TenebronPortal" then
		specWarnTenebronPortal:Show()
		specWarnTenebronPortal:Play("newportal")
	elseif event == "ShadronPortal" then
		specWarnShadronPortal:Show()
		specWarnShadronPortal:Play("newportal")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Ruby/Baltharus.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Baltharus", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(39751)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 74509",
	"SPELL_AURA_APPLIED 75125 74505",
	"UNIT_HEALTH boss1"
)

local warningSplitSoon		= mod:NewAnnounce("WarningSplitSoon", 2)
local warnWhirlwind			= mod:NewSpellAnnounce(75125, 3, nil, "Tank|Healer")
local warningWarnBrand		= mod:NewTargetAnnounce(74505, 4)

local specWarnBrand			= mod:NewSpecialWarningYou(74505, nil, nil, nil, 3, 2)
local specWarnRepellingWave	= mod:NewSpecialWarningSpell(74509, nil, nil, nil, 2, 2)

local timerWhirlwind		= mod:NewBuffActiveTimer(4, 75125, nil, "Tank|Healer", nil, 3)
local timerRepellingWave	= mod:NewCastTimer(4, 74509, nil, nil, nil, 2)
local timerBrand			= mod:NewBuffActiveTimer(10, 74505, nil, nil, nil, 5)

mod:AddRangeFrameOption(12, 74505)
mod:AddSetIconOption("SetIconOnBrand", 74505, false, false, {1, 2, 3, 4, 5, 6, 7, 8})

mod.vb.warnedSplit1	= false
mod.vb.warnedSplit2	= false
mod.vb.warnedSplit3	= false
local brandTargets = {}
mod.vb.brandIcon	= 8

local function showBrandWarning(self)
	warningWarnBrand:Show(table.concat(brandTargets, "<, >"))
	table.wipe(brandTargets)
	self.vb.brandIcon = 8
end

function mod:OnCombatStart()
	self.vb.warnedSplit1 = false
	self.vb.warnedSplit2 = false
	self.vb.warnedSplit3 = false
	table.wipe(brandTargets)
	self.vb.brandIcon = 8
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(12)
	end
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 74509 then
		specWarnRepellingWave:Show()
		specWarnRepellingWave:Play("carefly")
		timerRepellingWave:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 75125 then
		warnWhirlwind:Show()
		timerWhirlwind:Show()
	elseif spellId == 74505 and self:IsInCombat() then
		brandTargets[#brandTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnBrand:Show()
			specWarnBrand:Play("targetyou")
			timerBrand:Show()
		end
		if self.vb.brandIcon > 0 then
			if self.Options.SetIconOnBrand then
				self:SetIcon(args.destName, self.vb.brandIcon, 10)
			end
			self.vb.brandIcon = self.vb.brandIcon - 1
		end
		self:Unschedule(showBrandWarning)
		self:Schedule(0.5, showBrandWarning, self)
	end
end

function mod:UNIT_HEALTH(uId)
	if self:IsDifficulty("normal25", "heroic25") then
		if not self.vb.warnedSplit1 and self:GetUnitCreatureId(uId) == 39751 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.70 then
			self.vb.warnedSplit1 = true
			warningSplitSoon:Show()
		elseif not self.vb.warnedSplit3 and self:GetUnitCreatureId(uId) == 39751 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.37 then
			self.vb.warnedSplit3 = true
			warningSplitSoon:Show()
		end
	else
		if not self.vb.warnedSplit2 and self:GetUnitCreatureId(uId) == 39751 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.54 then
			self.vb.warnedSplit2 = true
			warningSplitSoon:Show()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Ruby/Saviana.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Saviana", addon, 2)
local L = mod:GetLocalizedStrings()

local CL = DBM_COMMON_L
mod:SetRevision("20261219000000")
mod:SetCreatureID(39747)
mod:SetUsedIcons(8, 7, 6, 5, 4)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 74403 74404",
	"SPELL_AURA_APPLIED 78722 74453",
	"SPELL_AURA_REMOVED 78722"
)

local warningWarnBeacon		= mod:NewTargetNoFilterAnnounce(74453, 4)
local warningWarnBreath		= mod:NewSpellAnnounce(74403, 3)

local specWarnBeacon		= mod:NewSpecialWarningYou(74453, nil, nil, nil, 1, 2)
local specWarnTranq			= mod:NewSpecialWarningDispel(78722, "RemoveEnrage", nil, nil, 1, 2)

local timerBeacon			= mod:NewBuffActiveTimer(5, 74453, nil, nil, nil, 3)
local timerConflag			= mod:NewBuffActiveTimer(5, 74456, nil, nil, nil, 3)
local timerConflagCD		= mod:NewNextTimer(50, 74452, nil, nil, nil, 3)
local timerBreath			= mod:NewCDTimer(25, 74403, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerEnrage			= mod:NewBuffActiveTimer(10, 78722, nil, "RemoveEnrage|Tank|Healer", nil, 5, nil, CL.TANK_ICON)

mod:AddRangeFrameOption(10, 74456)
mod:AddSetIconOption("beaconIcon", 74453, true, false, {8, 7, 6, 5, 4})

mod:GroupSpells(74453, 74456, 74452)

local beaconTargets = {}
mod.vb.beaconIcon 	= 8

local function warnConflagTargets(self)
	warningWarnBeacon:Show(table.concat(beaconTargets, "<, >"))
	table.wipe(beaconTargets)
	self.vb.beaconIcon = 8
end

function mod:OnCombatStart(delay)
	timerConflagCD:Start(32-delay)
	timerBreath:Start(12-delay)
	table.wipe(beaconTargets)
	self.vb.beaconIcon = 8
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(10)
	end
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(74403, 74404) then
		warningWarnBreath:Show()
		timerBreath:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 78722 then
		specWarnTranq:Show(args.destName)
		specWarnTranq:Play("trannow")
		timerEnrage:Start()
	elseif spellId == 74453 then
		beaconTargets[#beaconTargets + 1] = args.destName
		timerConflagCD:Start()
		timerBeacon:Start()
		timerConflag:Schedule(5)
		if args:IsPlayer() then
			specWarnBeacon:Show()
			specWarnBeacon:Play("targetyou")
		end
		if self.Options.beaconIcon then
			self:SetIcon(args.destName, self.vb.beaconIcon, 11)
		end
		self.vb.beaconIcon = self.vb.beaconIcon - 1
		self:Unschedule(warnConflagTargets)
		self:Schedule(0.3, warnConflagTargets, self)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 78722 then
		timerEnrage:Cancel()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Ruby/Zarithrian.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Zarithrian", addon, 2)
local L = mod:GetLocalizedStrings()
local CL = DBM_COMMON_L
mod:SetRevision("20261219000000")
mod:SetCreatureID(39746)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 74384",
	"SPELL_AURA_APPLIED 74367 10278 642",
	"SPELL_AURA_APPLIED_DOSE 74367",
	"CHAT_MSG_MONSTER_YELL"
)

local warningAdds				= mod:NewAnnounce("WarnAdds", 3, 74398)
local warnCleaveArmor			= mod:NewStackAnnounce(74367, 2, nil, "Tank|Healer")
local warnFearSoon              = mod:NewSoonAnnounce(74384, 2, nil, nil, nil, nil, nil, 2)

local specWarnFear				= mod:NewSpecialWarningSpell(74384, nil, nil, nil, 2, 2)
local specWarnCleaveArmor		= mod:NewSpecialWarningStack(74367, nil, 2, nil, nil, 1, 6)

local timerAddsCD				= mod:NewTimer(40, "TimerAdds", 74398, nil, nil, 1, nil, CL.DAMAGE_ICON)
local timerAddsTravel			= mod:NewTimer(10, "AddsArrive")
local timerCleaveArmor			= mod:NewTargetTimer(30, 74367, nil, "Tank|Healer", nil, 5, nil, CL.TANK_ICON)
local timerFearCD				= mod:NewCDTimer(30, 74384, nil, nil, nil, 2)

mod:AddBoolOption("CancelBuff", false)
local CleaveArmorTargets = {}

function mod:OnCombatStart(delay)
    timerFearCD:Start(14-delay)
    warnFearSoon:ScheduleVoice(11, "fearsoon")
    timerAddsCD:Start(18-delay)
end

function mod:OnCombatEnd()
    table.wipe(CleaveArmorTargets)
end

function mod:SPELL_CAST_START(args)
    if args.spellId == 74384 then
        specWarnFear:Show()
        warnFearSoon:ScheduleVoice(27, "fearsoon")
        timerFearCD:Start()
    end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
    if spellId == 74367 then
		if self.Options.CancelBuff and not tContains(CleaveArmorTargets, args.destName) then
			CleaveArmorTargets[#CleaveArmorTargets+1] = args.destName
        end
		local amount = args.amount or 1
        timerCleaveArmor:Start(args.destName)
        if args:IsPlayer() and amount >= 2 then
            specWarnCleaveArmor:Show(amount)
            specWarnCleaveArmor:Play("stackhigh")
        else
            warnCleaveArmor:Show(args.destName, amount)
        end
    elseif (spellId == 10278 or spellId == 642) and self.Options.CancelBuff and self:IsInCombat() and args:IsPlayer() and #CleaveArmorTargets > 0 then
		for i = 1, #CleaveArmorTargets do
			local targetName = CleaveArmorTargets[i]
			if targetName == UnitName("player") then
				CancelUnitBuff("player", GetSpellInfo(10278))
				CancelUnitBuff("player", GetSpellInfo(642))
				CleaveArmorTargets[i] = nil
			end
        end
    end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.SummonMinions or msg:match(L.SummonMinions) then
		warningAdds:Show()
		timerAddsCD:Start()
		timerAddsTravel:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Ruby/Halion.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Halion", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(39863)
mod:SetUsedIcons(7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 74806 75954 75955 75956 74525 74526 74527 74528",

	"SPELL_AURA_APPLIED 74792 74562",
	"SPELL_AURA_REMOVED 74792 74562",
	"SPELL_DAMAGE 75952 75951 75950 75949 75948 75947 75483 75484 75485 75486 77844 77845 77846 77849",
	"CHAT_MSG_MONSTER_YELL",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_HEALTH"
)

local berserkTimer					= mod:NewBerserkTimer(480)

mod:AddBoolOption("AnnounceAlternatePhase", true, "announce")

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1)..": "..L.PhysicalRealm)

local warnPhase2Soon				= mod:NewPrePhaseAnnounce(2)
local warningFieryBreath			= mod:NewSpellAnnounce(74526, 2, nil, "Tank|Healer")
local warningFieryCombustion		= mod:NewTargetAnnounce(74562, 4)
local warningMeteor					= mod:NewSpellAnnounce(74648, 3)

local specWarnFieryCombustion		= mod:NewSpecialWarningRun(74562, nil, nil, nil, 4, 2)
local specWarnMeteorStrike			= mod:NewSpecialWarningMove(75952, nil, nil, nil, 1, 2)

local yellFieryCombustion			= mod:NewYell(74562)

local timerFieryConsumptionCD		= mod:NewNextTimer(25, 74562, nil, nil, nil, 3)
local timerMeteorCD					= mod:NewNextTimer(40, 74648, nil, nil, nil, 3)
local timerMeteorCast				= mod:NewCastTimer(7, 74648)
local timerFieryBreathCD			= mod:NewCDTimer(19, 74526, nil, "Tank|Healer", nil, 5)

local twilightRealmName = DBM:GetSpellInfo(74807)
mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2)..": "..twilightRealmName)

local warnPhase3Soon				= mod:NewPrePhaseAnnounce(3)
local warnPhase2					= mod:NewPhaseAnnounce(2)
local warningShadowBreath			= mod:NewSpellAnnounce(75954, 2, nil, "Tank|Healer")
local warningTwilightCutter			= mod:NewAnnounce("TwilightCutterCast", 2, 77844)
local warningShadowConsumption		= mod:NewTargetAnnounce(74792, 4)

local specWarnShadowConsumption		= mod:NewSpecialWarningRun(74792, nil, nil, nil, 4, 2)
local specWarnTwilightCutter		= mod:NewSpecialWarningSpell(77844, nil, nil, nil, 3, 2)

local yellShadowconsumption			= mod:NewYell(74792)

local timerShadowConsumptionCD		= mod:NewNextTimer(25, 74792, nil, nil, nil, 3)
local timerTwilightCutterCast		= mod:NewCastTimer(5, 77844)
local timerTwilightCutter			= mod:NewBuffActiveTimer(9, 77844, nil, nil, nil, 6)
local timerTwilightCutterCD			= mod:NewNextTimer(15, 77844, nil, nil, nil, 6)
local timerShadowBreathCD			= mod:NewCDTimer(19, 75954, nil, "Tank|Healer", nil, 5)

mod:AddBoolOption("WhisperOnConsumption", false, "announce")
mod:AddBoolOption("SetIconOnConsumption", true)
mod:AddNamePlateOption("Nameplate1", 74562, true)
mod:AddNamePlateOption("Nameplate2", 74792, true)

local warnPhase3					= mod:NewPhaseAnnounce(3)

local warned_preP2 = false
local warned_preP3 = false
local lastflame = 0
local lastshroud = 0
local phases = {}

mod.vb.phase = 1

function mod:LocationChecker()
	if GetTime() - lastshroud < 6 then
		DBM.BossHealth:RemoveBoss(39863)
	else
		DBM.BossHealth:RemoveBoss(40142)
	end
end

local function updateHealthFrame(phase)
	if phases[phase] then
		return
	end
	phases[phase] = true
	mod.vb.phase = phase

	if phase == 1 then
		DBM.BossHealth:Clear()
		DBM.BossHealth:AddBoss(39863, L.NormalHalion)
	elseif phase == 2 then
		DBM.BossHealth:Clear()
		DBM.BossHealth:AddBoss(40142, L.TwilightHalion)
	elseif phase == 3 then
		DBM.BossHealth:AddBoss(39863, L.NormalHalion)
		mod:ScheduleMethod(20, "LocationChecker")
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 39863, "Halion")
	table.wipe(phases)
	warned_preP2 = false
	warned_preP3 = false
	lastflame = 0
	lastshroud = 0
	berserkTimer:Start(-delay)
	timerMeteorCD:Start(20-delay)
	timerFieryConsumptionCD:Start(15-delay)
	timerFieryBreathCD:Start(10-delay)
	updateHealthFrame(1)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 39863, "Halion", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(74806, 75954, 75955, 75956) then
		warningShadowBreath:Show()
		timerShadowBreathCD:Start()
	elseif args:IsSpellID(74525, 74526, 74527, 74528) then
		warningFieryBreath:Show()
		timerFieryBreathCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(74792) then
		if not self.Options.AnnounceAlternatePhase then
			warningShadowConsumption:Show(args.destName)
			if DBM:GetRaidRank() >= 1 and self.Options.WhisperOnConsumption then
				SendChatMessage(L.WhisperConsumption, "WHISPER", "COMMON", args.destName)
			end
		end
		if mod:IsDifficulty("heroic10") or mod:IsDifficulty("heroic25") then
			timerShadowConsumptionCD:Start(20)
		else
			timerShadowConsumptionCD:Start()
		end
		if mod:LatencyCheck() then
			self:SendSync("ShadowTarget", args.destName)
			self:SendSync("ShadowCD")
		end
		if args:IsPlayer() then
			specWarnShadowConsumption:Show()
			specWarnShadowConsumption:Play("runout")
			yellShadowconsumption:Yell()
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 74792)
		end
		if self.Options.SetIconOnConsumption then
			self:SetIcon(args.destName, 7)
		end
	elseif args:IsSpellID(74562) then
		if mod:IsDifficulty("heroic10") or mod:IsDifficulty("heroic25") then
			timerFieryConsumptionCD:Start(20)
		else
			timerFieryConsumptionCD:Start()
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 74562)
		end
		if not self.Options.AnnounceAlternatePhase then
			warningFieryCombustion:Show(args.destName)
			if DBM:GetRaidRank() >= 1 and self.Options.WhisperOnConsumption then
				SendChatMessage(L.WhisperCombustion, "WHISPER", "COMMON", args.destName)
			end
		end
		if mod:LatencyCheck() then
			self:SendSync("FieryTarget", args.destName)
			self:SendSync("FieryCD")
		end
		if args:IsPlayer() then
			specWarnFieryCombustion:Show()
			specWarnFieryCombustion:Play("runout")
			yellFieryCombustion:Yell()
		end
		if self.Options.SetIconOnConsumption then
			self:SetIcon(args.destName, 8)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(74792) then
		if self.Options.SetIconOnConsumption then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 74792)
		end
	elseif args:IsSpellID(74562) then
		if self.Options.SetIconOnConsumption then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 74562)
		end
	end
end

local spellIDs = {
	[75952] = true,
	[75951] = true,
	[75950] = true,
	[75949] = true,
	[75948] = true,
	[75947] = true,

}
local spellIDs2 = {
	[75483] = true,
	[75484] = true,
	[75485] = true,
	[75486] = true,

}

local bband = bit.band

function mod:SPELL_DAMAGE(_, _, _, _, _, destFlags, spellId)
	if bband(destFlags, COMBATLOG_OBJECT_AFFILIATION_MINE) == 0 or bband(destFlags, COMBATLOG_OBJECT_TYPE_PLAYER) == 0 then return end
	if spellIDs[spellId] and GetTime() - lastflame > 2 then
		specWarnMeteorStrike:Show()
		specWarnMeteorStrike:Play("runaway")
		lastflame = GetTime()
	elseif spellIDs2[spellId] then
		lastshroud = GetTime()
	elseif (spellId == 77844 or spellId == 77845 or spellId == 77846 or spellId == 77849) and self:AntiSpam(3, "cutter") then
		specWarnTwilightCutter:Show()
		specWarnTwilightCutter:Play("watchstep")
	end
end

function mod:UNIT_HEALTH(uId)
	if not warned_preP2 and self:GetUnitCreatureId(uId) == 39863 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.79 then
		warned_preP2 = true
		warnPhase2Soon:Show()
	elseif not warned_preP3 and self:GetUnitCreatureId(uId) == 40142 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.54 then
		warned_preP3 = true
		warnPhase3Soon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.Phase2 or msg:find(L.Phase2) then
		updateHealthFrame(2)
		timerFieryBreathCD:Cancel()
		timerMeteorCD:Cancel()
		timerFieryConsumptionCD:Cancel()
		warnPhase2:Show()
		timerShadowBreathCD:Start(20)
		timerShadowConsumptionCD:Start(20)
		if mod:IsDifficulty("heroic10") or mod:IsDifficulty("heroic25") then
			timerTwilightCutterCD:Start(40)
		else
			timerTwilightCutterCD:Start(35)
		end
	elseif msg == L.Phase3 or msg:find(L.Phase3) then
		self:SendSync("Phase3")
	elseif msg == L.MeteorCast or msg:find(L.MeteorCast) then
		if not self.Options.AnnounceAlternatePhase then
			warningMeteor:Show()
			timerMeteorCast:Start()
			timerMeteorCD:Start()
		end
		if mod:LatencyCheck() then
			self:SendSync("Meteor")
		end
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.twilightcutter or msg:find(L.twilightcutter) then
			specWarnTwilightCutter:Schedule(5)
		if not self.Options.AnnounceAlternatePhase then
			warningTwilightCutter:Show()
			timerTwilightCutterCast:Start()
			timerTwilightCutter:Schedule(5)
			timerTwilightCutterCD:Schedule(15)
		end
		if mod:LatencyCheck() then
			self:SendSync("TwilightCutter")
		end
	end
end

function mod:OnSync(msg, target)
	if msg == "TwilightCutter" then
		if self.Options.AnnounceAlternatePhase then
			warningTwilightCutter:Show()
			timerTwilightCutterCast:Start()
			timerTwilightCutter:Schedule(5)
			timerTwilightCutterCD:Schedule(15)
		end
	elseif msg == "Meteor" then
		if self.Options.AnnounceAlternatePhase then
			warningMeteor:Show()
			timerMeteorCast:Start()
			timerMeteorCD:Start()
		end
	elseif msg == "ShadowTarget" then
		if self.Options.AnnounceAlternatePhase then
			warningShadowConsumption:Show(target)
			if DBM:GetRaidRank() >= 1 and self.Options.WhisperOnConsumption then
				SendChatMessage(L.WhisperConsumption, "WHISPER", "COMMON", target)
			end
		end
	elseif msg == "FieryTarget" then
		if self.Options.AnnounceAlternatePhase then
			warningFieryCombustion:Show(target)
			if DBM:GetRaidRank() >= 1 and self.Options.WhisperOnConsumption then
				SendChatMessage(L.WhisperCombustion, "WHISPER", "COMMON", target)
			end
		end
	elseif msg == "ShadowCD" then
		if self.Options.AnnounceAlternatePhase then
			if mod:IsDifficulty("heroic10") or mod:IsDifficulty("heroic25") then
				timerShadowConsumptionCD:Start(20)
			else
				timerShadowConsumptionCD:Start()
			end
		end
	elseif msg == "FieryCD" then
		if self.Options.AnnounceAlternatePhase then
			if mod:IsDifficulty("heroic10") or mod:IsDifficulty("heroic25") then
				timerFieryConsumptionCD:Start(20)
			else
				timerFieryConsumptionCD:Start()
			end
		end
	elseif msg == "Phase3" then
		updateHealthFrame(3)
		warnPhase3:Show()
		timerMeteorCD:Start(30)
		timerFieryConsumptionCD:Start(20)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Bronze/Elonus.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Elonus", addon, 3)
local L = mod:GetLocalizedStrings()

local CL  = DBM_COMMON_L
mod:SetRevision("20261219000000")

mod:SetCreatureID(50609, 50610)
mod:RegisterCombat("combat", 50609)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 312214 312211 312210 312204 317156",

	"SPELL_AURA_APPLIED 312206 317158 317160 312208 312204 317156 317155 312213 317163 317165 317161 312209",

	"SPELL_AURA_REFRESH 312206 317158 317160 312208 312204 317156 317155 312213 317163 317165 317161 312209",

	"SPELL_AURA_REMOVED 312204 317156 312206 317158 312208 317160 312213 317163 317161 312209",
	"UNIT_HEALTH"

)

mod:AddTimerLine(L.name)

local warnArcanePunishment           = mod:NewStackAnnounce(317155, 5, nil, "Tank")

local specWarnArcanePunishment       = mod:NewSpecialWarningTaunt(317155, "Tank", nil, nil, 1, 2)
local specWarnReplicaSpawnedSoon     = mod:NewSpecialWarning("WarningReplicaSpawnedSoon", nil, nil, nil, 1, 6, nil, nil, 312211)

local ArcanePunishmentStack          = mod:NewBuffActiveTimer(30, 317155, nil, "Tank", nil, 5, nil, CL.TANK_ICON)

local warned_CopSoon                 = false
local warned_Cop                     = false

local warnTemporalCascade            = mod:NewTargetAnnounce(312206, 4)
local warnReverseCascade             = mod:NewTargetAnnounce(312208, 3)
local warnReplicaSpawned             = mod:NewAnnounce("WarningReplicaSpawned", 3, 312211, "Dps")
local warnPowerWordErase             = mod:NewTargetAnnounce(312204, 4)

local specWarnResonantScream         = mod:NewSpecialWarningCast(312210, "SpellCaster", nil, 2, 2, 2)
local specWarnReturnInterrupt        = mod:NewSpecialWarningInterrupt(312214, "HasInterrupt", nil, 2, 1, 2)
local specWarnReturn                 = mod:NewSpecialWarningSwitch(312214, "Dps", nil, nil, 1, 2)
local specWarnTemporalCascadeYou     = mod:NewSpecialWarningYou(312206, nil, nil, nil, 3, 2)
local specWarnReverseCascadeMoveAway = mod:NewSpecialWarningMoveAway(312208, nil, nil, nil, 4, 3)
local yellTemporalCascade            = mod:NewYell(312206)
local yellReverseCascade             = mod:NewYell(312208)
local yellTemporalCascadeFade        = mod:NewShortFadesYell(312206)
local yellReverseCascadeFade         = mod:NewShortFadesYell(312208)

local EraseCount                     = mod:NewCDCountTimer(60, 312204, nil, nil, nil, 4, nil, CL.HEALER_ICON)
local ResonantScream                 = mod:NewCDTimer(12, 312210, nil, "SpellCaster", nil, 1, nil, nil, nil, 1)
local ReplicCount                    = mod:NewCDCountTimer(120, 312211, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local ReturnCount                    = mod:NewCDCountTimer(120, 312214, nil, nil, nil, 2)
local TemporalCascade                = mod:NewCDTimer(20, 312206, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local TemporalCascadeBuff            = mod:NewBuffFadesTimer(10, 312206, nil, nil, nil, 6, nil, CL.DEADLY_ICON)
local ReverseCascadeBuff             = mod:NewBuffFadesTimer(10, 312208, nil, nil, nil, 6, nil, CL.DEADLY_ICON)

mod:AddSetIconOption("SetIconTempCascIcon", 312206, true, false, { 7, 8 })
mod:AddSetIconOption("SetIconOnRevCascTargets", 312208, true, false, { 1, 2, 3, 4, 5, 6 })
mod:AddSetIconOption("SetIconOnErapTargets", 312204, true, false, { 1, 2, 3 })
mod:AddInfoFrameOption(312208, true)

mod:AddBoolOption("RangeFrame", true)
mod:AddNamePlateOption("Nameplate1", 317160, true)
mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE25)

local specWarnTimelessWhirlwindsGTFO = mod:NewSpecialWarningGTFO(317165, nil, nil, nil, 1, 2)

local TimelessWhirlwinds = mod:NewCDTimer(20, 317165, nil, nil, nil, 2)

local RevCascTargets = {}
local TempCascTargets = {}
local ErapTargets = {}
mod.vb.ErapIcons = 3
mod.vb.RevCascIcons = 6
mod.vb.TempCascIcon = 8
mod.vb.RetCount = 0
mod.vb.RepCount = 0
mod.vb.ErapCount = 0

local function warnReverTargets(self)
	warnReverseCascade:Show(table.concat(RevCascTargets, "<, >"))
	table.wipe(RevCascTargets)
	self.vb.RevCascIcons = 6
end

local function warnTempTargets(self)
	warnTemporalCascade:Show(table.concat(TempCascTargets, "<, >"))
	table.wipe(TempCascTargets)
end

local function warnerapTargets(self)
	warnPowerWordErase:Show(table.concat(ErapTargets, "<, >"))
	table.wipe(ErapTargets)
	self.vb.ErapIcons = 3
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
end

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 50609 or 50610, "Elonus")
	mod:SetStage(1)
	self.vb.RetCount = 0
	self.vb.RepCount = 0
	self.vb.ErapCount = 0
	self.vb.RevCascIcons = 6
	TemporalCascade:Start()
	ResonantScream:Start()
	EraseCount:Start(66, self.vb.ErapCount + 1)
	if mod:IsDifficulty("normal25") then
		self.vb.ErapIcons = 3
		ReplicCount:Start(25, self.vb.RepCount + 1)
		ReturnCount:Start(30, self.vb.RetCount + 1)
	end
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(6)
	end

end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 50609 or 50610 or 50618, "Elonus", wipe)
	DBM.RangeCheck:Hide()
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 312214 and self:AntiSpam(3, 6) then
		self.vb.RetCount = self.vb.RetCount + 1
		ReturnCount:Start(nil, self.vb.RetCount + 1)
		specWarnReturn:Show(args.sourceName)
		ResonantScream:Stop()
	elseif spellId == 312211 then
		self.vb.RepCount = self.vb.RepCount + 1
		warnReplicaSpawned:Show()
		ReplicCount:Start(nil, self.vb.RepCount + 1)
	elseif spellId == 312210 then
		ResonantScream:Start()
		specWarnResonantScream:Show()
	elseif spellId == 312204 or spellId == 317156 then
		self.vb.ErapCount = self.vb.ErapCount + 1
		EraseCount:Start(nil, self.vb.ErapCount + 1)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 312206 or spellId == 317158 then
		TempCascTargets[#TempCascTargets + 1] = args.destName
		if self.Options.SetIconTempCascIcon then
			self:SetIcon(args.destName, 5)
		end
		TemporalCascade:Start()
		TemporalCascadeBuff:Show(args.destName)
		TimelessWhirlwinds:Start()
		if args:IsPlayer() then
			specWarnTemporalCascadeYou:Show()
			yellTemporalCascade:Yell()
			yellTemporalCascadeFade:Countdown(spellId)
		end
		self.vb.TempCascIcon = self.vb.TempCascIcon - 1
		self:Unschedule(warnTempTargets)
		self:Schedule(0.1, warnTempTargets, self)
	elseif args:IsSpellID(312208, 317160, 317161, 312209) then
		RevCascTargets[#RevCascTargets + 1] = args.destName
		if self.Options.SetIconOnRevCascTargets then

			self:SetIcon(args.destName, self.vb.RevCascIcons)
		end
		ReverseCascadeBuff:Start()
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 317160)
		end

		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			DBM.InfoFrame:SetHeader(args.spellName)
			DBM.InfoFrame:Show(10, "playerdebuffremaining", spellId)
		end
		if args:IsPlayer() then
			specWarnReverseCascadeMoveAway:Show()
			yellReverseCascade:Yell()
			yellReverseCascadeFade:Countdown(317160)
		end
		self.vb.RevCascIcons = self.vb.RevCascIcons - 1
		self:Unschedule(warnReverTargets)
		self:Schedule(0.1, warnReverTargets, self)
	elseif spellId == 312204 or spellId == 317156 then
		if mod:IsDifficulty("normal25") then
			ErapTargets[#ErapTargets + 1] = args.destName
			if self.Options.SetIconOnErapTargets and self.vb.ErapIcons > 0 then
				self:SetIcon(args.destName, self.vb.ErapIcons)
			end
			self.vb.ErapIcons = self.vb.ErapIcons - 1
			self:Unschedule(warnerapTargets)
			self:Schedule(0.3, warnerapTargets, self)
		end

		warnPowerWordErase:Show(args.destName)
	elseif spellId == 317155 and self:IsTank() and self:AntiSpam(2, 2) then
		local amount = args.amount or 1
		if amount >= 4 then
			if args:IsPlayer() then
				specWarnArcanePunishment:Show(amount)
				specWarnArcanePunishment:Play("stackhigh")
			else
				if not UnitIsDeadOrGhost("player") and not DBM:UnitDebuff("player", spellId) then
					specWarnArcanePunishment:Show(args.destName)
					specWarnArcanePunishment:Play("tauntboss")
				else
					warnArcanePunishment:Show(args.destName, amount)
				end
			end
		end
		ArcanePunishmentStack:Start()
	elseif spellId == 312213 or spellId == 317163 then
		if mod:IsDifficulty("normal25") then
			showShieldHealthBar(self, args.destGUID, args.spellName, 400000)
		else
			showShieldHealthBar(self, args.destGUID, args.spellName, 1400000)
		end
	elseif spellId == 317165 and args:IsPlayer() then
		specWarnTimelessWhirlwindsGTFO:Show(args.spellName)
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 312204 or spellId == 317156 then
		if self.Options.SetIconOnErapTargets then
			self:RemoveIcon(args.destName)
		end
	elseif spellId == 312206 or spellId == 317158 then
		if self.Options.SetIconTempCascIcon then
			self:RemoveIcon(args.destName)
			self.vb.TempCascIcon = 8
		end
		if self.Options.InfoFrame then
			DBM.InfoFrame:Hide()
		end
		if args:IsPlayer() then
			yellTemporalCascadeFade:Cancel()
		end
	elseif args:IsSpellID(312208, 317160, 317161, 312209) then
		if self.Options.SetIconOnRevCascTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 317160)
		end
		if args:IsPlayer() then
			yellReverseCascadeFade:Cancel()
		end
	elseif spellId == 312213 or spellId == 317163 then
		specWarnReturnInterrupt:Show()
		specWarnReturnInterrupt:Play("kickcast")
		hideShieldHealthBar()
	end
end

function mod:UNIT_HEALTH(uId)
	if mod:IsDifficulty("heroic25") then
		if self.vb.phase == 1 and not warned_CopSoon and self:GetUnitCreatureId(uId) == 50609 and
			UnitHealth(uId) / UnitHealthMax(uId) <= 0.53 then
			warned_CopSoon = true
			specWarnReplicaSpawnedSoon:Show()
		end
		if self.vb.phase == 1 and not warned_Cop and self:GetUnitCreatureId(uId) == 50609 and
			UnitHealth(uId) / UnitHealthMax(uId) <= 0.50 then
			warned_Cop = true
			DBM.BossHealth:AddBoss(50610, L.name)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Bronze/Imporus.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Imporus", addon, 3)
local L = mod:GetLocalizedStrings()

local CL = DBM_COMMON_L
mod:SetRevision("20261219000000")

mod:SetCreatureID(50608)
mod:RegisterCombat("combat", 50608)
mod:SetUsedIcons(8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 316523 316526 312197 312194",
	"SPELL_CAST_SUCCESS 316519 316520 312199",
	"SPELL_AURA_APPLIED 312199 316508",
	"SPELL_AURA_APPLIED_DOSE 316508"

)

local warnRezonansCast    = mod:NewSpellAnnounce(316523, 3)
local warnBurningTimeCast = mod:NewSpellAnnounce(316526, 3)

local warnTemporalBeat = mod:NewStackAnnounce(316508, 5, nil, "Tank")

local specWarnnBurningTimeSoon = mod:NewSpecialWarningSoon(316526, nil, nil, nil, 1, 2)
local specWarnnRezonansSoon    = mod:NewSpecialWarningSoon(316523, nil, nil, nil, 4, 2)
local specWarnTemporalStack    = mod:NewSpecialWarningStack(316508, "Tank", 8, nil, nil, 1, 2)
local specWarnTemporalBeat     = mod:NewSpecialWarningTaunt(316508, "Tank", nil, nil, 1, 2)

local RezonansCast    = mod:NewCastTimer(3, 316523, nil, nil, nil, 2)
local BurningTimeCast = mod:NewCastTimer(3, 316526, nil, nil, nil, 2)
local enrage          = mod:NewBerserkTimer(600)

mod:AddSetIconOption("SetIconOnTemporalBeat", 316519, true, false, { 8 })

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE25)
local RezonansCDOb    = mod:NewCDTimer(33, 312194, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local BurningTimeCDOb = mod:NewCDTimer(33, 312197, nil, nil, nil, 3, nil, CL.DEADLY_ICON)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE25)

local warnTemporalArrow = mod:NewTargetAnnounce(316519, 4)

local TemporalBeatStack = mod:NewBuffActiveTimer(30, 316508, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local IadCD             = mod:NewCDTimer(58, 312199, nil, nil, nil, 3, nil, CL.POISON_ICON)
local RezonansCD        = mod:NewCDTimer(53, 316523, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local BurningTimeCD     = mod:NewCDTimer(53, 316526, nil, nil, nil, 1, nil, CL.DEADLY_ICON)
local TemporalArrow     = mod:NewCDTimer(20, 316519, nil, nil, nil, 3)

mod:AddBoolOption("YellOnTemporalCrash", true, "announce")
mod:AddBoolOption("RangeFrame", true)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 50608, "Imporus")

	IadCD:Start(10)
	if mod:IsDifficulty("heroic25") then
		enrage:Start()
		TemporalArrow:Start(-delay)
		RezonansCD:Start(50)
		specWarnnRezonansSoon:Schedule(41)
	else
		RezonansCD:Start(30)
		specWarnnRezonansSoon:Schedule(22)
	end
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(8)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 50608, "Imporus", wipe)

	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)

	if args:IsSpellID(316523) then
		warnRezonansCast:Show()
		RezonansCast:Start()
		BurningTimeCD:Start()
		specWarnnBurningTimeSoon:Schedule(48)
	elseif args:IsSpellID(316526) then
		warnBurningTimeCast:Show()
		BurningTimeCast:Start()
		RezonansCD:Start()
		specWarnnRezonansSoon:Schedule(43)
	elseif args:IsSpellID(312197) then
		if self:IsTank() and not DBM:UnitDebuff("player", args.spellId) then
			specWarnTemporalBeat:Show(args.destName)
			specWarnTemporalBeat:Play("tauntboss")
		end
		warnBurningTimeCast:Show()
		BurningTimeCast:Start()
		RezonansCDOb:Start()
		specWarnnRezonansSoon:Schedule(25)
	elseif args:IsSpellID(312194) then
		if self:IsTank() and not DBM:UnitDebuff("player", args.spellId) then
			specWarnTemporalBeat:Show(args.destName)
			specWarnTemporalBeat:Play("tauntboss")
		end
		warnRezonansCast:Show()
		RezonansCast:Start()
		BurningTimeCDOb:Start()
		specWarnnBurningTimeSoon:Schedule(25)
	end
end

function mod:SPELL_AURA_APPLIED(args)

	if args:IsSpellID(312199) and self:AntiSpam(3, 1) then
		IadCD:Start()
	elseif args:IsSpellID(316508) then
		local amount = args.amount or 1
		if amount >= 8 and self:IsTank() then
			if args:IsPlayer() then
				specWarnTemporalStack:Show(amount)
				specWarnTemporalStack:Play("stackhigh")
			else
				if not UnitIsDeadOrGhost("player") and not DBM:UnitDebuff("player", args.spellId) then
					specWarnTemporalBeat:Show(args.destName)
					specWarnTemporalBeat:Play("tauntboss")
				else
					warnTemporalBeat:Show(args.destName, amount)
				end
			end
		end
		TemporalBeatStack:Start()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(316519,316520) then
		TemporalArrow:Start()
		self:ScheduleMethod(0.1, "TemporalBeatTarget")
	elseif args:IsSpellID(312199) then
		IadCD:Start()
	end
end

function mod:TemporalBeatTarget()
	local target = self:GetBossTarget(50608)
	if not target then return end
	if mod:LatencyCheck() then
		self:SendSync("CrashOn", target)
	end
end

function mod:OnSync(msg, target)
	if msg == "CrashOn" then
		TemporalArrow:Start()
		warnTemporalArrow:Show(target)
		if self.Options.SetIconOnTemporalBeat then
			self:SetIcon(target, 8, 5)

		end
		if target == UnitName("player") then
			warnTemporalArrow:Show()
			if self.Options.YellOnTemporalCrash then
				SendChatMessage(L.YellCrash, "SAY")
			else
				SendChatMessage(L.YellCrash, "RAID")
			end
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Bronze/Murozond.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Murozond", addon, 3)
local L = mod:GetLocalizedStrings()

local CL  = DBM_COMMON_L
mod:SetRevision("20261219000000")

mod:SetCreatureID(50612)
mod:RegisterCombat("combat", 50612)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 313116 313120 313118 313122 317252 317253 317255 317262 313115",
	"SPELL_CAST_SUCCESS 317259 313122",
	"SPELL_AURA_APPLIED 313122 313115 313129 313130 317260 317256 313119 317262 317252 317259 317261",
	"SPELL_AURA_APPLIED_DOSE 313122 313115 313129 313130 317260 313119 317256 317262 317252",

	"SPELL_AURA_REMOVED 313122 317262",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_HEALTH"
)

mod:AddTimerLine(CL.INTERMISSION)
local warnPhase1           = mod:NewPhaseAnnounce(1, 2)
local warnPhase2Soon       = mod:NewPrePhaseAnnounce(2, 2)

local timerEndTimeCD       = mod:NewCDCountTimer(180, 313122, nil, nil, nil, 2)

local warnPhase2           = mod:NewPhaseAnnounce(2, 2)
local warnEndofTimeSoonEnd = mod:NewAnnounce("EndofTimeSoonEnd", 2, 313122, nil, nil, nil, 313122)

local specWarnPerPhase     = mod:NewSpecialWarning("PrePhase", nil, nil, nil, 1, 6, nil, nil, 313122)
local specwarnBelay        = mod:NewSpecialWarning("BelayaSfera", nil, nil, nil, 1, 6, nil, nil, 313125)
local specwarnCern         = mod:NewSpecialWarning("Cernsfera", nil, nil, nil, 1, 6, nil, nil, 313126)
local specwarnPerebejka    = mod:NewSpecialWarning("Perebejkai", nil, nil, nil, 1, 6, nil, nil, 313122)

local EndofTime            = mod:NewCastTimer(10, 313122, nil, nil, nil, 2)
local EndofTimeBuff        = mod:NewBuffActiveTimer(60, 313122, nil, nil, nil, 3, nil, CL.DEADLY_ICON)

mod:AddBoolOption("AnnounceOrb", false)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE25)

local warnBredHM            = mod:NewStackAnnounce(317252, 5, nil, "Tank")
local specwarnReflectSpells = mod:NewSpecialWarningCast(317262, "-Healer", nil, nil, 3, 2)
local specWarnTimeTrapGTFO  = mod:NewSpecialWarningGTFO(317260, nil, nil, nil, 3, 2)

local DistortionWaveHM      = mod:NewCDTimer(40, 317253, nil, nil, nil, 5, nil, CL.HEALER_ICON)
local timerReflectBuff      = mod:NewBuffActiveTimer(4, 317262, nil, nil, nil, 2)
local TimeTrapCD            = mod:NewCDTimer(30, 317259, nil, nil, nil, 3)
local BreathofInfinityHm    = mod:NewCDTimer(15, 317252, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local ReflectSpellsCD       = mod:NewCDTimer(20, 317262, nil, "SpellCaster|-Healer", nil, 3, nil, CL.DEADLY_ICON, nil, 1)
local timerBredHM           = mod:NewTargetTimer(120, 317252, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local TerrifyingFutureHM    = mod:NewCDTimer(40, 317255, nil, "Melee", nil, 2, nil, CL.DEADLY_ICON, nil, 1)
local GibVremea             = mod:NewCDTimer(5, 317258, nil, nil, nil, 4, nil, CL.HEALER_ICON)

mod:AddBoolOption("GibVr", false)

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE25)
local warnBred             = mod:NewStackAnnounce(313115, 5, nil, "Tank")

local warnTerrifyingFuture = mod:NewSpecialWarningLookAway(313118, "Melee", nil, nil, 2, 2)

local DistortionWave       = mod:NewCDTimer(40, 313116, nil, nil, nil, 2)
local SummoningtheTimeless = mod:NewCDTimer(90, 313120, nil, nil, nil, 2)
local BreathofInfinity     = mod:NewCDTimer(50, 313115, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerBred            = mod:NewTargetTimer(60, 313115, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local TerrifyingFuture     = mod:NewCDTimer(40, 313118, nil, "Melee", nil, 2, nil, CL.DEADLY_ICON, nil, 1)

local warned_preP1         = false
local warned_preP2         = false
mod.vb.endTimeCount              = 0
mod.vb.FearMili            = 0

mod:AddBoolOption("AnnounceFails", false, "announce")
mod:AddBoolOption("AnnounceFear", false, "announce")
local FearTargets = {}

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 50612, "Murozond")
	self.vb.endTimeCount = 0
	self.vb.FearMili = 0
	mod:SetStage(1)
	if mod:IsDifficulty("heroic25") then
		timerEndTimeCD:Start(nil, self.vb.endTimeCount + 1)
		SummoningtheTimeless:Start(10)
		ReflectSpellsCD:Start(24)
		TerrifyingFutureHM:Start()
		TimeTrapCD:Start(30)
		if self.Options.GibVr then
			GibVremea:Start()
			self:ScheduleMethod(5, "Vremea")
		end
	else
		DistortionWave:Start(20)
		SummoningtheTimeless:Start(35)
		BreathofInfinity:Start()
		TerrifyingFuture:Start()
	end

	if self.Options.AnnounceFear then
		self:ScheduleMethod(38, "AnnonceF")
	end
	table.wipe(FearTargets)
end

local FearFails = {}
local function FearFails1(e1, e2)
	return (FearTargets[e1] or 0) > (FearTargets[e2] or 0)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 50612, "Murozond", wipe)
	DistortionWave:Stop()
	SummoningtheTimeless:Stop()
	BreathofInfinity:Stop()
	TerrifyingFuture:Stop()
	warnTerrifyingFuture:Cancel()
	warnEndofTimeSoonEnd:Cancel()
	if self.Options.GibVr then
		GibVremea:Stop()
		self:UnscheduleMethod("Vremea")
	end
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
	local spellId = args.spellId
	if spellId == 313116 then
		DistortionWave:Start()
	elseif spellId == 313115 then
		BreathofInfinity:Start()
	elseif spellId == 313120 then
		if mod:IsDifficulty("heroic25") then
			SummoningtheTimeless:Start(90)
		else
			SummoningtheTimeless:Start()
		end
	elseif spellId == 313118 then
		TerrifyingFuture:Start()
		warnTerrifyingFuture:Show()
		if self.Options.AnnounceFear then
			self:ScheduleMethod(38, "AnnonceF")
		end
	elseif spellId == 313122 and not warned_preP2 then
		self.vb.endTimeCount = self.vb.endTimeCount + 1
		EndofTime:Start()
		warnEndofTimeSoonEnd:Schedule(65)
		self:SetStage(2)
		warnPhase2:Show()
		warned_preP2 = true
		specwarnPerebejka:Schedule(19)
		self:ScheduleMethod(19, "Perebejka")
		if mod:IsDifficulty("heroic25") then
			specWarnPerPhase:Show()
			timerEndTimeCD:Stop()
			self:ScheduleMethod(0.1, "StopBossCastHM")
		else
			self:ScheduleMethod(0.1, "StopBossCast")
		end
		if self.Options.AnnounceFear then
			self:UnscheduleMethod("AnnonceF")
		end
	end

	if spellId == 317252 then
		BreathofInfinityHm:Start()
	elseif spellId == 317253 then
		DistortionWaveHM:Start()
	elseif spellId == 317255 then
		TerrifyingFutureHM:Start()
		warnTerrifyingFuture:Show()
		if self.Options.AnnounceFear then
			self:ScheduleMethod(38, "AnnonceF")
		end
	elseif spellId == 317262 then
		specwarnReflectSpells:Show()
	end
end

function mod:Perebejka()
	if self:GetStage() == 2 then
		specwarnPerebejka:Schedule(15)
		self:ScheduleMethod(15, "Perebejka")
	end
end

function mod:Vremea()
	if self.Options.GibVr then
		GibVremea:Start()
		self:ScheduleMethod(5, "Vremea")
	end
end

function mod:AnnonceF()
	SendChatMessage(L.FearSoon, "SAY", nil, nil)
end

function mod:StopBossCastHM()
	if SummoningtheTimeless:GetRemaining() then
		local elapsed, total = SummoningtheTimeless:GetTime()
		local extend = total - elapsed
		SummoningtheTimeless:Stop()
		SummoningtheTimeless:Update(0, 75 + extend)
	end
	if ReflectSpellsCD:GetRemaining() then
		local elapsed, total = ReflectSpellsCD:GetTime()
		local extend = total - elapsed
		ReflectSpellsCD:Stop()
		ReflectSpellsCD:Update(0, 75 + extend)
	end
	if TimeTrapCD:GetRemaining() then
		local elapsed, total = TimeTrapCD:GetTime()
		local extend = total - elapsed
		TimeTrapCD:Stop()
		TimeTrapCD:Update(0, 75 + extend)
	end
	if BreathofInfinityHm:GetRemaining() then
		local elapsed, total = BreathofInfinityHm:GetTime()
		local extend = total - elapsed
		BreathofInfinityHm:Stop()
		BreathofInfinityHm:Update(0, 75 + extend)
	end
	if TerrifyingFutureHM:GetRemaining() then
		local elapsed, total = TerrifyingFutureHM:GetTime()
		local extend = total - elapsed
		TerrifyingFutureHM:Stop()
		TerrifyingFutureHM:Update(0, 75 + extend)
	end
end

function mod:StopBossCast()
	if SummoningtheTimeless:GetRemaining() then
		local elapsed, total = SummoningtheTimeless:GetTime()
		local extend = total - elapsed
		SummoningtheTimeless:Stop()
		SummoningtheTimeless:Update(0, 75 + extend)
	end
	if DistortionWave:GetRemaining() then
		local elapsed, total = DistortionWave:GetTime()
		local extend = total - elapsed
		DistortionWave:Stop()
		DistortionWave:Update(0, 75 + extend)
	end
	if BreathofInfinity:GetRemaining() then
		local elapsed, total = BreathofInfinity:GetTime()
		local extend = total - elapsed
		BreathofInfinity:Stop()
		BreathofInfinity:Update(0, 75 + extend)
	end
	if TerrifyingFuture:GetRemaining() then
		local elapsed, total = TerrifyingFuture:GetTime()
		local extend = total - elapsed
		TerrifyingFuture:Stop()
		TerrifyingFuture:Update(0, 75 + extend)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 313122 and args:IsPlayer() then
		EndofTimeBuff:Start()
	elseif spellId == 313115 then
		warnBred:Show(args.destName, args.amount or 1)
		timerBred:Start(args.destName)
	elseif spellId == 313129 and args:IsPlayer() and self.Options.AnnounceOrb then
		specwarnCern:Schedule(1)
	elseif spellId == 313130 and args:IsPlayer() and self.Options.AnnounceOrb then
		specwarnBelay:Schedule(1)

	elseif spellId == 317262 then
		timerReflectBuff:Start()
	elseif args:IsSpellID(317260, 317259, 317261) and args:IsPlayer() then
		specWarnTimeTrapGTFO:Show(args.spellName)
	elseif spellId == 317252 then
		warnBredHM:Show(args.destName, args.amount or 1)
		timerBredHM:Start(args.destName)
	elseif args:IsSpellID(313119, 317256) and args.sourceName == L.name and args.destName then
		FearTargets[args.destName] = (FearTargets[args.destName] or 0) + 1
		if self.Options.AnnounceFails then
			SendChatMessage(L.FearOn:format(args.destName), "RAID")
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 317259 then
		TimeTrapCD:Start()
	elseif spellId == 313122 then
		specwarnPerebejka:Cancel()
		self:UnscheduleMethod("Perebejka")
		specwarnPerebejka:Schedule(9)
		self:ScheduleMethod(9, "Perebejka")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	local cid = self:GetCIDFromGUID(args.destGUID)
	if spellId == 313122 then
		if cid == 50612 and self:GetStage() == 2 then
			mod:SetStage(1)
			warned_preP1 = false
			warned_preP2 = false
			warnEndofTimeSoonEnd:Cancel()
			specwarnPerebejka:Cancel()
			self:UnscheduleMethod("Perebejka")
			warnPhase1:Show()
			if mod:IsDifficulty("heroic25") then
				timerEndTimeCD:Start(nil, self.vb.endTimeCount + 1)
			end
		end
	end

end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.Ref1 or msg:find(L.Ref1) then
		ReflectSpellsCD:Start(23)
	elseif msg == L.Ref2 or msg:find(L.Ref2) then
		ReflectSpellsCD:Start(26)
	elseif msg == L.Ref3 or msg:find(L.Ref3) then
		ReflectSpellsCD:Start(27)
	end
end

function mod:UNIT_HEALTH(uId)
	if not self:IsStage(1) or warned_preP1 or self:GetUnitCreatureId(uId) ~= 50612 then return end
	local hp = DBM:GetBossHPByUnitID(uId)
	if hp and hp < 100 and hp > 25 and hp % 25 < 3 then
		warned_preP1 = true
		warnPhase2Soon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end
