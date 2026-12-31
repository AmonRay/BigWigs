-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Naxx", kind = "RAID",
  name = ru and "Наксрамас" or "Naxxramas",
  mapId = {536},
  zone = ru and {"Наксрамас"} or {"Naxxramas"},
  subTabs = ru and {"Паучий квартал", "Квартал Мерзости", "Чумной квартал", "Военный квартал", "Логово ледяного змея"} or {"Arachnid Quarter", "Construct Quarter", "Plague Quarter", "Military Quarter", "Frostwyrm Lair"},
  zonesEN = {"Naxxramas"}, zonesRU = {"Наксрамас"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Anub'Rekhan")

L:SetGeneralLocalization({
	name = "Anub'Rekhan"
})

L:SetOptionLocalization({
	ArachnophobiaTimer	= "Show timer for Arachnophobia (achievement)"
})

L:SetMiscLocalization({
	ArachnophobiaTimer	= "Arachnophobia",
	Pull1				= "Yes, run! It makes the blood pump faster!",
	Pull2				= "Just a little taste..."
})

L = DBM:GetModLocalization("Faerlina")

L:SetGeneralLocalization({
	name = "Grand Widow Faerlina"
})

L:SetWarningLocalization({
	WarningEmbraceExpire	= "Widow's Embrace ends in 5 seconds"
})

L:SetOptionLocalization({
	WarningEmbraceExpire	= "Show pre-warning for $spell:28732 fade"
})

L:SetMiscLocalization({
	AbsorbSlime = "begins absorbing poisonous slime",
	Pull					= "Kneel before me, worm!"
})

L = DBM:GetModLocalization("Maexxna")

L:SetGeneralLocalization({
	name = "Maexxna"
})

L:SetWarningLocalization({
	WarningSpidersSoon	= "Maexxna Spiderlings in 5 seconds",
	WarningSpidersNow	= "Maexxna Spiderlings spawned"
})

L:SetTimerLocalization({
	TimerSpider	= "Next Maexxna Spiderlings"
})

L:SetOptionLocalization({
	WarningSpidersSoon	= "Show pre-warning for Maexxna Spiderlings",
	WarningSpidersNow	= "Show warning for Maexxna Spiderlings",
	TimerSpider			= "Show timer for next Maexxna Spiderlings"
})

L:SetMiscLocalization({
	ArachnophobiaTimer	= "Arachnophobia"
})

L = DBM:GetModLocalization("Noth")

L:SetGeneralLocalization({
	name = "Noth the Plaguebringer"
})

L:SetWarningLocalization({
	WarningTeleportNow	= "Teleported",
	WarningTeleportSoon	= "Teleport in 20 seconds"
})

L:SetTimerLocalization({
	TimerTeleport		= "Teleport",
	TimerTeleportBack	= "Teleport back"
})

L:SetOptionLocalization({
	WarningTeleportNow	= "Show warning for Teleport",
	WarningTeleportSoon	= "Show pre-warning for Teleport",
	TimerTeleport		= "Show timer for Teleport",
	TimerTeleportBack	= "Show timer for Teleport back"
})

L:SetMiscLocalization({
	Pull				= "Die, trespasser!",
	Adds				= "summons forth Skeletal Warriors!",
	AddsTwo				= "raises more skeletons!"
})

L = DBM:GetModLocalization("Heigan")

L:SetGeneralLocalization({
	name = "Heigan the Unclean"
})

L:SetWarningLocalization({
	WarningTeleportNow	= "Teleported",
	WarningTeleportSoon	= "Teleport in %d seconds"
})

L:SetTimerLocalization({
	TimerTeleport	= "Teleport"
})

L:SetOptionLocalization({
	WarningTeleportNow	= "Show warning for Teleport",
	WarningTeleportSoon	= "Show pre-warning for Teleport",
	TimerTeleport		= "Show timer for Teleport"
})

L:SetMiscLocalization({
	Pull				= "You are mine now."
})

L = DBM:GetModLocalization("Loatheb")

L:SetGeneralLocalization({
	name = "Loatheb"
})

L:SetWarningLocalization({
	WarningHealSoon	= "Healing possible in 3 seconds",
	WarningHealNow	= "Heal now"
})

L:SetOptionLocalization({
	WarningHealSoon		= "Show pre-warning for 3-second healing window",
	WarningHealNow		= "Show warning for 3-second healing window",
	SporeDamageAlert	= "Send whisper to and announce to raid players who damage spores\n(requires announce to be enabled and leader/promoted status)",
	CorruptedSorting	= "Set infoframe sorting behaviour for $spell:55593",
	Alphabetical		= "Sort in alphabetical order",
	Duration			= "Sort by duration"
})

L:SetMiscLocalization({
	SporeDamage = "%s is damaging a spore (%d)."
})

L = DBM:GetModLocalization("Patchwerk")

L:SetGeneralLocalization({
	name = "Patchwerk"
})

L:SetOptionLocalization({
	WarningHateful	= "Post Hateful Strike targets to raid chat\n(requires announce to be enabled and leader/promoted status)"
})

L:SetMiscLocalization({
	yell1			= "Patchwerk want to play!",
	yell2			= "Kel'thuzad make Patchwerk his avatar of war!",
	HatefulStrike	= "Hateful Strike --> %s [%s]"
})

L = DBM:GetModLocalization("Grobbulus")

L:SetGeneralLocalization({
	name = "Grobbulus"
})

L = DBM:GetModLocalization("Gluth")

L:SetGeneralLocalization({
	name = "Gluth"
})

L = DBM:GetModLocalization("Thaddius")

L:SetGeneralLocalization({
	name = "Thaddius"
})

L:SetWarningLocalization({
	WarningChargeChanged	= "Polarity changed to %s",
	WarningChargeNotChanged	= "Polarity did not change"
})

L:SetOptionLocalization({
	WarningChargeChanged	= "Show special warning when your polarity changed",
	WarningChargeNotChanged	= "Show special warning when your polarity did not change",
	ArrowsEnabled			= "Show arrows during $spell:28089",
	TwoCamp					= "Show arrows (normal \"2 camp\" run through strategy)",
	ArrowsRightLeft			= "Show left/right arrows for the \"4 camp\" strategy (show left arrow if polarity changed, right if not)",
	ArrowsInverse			= "Inverse \"4 camp\" strategy (show right arrow if polarity changed, left if not)"
})

L:SetMiscLocalization({
	Active1 = "Kill...",
	Active2 = "Eat... your... bones...",
	Active3 = "Break you!",
	Yell	= "Stalagg crush you!",
	Emote	= "%s overloads!",
	Emote2	= "Tesla Coil overloads!",
	Boss1	= "Feugen",
	Boss2	= "Stalagg",
	Charge1 = "negative",
	Charge2 = "positive"
})

L = DBM:GetModLocalization("Razuvious")

L:SetGeneralLocalization({
	name = "Instructor Razuvious"
})

L:SetWarningLocalization({
	WarningShieldWallSoon	= "Shield Wall ends in 5 seconds"
})

L:SetOptionLocalization({
	WarningShieldWallSoon	= "Show pre-warning for Shield Wall ending"
})

L:SetMiscLocalization({
	Yell1 = "Show them no mercy!",
	Yell2 = "The time for practice is over! Show me what you have learned!",
	Yell3 = "Do as I taught you!",
	Yell4 = "Sweep the leg... Do you have a problem with that?"
})

L = DBM:GetModLocalization("Gothik")

L:SetGeneralLocalization({
	name = "Gothik the Harvester"
})

L:SetWarningLocalization({
	WarningWaveSoon		= "Wave %d: %s in 3 sec",
	WarningWaveSpawned	= "Wave %d: %s spawned",
	WarningRiderDown	= "Rider down",
	WarningKnightDown	= "Knight down",
	WarningPhase2		= "Phase 2"
})

L:SetTimerLocalization({
	TimerGate = "Gate opens",
	TimerWave	= "Wave %d",
	TimerPhase2	= "Phase 2"
})

L:SetOptionLocalization({
	TimerGate = "Show time until the gate opens",
	TimerWave			= "Show timer for next wave",
	TimerPhase2			= "Show timer for Phase 2",
	WarningWaveSoon		= "Show pre-warning for wave",
	WarningWaveSpawned	= "Show warning for wave spawned",
	WarningRiderDown	= "Show warning when an Unrelenting Rider dies",
	WarningKnightDown	= "Show warning when an Unrelenting Death Knight dies"
})

L:SetMiscLocalization({
	Ground = "teleports into the fray",
	yell			= "Foolishly you have sought your own demise.",
	WarningWave1	= "%d %s",
	WarningWave2	= "%d %s and %d %s",
	WarningWave3	= "%d %s, %d %s and %d %s",
	Trainee			= "Trainees",
	Knight			= "Knights",
	Rider			= "Riders"
})

L = DBM:GetModLocalization("Horsemen")

L:SetGeneralLocalization({
	name = "Four Horsemen"
})

L:SetWarningLocalization({
	WarningMarkSoon				= "Mark %d in 3 seconds",
	SpecialWarningMarkOnPlayer	= "%s: %s"
})

L:SetOptionLocalization({
	WarningMarkSoon				= "Show pre-warning for Mark",
	SpecialWarningMarkOnPlayer	= "Show special warning when you are affected by more than 4 marks"
})

L:SetMiscLocalization({
	Korthazz	= "Thane Korth'azz",
	Rivendare	= "Baron Rivendare",
	Blaumeux	= "Lady Blaumeux",
	Zeliek		= "Sir Zeliek"
})

L = DBM:GetModLocalization("Sapphiron")

L:SetGeneralLocalization({
	name = "Sapphiron"
})

L:SetWarningLocalization({
	WarningAirPhaseSoon	= "Air phase in 10 seconds",
	WarningAirPhaseNow	= "Air phase",
	WarningLanded		= "Sapphiron landed",
	SpecWarnSapphLow	= "Sapphiron can't fly!"
})

L:SetTimerLocalization({
	TimerAir		= "Air phase",
	TimerLanding	= "Landing"
})

L:SetOptionLocalization({
	WarningAirPhaseSoon	= "Show pre-warning for air phase",
	WarningAirPhaseNow	= "Announce air phase",
	WarningLanded		= "Announce ground phase",
	TimerAir			= "Show timer for air phase",
	TimerLanding		= "Show timer for landing",
	SpecWarnSapphLow 	= "Special warning for 10% execute phase (cancel air phase)"
})

L:SetMiscLocalization({
	Ground = "resumes his attack",
	EmoteBreath			= "%s takes a deep breath."
})

L = DBM:GetModLocalization("Kel'Thuzad")

L:SetGeneralLocalization({
	name = "Kel'Thuzad"
})

L:SetWarningLocalization({
	specwarnP2Soon	= "Kel'Thuzad engages in 10 Seconds",
	warnAddsSoon	= "Guardians of Icecrown incoming soon"
})

L:SetTimerLocalization({
	TimerSpecial = "Special ability",
	TimerPhase2	= "Phase 2"
})

L:SetOptionLocalization({
	TimerSpecial = "Show time until the next special ability",
	TimerPhase2			= "Show timer for Phase 2",
	specwarnP2Soon		= "Show special warning 10 seconds before Kel'Thuzad engages",
	warnAddsSoon		= "Show pre-warning for Guardians of Icecrown"
})

L:SetMiscLocalization({
	Engage = "Kel'Thuzad strikes",
	Yell		= "Minions, servants, soldiers of the cold dark! Obey the call of Kel'Thuzad!",
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Anub'Rekhan")

L:SetGeneralLocalization({
	name = "Ануб'Рекан"
})

L:SetOptionLocalization({
	ArachnophobiaTimer	= "Отсчет времени для Арахнофобия (достижение)"
})

L:SetMiscLocalization({
	ArachnophobiaTimer	= "Арахнофобия",
	Pull1				= "Бегите, бегите! Я люблю горячую кровь!",
	Pull2				= "Посмотрим, какие вы на вкус!"
})

L = DBM:GetModLocalization("Faerlina")

L:SetGeneralLocalization({
	name = "Великая вдова Фарлина"
})

L:SetWarningLocalization({
	WarningEmbraceExpire	= "Объятие Вдовы через 5 секунд"
})

L:SetOptionLocalization({
	WarningEmbraceExpire	= "Предупреждение, когда Объятие Вдовы исчезает"
})

L:SetMiscLocalization({
	AbsorbSlime = "начинает поглощать ядовитую жижу",
	Pull = "На колени, червь!"
})

L = DBM:GetModLocalization("Maexxna")

L:SetGeneralLocalization({
	name = "Мексна"
})

L:SetWarningLocalization({
	WarningSpidersSoon	= "Паученыши Мексны через 5 секунд",
	WarningSpidersNow	= "В паутине появляются паучата"
})

L:SetTimerLocalization({
	TimerSpider	= "Паученыши Мексны"
})

L:SetOptionLocalization({
	WarningSpidersSoon	= "Предупреждать перед следующим призывом Паученышей Мексны",
	WarningSpidersNow	= "Предупреждение для призыва Паученышей Мексны",
	TimerSpider			= "Отсчет времени до Паученышей Мексны"
})

L:SetMiscLocalization({
	ArachnophobiaTimer	= "Арахнофобия"
})

L = DBM:GetModLocalization("Noth")

L:SetGeneralLocalization({
	name = "Нот Чумной"
})

L:SetWarningLocalization({
	WarningTeleportNow	= "Телепортация",
	WarningTeleportSoon	= "Телепортация через 20 секунд"
})

L:SetTimerLocalization({
	TimerTeleport		= "Телепортация",
	TimerTeleportBack	= "Телепортация обратно"
})

L:SetOptionLocalization({
	WarningTeleportNow	= "Предупреждение о телепортации",
	WarningTeleportSoon	= "Предупреждать перед следующей телепортацией",
	TimerTeleport		= "Отсчет времени до телепортации",
	TimerTeleportBack	= "Отсчет времени до обратной телепортации"
})

L:SetMiscLocalization({
	Pull				= "Смерть чужакам!",
	Adds				= "призывает скелетов-воинов!",
	AddsTwo				= "поднимает новых скелетов!"
})

L = DBM:GetModLocalization("Heigan")

L:SetGeneralLocalization({
	name = "Хейган Нечестивый"
})

L:SetWarningLocalization({
	WarningTeleportNow	= "Телепортация",
	WarningTeleportSoon	= "Телепортация через %d сек."
})

L:SetTimerLocalization({
	TimerTeleport	= "Телепортация"
})

L:SetOptionLocalization({
	WarningTeleportNow	= "Предупреждение о телепортации",
	WarningTeleportSoon	= "Предупреждать перед следующей телепортацией",
	TimerTeleport		= "Отсчет времени до телепортации"
})

L:SetMiscLocalization({
	Pull				= "Теперь вы принадлежите мне!"
})

L = DBM:GetModLocalization("Loatheb")

L:SetGeneralLocalization({
	name = "Лотхиб"
})

L:SetWarningLocalization({
	WarningHealSoon	= "Можно исцелять через 3 секунды",
	WarningHealNow	= "Исцеляйте сейчас"
})

L:SetOptionLocalization({
	WarningHealSoon		= "Предупреждать заранее перед 3-х секундным окном исцеления",
	WarningHealNow		= "Предупреждение для 3-х секундного окна исцеления",
	SporeDamageAlert	= "Сообщать шепотом и объявлять в рейд игроков, наносящих урон спорам\n(требуются права лидера или помощника)",
	CorruptedSorting	= "Set infoframe sorting behaviour for $spell:55593",
	Alphabetical		= "Sort in alphabetical order",
	Duration			= "Sort by duration"
})

L:SetMiscLocalization({
	SporeDamage = "%s наносит урон споре (%d)."
})

L = DBM:GetModLocalization("Patchwerk")

L:SetGeneralLocalization({
	name = "Лоскутик"
})

L:SetOptionLocalization({
	WarningHateful	= "Объявлять цели под Ударом ненависти\n(требуются права лидера или помощника)"
})

L:SetMiscLocalization({
	yell1			= "Лоскутик хочет поиграть!",
	yell2			= "Кел'Тузад объявил Лоскутика воплощением войны!",
	HatefulStrike	= "Удар ненависти --> %s [%s]"
})

L = DBM:GetModLocalization("Grobbulus")

L:SetGeneralLocalization({
	name = "Гроббулус"
})

L = DBM:GetModLocalization("Gluth")

L:SetGeneralLocalization({
	name = "Глут"
})

L = DBM:GetModLocalization("Thaddius")

L:SetGeneralLocalization({
	name = "Таддиус"
})

L:SetWarningLocalization({
	WarningChargeChanged	= "Полярность изменена на %s",
	WarningChargeNotChanged	= "Полярность не изменена"
})

L:SetOptionLocalization({
	WarningChargeChanged	= "Предупреждение, когда ваша полярность изменена",
	WarningChargeNotChanged	= "Предупреждение, когда ваша полярность не изменена",
	ArrowsEnabled			= "Отображать стрелки (обычная \"2-сторонняя\" стратегия)",
	ArrowsRightLeft			= "Стрелки влево/вправо для \"4-сторонней\" стратегии",
	ArrowsInverse			= "Обратная \"4-сторонняя\" стратегия (вправо, если полярность изменена, влево, если нет)"
})

L:SetMiscLocalization({
	Active1 = "Убью...",
	Active2 = "Я сожру... ваши... кости...",
	Active3 = "Растерзаю!!!",
	Yell	= "Сталагг сокрушить вас!",
	Emote	= "%s перезагружается!",
	Emote2	= "Катушка Теслы перезагружается!",
	Boss1	= "Фойген",
	Boss2	= "Сталагг",
	Charge1 = "отрицательную",
	Charge2 = "положительную"
})

L = DBM:GetModLocalization("Razuvious")

L:SetGeneralLocalization({
	name = "Инструктор Разувий"
})

L:SetWarningLocalization({
	WarningShieldWallSoon	= "Стена костей закончится через 5 секунд"
})

L:SetOptionLocalization({
	WarningShieldWallSoon	= "Предупреждать о скором исчезновении Стены костей"
})

L:SetMiscLocalization({
	Yell1 = "Покажите мне, на что способны!",
	Yell2 = "Обучение окончено! Покажите мне, что вы усвоили!",
	Yell3 = "Вспомните, чему я вас учил!",
	Yell4 = "Выше ногу! Или у тебя с этим проблемы?"
})

L = DBM:GetModLocalization("Gothik")

L:SetGeneralLocalization({
	name = "Готик Жнец"
})

L:SetWarningLocalization({
	WarningWaveSoon		= "Волна %d: %s через 3 секунды",
	WarningWaveSpawned	= "Волна %d: %s призван",
	WarningRiderDown	= "Всадник мертв",
	WarningKnightDown	= "Рыцарь мертв",
	WarningPhase2		= "Фаза 2"
})

L:SetTimerLocalization({
	TimerGate = "Открытие ворот",
	TimerWave	= "Волна %d",
	TimerPhase2	= "Фаза 2"
})

L:SetOptionLocalization({
	TimerGate = "Показывать время до открытия ворот",
	TimerWave			= "Отсчет времени до волны",
	TimerPhase2			= "Отсчет времени до фазы 2",
	WarningWaveSoon		= "Предупреждать перед следующей волной",
	WarningWaveSpawned	= "Предупреждение для волны призыва",
	WarningRiderDown	= "Предупреждение, когда всадник мертв",
	WarningKnightDown	= "Предупреждение, когда рыцарь мертв"
})

L:SetMiscLocalization({
	Ground = "телепортируется в гущу боя",
	yell			= "Глупо было искать свою смерть.",
	WarningWave1	= "%d %s",
	WarningWave2	= "%d %s и %d %s",
	WarningWave3	= "%d %s, %d %s и %d %s",
	Trainee			= "Ученика",
	Knight			= "Рыцаря",
	Rider			= "Всадника"
})

L = DBM:GetModLocalization("Horsemen")

L:SetGeneralLocalization({
	name = "Четыре Всадника"
})

L:SetWarningLocalization({
	WarningMarkSoon				= "Знак %d через 3 секунды",
	SpecialWarningMarkOnPlayer	= "%s: %s"
})

L:SetOptionLocalization({
	WarningMarkSoon				= "Предупреждать перед следующими знаками",
	SpecialWarningMarkOnPlayer	= "Спец-предупреждение, когда >4 знаков на вас"
})

L:SetMiscLocalization({
	Korthazz	= "Тан Кортазз",
	Rivendare	= "Барон Ривендер",
	Blaumeux	= "Леди Бломе",
	Zeliek		= "Сэр Зелиек"
})

L = DBM:GetModLocalization("Sapphiron")

L:SetGeneralLocalization({
	name = "Сапфирон"
})

L:SetWarningLocalization({
	WarningAirPhaseSoon	= "Воздушная фаза через 10 секунд",
	WarningAirPhaseNow	= "Воздушная фаза",
	WarningLanded		= "Сапфирон приземляется",
	WarningDeepBreath	= "Ледяное дыхание",
	SpecWarnSapphLow	= "У Сапфирона нет сил взлететь"
})

L:SetTimerLocalization({
	TimerAir		= "Воздушная фаза",
	TimerLanding	= "Приземление",
	TimerIceBlast	= "Ледяное дыхание"
})

L:SetOptionLocalization({
	WarningAirPhaseSoon	= "Предупреждать о приближении Воздушной фазы",
	WarningAirPhaseNow	= "Объявлять Воздушную фазу",
	WarningLanded		= "Объявлять Наземную фазу",
	TimerAir			= "Отсчет времени до Воздушной фазы",
	TimerLanding		= "Отсчет времени до приземления",
	TimerIceBlast		= "Отсчет времени до Ледяного дыхания",
	WarningDeepBreath	= "Специальное объявление Ледяного Дыхания",
	SpecWarnSapphLow	= "Спец-предупреждения для 10% босса(отмена воздушной фазы)"
})

L:SetMiscLocalization({
	Ground = "возобновляет свою атаку",
	EmoteBreath			= "%s глубоко вдыхает."
})

L = DBM:GetModLocalization("Kel'Thuzad")

L:SetGeneralLocalization({
	name = "Кел'Тузад"
})

L:SetWarningLocalization({
	specwarnP2Soon	= "Кел'Тузад вступает в бой через 10 секунд",
	warnAddsSoon	= "Скоро прибытие Стражей Ледяной Короны"
})

L:SetTimerLocalization({
	TimerSpecial = "Особая способность",
	TimerPhase2	= "Фаза 2"
})

L:SetOptionLocalization({
	TimerSpecial = "Показывать время до следующей особой способности",
	TimerPhase2			= "Отсчет времени до фазы 2",
	specwarnP2Soon		= "Спец-предупреждение за 10 секунд до вступления Кел'Тузада в бой",
	warnAddsSoon		= "Предупреждать заранее о Стражах Ледяной Короны"
})

L:SetMiscLocalization({
	Engage = "Кел'Тузад вступает в бой",
	Yell		= "Соратники, слуги, солдаты холодной тьмы! Повинуйтесь зову Кел'Тузада!",
})
end
loadModule(pack.modId, pack.private)
end

-- ArachnidQuarter/Anub'Rekhan.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Anub'Rekhan", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15956)

mod:RegisterCombat("combat_yell", L.Pull1, L.Pull2)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 372027 372028 372029 372030",
	"SPELL_CAST_START 28785 54021 372023 373617 28783",
	"SPELL_AURA_REMOVED 28785 54021 372027 372028 372029 372030"
)

local warningLocustSoon		= mod:NewSoonAnnounce(28785, 2)
local warningLocustFaded	= mod:NewFadesAnnounce(28785, 1)

local specialWarningLocust	= mod:NewSpecialWarningSpell(28785, nil, nil, nil, 2, 2)

local timerLocustIn			= mod:NewCDTimer(90, 28785, nil, nil, nil, 6)
local timerLocustFade		= mod:NewBuffActiveTimer(23, 28785, nil, nil, nil, 6)

mod:AddBoolOption("ArachnophobiaTimer", true, "timer", nil, nil, nil, "at1859")

local warnDig = mod:NewSpellAnnounce(372023, 2)
local warnSwarm = mod:NewTargetAnnounce(372027, 3)
local specWarnSwarm = mod:NewSpecialWarningMoveAway(372027, nil, nil, nil, 1, 2)
local yellSwarm = mod:NewYell(372027)
local timerDigCD = mod:NewCDTimer(20, 372023)
local timerSwarmCD = mod:NewCDTimer(21, 372027)
local timerSwarm = mod:NewTargetTimer(18, 372027)
local timerImpaleCD = mod:NewCDTimer(17, 28783)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerLocustIn:Start(68 - delay)
		warningLocustSoon:Schedule(58 - delay)
		timerDigCD:Start(20 - delay)
		timerSwarmCD:Start(21 - delay)
		timerImpaleCD:Start(15 - delay)
		return
	end
	if self:IsDifficulty("normal25", "heroic25") then
		timerLocustIn:Start(100)
		warningLocustSoon:Schedule(90)
	else
		timerLocustIn:Start(91)
		warningLocustSoon:Schedule(76)
	end
end

function mod:OnCombatEnd(wipe)
	if not wipe and self.Options.ArachnophobiaTimer then
		DBT:CreateBar(1200, L.ArachnophobiaTimer)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(372023, 373617) then
		warnDig:Show()
		timerDigCD:Start()
	elseif args.spellId == 28783 and self:IsHeroic() then
		timerImpaleCD:Start()
	end
	if args:IsSpellID(28785, 54021) then
		specialWarningLocust:Show()
		specialWarningLocust:Play("aesoon")
		timerLocustIn:Stop()
		if self:IsDifficulty("normal25", "heroic25") then
			timerLocustFade:Start(23)
		else
			timerLocustFade:Start(19)
		end

	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(372027, 372028, 372029, 372030) then
		timerSwarm:Stop(args.destName)
		return
	end
	if args:IsSpellID(28785, 54021)
	and args.auraType == "BUFF" then
		warningLocustFaded:Show()
		timerLocustIn:Start()
		warningLocustSoon:Schedule(62)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(372027, 372028, 372029, 372030) then
		warnSwarm:CombinedShow(0.3, args.destName)
		timerSwarm:Start(args.destName)
		if self:AntiSpam(2, "swarm") then timerSwarmCD:Start() end
		if args:IsPlayer() then
			specWarnSwarm:Show()
			specWarnSwarm:Play("runout")
			yellSwarm:Yell()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ArachnidQuarter/Faerlina.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Faerlina", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15953)

mod:RegisterCombat("combat_yell", L.Pull)

mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"SPELL_CAST_START 372042",
	"SPELL_AURA_APPLIED 28798 54100 28732 54097 28794 54099 372035 372036",
	"SPELL_CAST_SUCCESS 28796 54098 372034 28732 54097 373615",
	"UNIT_DIED"
)

local warnEmbraceActive		= mod:NewSpellAnnounce(28732, 1)
local warnEmbraceExpire		= mod:NewAnnounce("WarningEmbraceExpire", 2, 28732, nil, nil, nil, 28732)
local warnEmbraceExpired	= mod:NewFadesAnnounce(28732, 3)
local warnEnrageSoon		= mod:NewSoonAnnounce(28131, 3)
local warnEnrageNow			= mod:NewSpellAnnounce(28131, 4)

local specWarnEnrage		= mod:NewSpecialWarningDefensive(28131, nil, nil, nil, 3, 2)
local specWarnGTFO			= mod:NewSpecialWarningGTFO(28794, nil, nil, nil, 1, 8)

local timerEmbrace			= mod:NewBuffActiveTimer(30, 28732, nil, nil, nil, 6)
local timerEnrage			= mod:NewCDTimer(60, 28131, nil, nil, nil, 6)
local timerPoisonVolley		= mod:NewNextTimer(12, 54098, nil, nil, nil, 5)

mod.vb.enraged = false

local timerPoisonHail = mod:NewCDTimer(25, 372034)
local timerSplash = mod:NewCDTimer(9, 372042)
local timerAbsorb = mod:NewCDTimer(90, 372041)
local warnPoisonHail = mod:NewSpellAnnounce(372034, 2)
local warnSplash = mod:NewTargetAnnounce(372042, 3)
local warnAbsorb = mod:NewSpellAnnounce(372041, 3)
local specWarnSplash = mod:NewSpecialWarningMoveAway(372042, nil, nil, nil, 1, 2)
local specWarnInstant = mod:NewSpecialWarningYou(372035, nil, nil, nil, 1, 2)
local specWarnFire = mod:NewSpecialWarningYou(372036, nil, nil, nil, 1, 2)
local yellSplash = mod:NewYell(372042)

function mod:SplashTarget(target)
	if not target then return end
	warnSplash:Show(target)
	if target == UnitName("player") then
		specWarnSplash:Show()
		specWarnSplash:Play("runout")
		yellSplash:Yell()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if self:IsHeroic() and msg:find(L.AbsorbSlime, 1, true) then
		warnAbsorb:Show()
		timerAbsorb:Start()
	end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		self.vb.enraged = false
		timerEnrage:Start(70 - delay)
		warnEnrageSoon:Schedule(65 - delay)
		timerPoisonHail:Start(11 - delay)
		timerSplash:Start(8 - delay)
		timerAbsorb:Start(90 - delay)
		return
	end
	timerEnrage:Start(60)
	warnEnrageSoon:Schedule(55 - delay)
	timerPoisonVolley:Start(-delay)
	self.vb.enraged = false
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 372035 and args:IsPlayer() then
		specWarnInstant:Show()
	elseif args.spellId == 372036 and args:IsPlayer() then
		specWarnFire:Show()
	end
	if args:IsSpellID(28798, 54100) then
		self.vb.enraged = true
		if self:IsTanking("player", "boss1", nil, true) then
			specWarnEnrage:Show()
			specWarnEnrage:Play("defensive")
		else
			warnEnrageNow:Show()
		end
	elseif args:IsSpellID(28732, 54097)	and args:GetDestCreatureID() == 15953 then
		self:Embrace()
	elseif args:IsSpellID(28794, 54099) and args:IsPlayer() then
		specWarnGTFO:Show(args.spellName)
		specWarnGTFO:Play("watchfeet")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 372034 then
		warnPoisonHail:Show()
		timerPoisonHail:Start()
	elseif self:IsHeroic() and args:IsSpellID(28732, 54097, 373615) then
		self:Embrace()
	end
	if args:IsSpellID(28796, 54098) then
		timerPoisonVolley:Start(10)
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 15953 then
		warnEnrageSoon:Cancel()
		warnEmbraceExpire:Cancel()
		warnEmbraceExpired:Cancel()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 372042 then
		timerSplash:Start()
		self:BossTargetScanner(args.sourceGUID, "SplashTarget", 0.1, 10)
	end
end

function mod:Embrace()
	if not self:AntiSpam(5, "embrace") then return end
	warnEmbraceExpire:Cancel()
	warnEmbraceExpired:Cancel()
	warnEnrageSoon:Cancel()
	timerEnrage:Stop()
	if self.vb.enraged or self:IsHeroic() then
		timerEnrage:Start(self:IsHeroic() and 70 or 60)
		warnEnrageSoon:Schedule(self:IsHeroic() and 65 or 45)
	end
	timerEmbrace:Start()
	warnEmbraceActive:Show()
	warnEmbraceExpire:Schedule(25)
	warnEmbraceExpired:Schedule(30)
	self.vb.enraged = false
end
end
loadModule(pack.modId, pack.private)
end

-- ArachnidQuarter/Maexxna.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Maexxna", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15952)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED_DOSE 372045",
	"SPELL_AURA_APPLIED 28622 372046 372048 372054",
	"SPELL_CAST_SUCCESS 29484 54125"
)

local warnWebWrap		= mod:NewTargetNoFilterAnnounce(28622, 2)
local warnWebSpraySoon	= mod:NewSoonAnnounce(29484, 1)
local warnWebSprayNow	= mod:NewSpellAnnounce(29484, 3)
local warnSpidersSoon	= mod:NewAnnounce("WarningSpidersSoon", 2, 17332)
local warnSpidersNow	= mod:NewAnnounce("WarningSpidersNow", 4, 17332)

local specWarnWebWrap	= mod:NewSpecialWarningSwitch(28622, "RangedDps", nil, nil, 1, 2)
local yellWebWrap		= mod:NewYellMe(28622)

local timerWebSpray		= mod:NewNextTimer(40, 29484, nil, nil, nil, 2)
local timerWebWrap		= mod:NewNextTimer(39.6, 28622, nil, "RangedDps|Healer", nil, 3)
local timerSpider		= mod:NewTimer(30, "TimerSpider", 17332, nil, nil, 1)

local timerSpiderCall = mod:NewCDTimer(40, 372047)
local timerSticky = mod:NewBuffActiveTimer(9, 372045)
local warnSpiderCall = mod:NewSpellAnnounce(372047, 2)
local warnSpiderTarget = mod:NewTargetAnnounce(372048, 2)
local specWarnRemains = mod:NewSpecialWarningMove(372053, nil, nil, nil, 1, 2)
local specWarnSticky = mod:NewSpecialWarningStack(372045, nil, 6, nil, nil, 1, 2)

local function Spiderlings(self)
	warnSpidersSoon:Schedule(35)
	warnSpidersNow:Schedule(40)
	timerSpider:Start(40)
	self:Unschedule(Spiderlings)
	self:Schedule(40, Spiderlings, self)
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerSpiderCall:Start(30 - delay)
	end
	warnWebSpraySoon:Schedule(35 - delay)
	timerWebSpray:Start(40 - delay)
	timerWebWrap:Start(20.1 - delay)
	warnSpidersSoon:Schedule(25 - delay)
	warnSpidersNow:Schedule(30 - delay)
	timerSpider:Start(30 - delay)
	self:Schedule(30 - delay, Spiderlings, self)
end

function mod:OnCombatEnd(wipe)
	if not wipe then
		if DBT:GetBar(L.ArachnophobiaTimer) then
			DBT:CancelBar(L.ArachnophobiaTimer)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 372046 and self:AntiSpam(3, "spiders") then
		warnSpiderCall:Show()
		timerSpiderCall:Start()
	elseif args.spellId == 372048 then
		warnSpiderTarget:CombinedShow(0.3, args.destName)
	elseif args.spellId == 372054 and args:IsPlayer() and self:AntiSpam(2, "remains") then
		specWarnRemains:Show()
		specWarnRemains:Play("watchfeet")
	end
	if args.spellId == 28622 then
		warnWebWrap:CombinedShow(0.5, args.destName)
		if args.destName == UnitName("player") then
			yellWebWrap:Yell()
		elseif not DBM:UnitDebuff("player", args.spellName) and self:AntiSpam(3, 1) then
			specWarnWebWrap:Show()
			specWarnWebWrap:Play("targetchange")
			timerWebWrap:Start()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(29484, 54125) then
		warnWebSprayNow:Show()
		warnWebSpraySoon:Schedule(35)
		timerWebSpray:Start()
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args.spellId == 372045 and args:IsPlayer() then
		timerSticky:Start()
		if (args.amount or 0) >= 6 then specWarnSticky:Show(args.amount) end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ConstructQuarter/Patchwerk.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Patchwerk", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16028)

mod:RegisterCombat("combat_yell", L.yell1, L.yell2)

mod:RegisterEventsInCombat(
	"UNIT_HEALTH boss1",
	"SPELL_CAST_START 373318 373319 373322",
	"SPELL_DAMAGE 28308 59192",
	"SPELL_MISSED 28308 59192"
)

local enrageTimer	= mod:NewBerserkTimer(360)

mod:AddBoolOption("WarningHateful", false, "announce", nil, nil, nil, 28308)

local timerRot = mod:NewCDTimer(12, 373318)
local timerPlague = mod:NewCDTimer(12, 373319)
local warnRot = mod:NewSpellAnnounce(373318, 2)
local warnPlague = mod:NewSpellAnnounce(373319, 2)
local warnBileSoon = mod:NewSoonAnnounce(373322, 2)
local warnBile = mod:NewSpellAnnounce(373322, 3)

mod.vb.bileThreshold = 80

function mod:UNIT_HEALTH(unit)
	if not self:IsHeroic() or self:GetUnitCreatureId(unit) ~= 16028 then return end
	local maxHealth = UnitHealthMax(unit)
	if maxHealth <= 0 then return end
	local health = UnitHealth(unit) * 100 / maxHealth
	while self.vb.bileThreshold > 0 and health <= self.vb.bileThreshold + 3 do
		if health > self.vb.bileThreshold then warnBileSoon:Show() end
		self.vb.bileThreshold = self.vb.bileThreshold - 20
	end
end

local function announceStrike(target, damage)
	SendChatMessage(L.HatefulStrike:format(target, damage), "RAID")
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		self.vb.bileThreshold = 80
		timerRot:Start(12 - delay)
	end
	enrageTimer:Start(-delay)

end

function mod:SPELL_DAMAGE(_, _, _, _, destName, _, spellId, _, _, amount)
	if (spellId == 28308 or spellId == 59192) and self.Options.WarningHateful and DBM:GetRaidRank() >= 1 then
		announceStrike(destName, amount or 0)
	end
end

function mod:SPELL_MISSED(_, _, _, _, destName, _, spellId, _, _, missType)
	if (spellId == 28308 or spellId == 59192) and self.Options.WarningHateful and DBM:GetRaidRank() >= 1 then
		announceStrike(destName, getglobal("ACTION_SPELL_MISSED_"..(missType)) or "")
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373318 then
		warnRot:Show()
		timerPlague:Start()
	elseif args.spellId == 373319 then
		warnPlague:Show()
		timerRot:Start()
	elseif args.spellId == 373322 then
		warnBile:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ConstructQuarter/Grobbulus.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Grobbulus", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15931)
mod:SetUsedIcons(1, 2, 3, 4)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 28169 373326 373323 373324",
	"SPELL_AURA_REMOVED 28169 373326 373324",
	"SPELL_CAST_SUCCESS 28240 28157 54364"
)

local warnInjection			= mod:NewTargetNoFilterAnnounce(28169, 2)
local warnCloud				= mod:NewSpellAnnounce(28240, 2)
local warnSlimeSprayNow		= mod:NewSpellAnnounce(54364, 2)
local warnSlimeSpraySoon	= mod:NewSoonAnnounce(54364, 1)

local specWarnInjection		= mod:NewSpecialWarningYou(28169, nil, nil, nil, 1, 2)
local yellInjection			= mod:NewYellMe(28169, nil, false)

local timerInjection		= mod:NewTargetTimer(10, 28169, nil, nil, nil, 3)
local timerCloud			= mod:NewNextTimer(15, 28240, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerSlimeSpray		= mod:NewNextTimer(32, 54364, nil, nil, nil, 2)
local enrageTimer			= mod:NewBerserkTimer(720)

mod:AddSetIconOption("SetIconOnInjectionTarget", 28169, false, false, {1, 2, 3, 4})

mod.vb.slimeSprays = 1
local mutateIcons = {}

local warnSlime = mod:NewTargetAnnounce(373324, 3)
local timerSlime = mod:NewTargetTimer(5, 373324)
local timerPlague = mod:NewCDTimer(15, 373323)

local function addIcon(self)
	for i,j in ipairs(mutateIcons) do
		local icon = 0 + i
		self:SetIcon(j, icon)
	end
end

local function removeIcon(self, target)
	for i,j in ipairs(mutateIcons) do
		if j == target then
			table.remove(mutateIcons, i)
			self:SetIcon(target, 0)
		end
	end
	addIcon(self)
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerPlague:Start(15 - delay)
	end
	self.vb.slimeSprays = 1
	table.wipe(mutateIcons)
	enrageTimer:Start(-delay)
	timerCloud:Start(15)
	warnSlimeSpraySoon:Schedule(27)
	timerSlimeSpray:Start()
end

function mod:OnCombatEnd()
	for _, j in ipairs(mutateIcons) do
		self:SetIcon(j, 0)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373323 and self:AntiSpam(2, "plague") then
		timerPlague:Start()
	elseif args.spellId == 373324 then
		warnSlime:CombinedShow(0.3, args.destName)
		timerSlime:Start(args.destName)
	end
	if args:IsSpellID(28169, 373326) then
		warnInjection:Show(args.destName)
		timerInjection:Start(args.destName)
		if args:IsPlayer() then
			specWarnInjection:Show()
			specWarnInjection:Play("runout")
			yellInjection:Yell()
		end
		if self.Options.SetIconOnInjectionTarget then
			table.insert(mutateIcons, args.destName)
			addIcon(self)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 373324 then
		timerSlime:Stop(args.destName)
	end
	if args:IsSpellID(28169, 373326) then
		timerInjection:Cancel(args.destName)
		if self.Options.SetIconOnInjectionTarget then
			removeIcon(self, args.destName)
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 28240 then
		warnCloud:Show()
		timerCloud:Start()
	elseif args:IsSpellID(28157, 54364) then
		warnSlimeSprayNow:Show()
		self.vb.slimeSprays = self.vb.slimeSprays + 1
		if self.vb.slimeSprays % 2 == 0 then
			warnSlimeSpraySoon:Schedule(26)
			timerSlimeSpray:Start(31)
		else
			warnSlimeSpraySoon:Schedule(54)
			timerSlimeSpray:Start(59)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ConstructQuarter/Gluth.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Gluth", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15932)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED_DOSE 373412",
	"SPELL_CAST_START 373417 373411",
	"SPELL_CAST_SUCCESS 29685 28374 54426",
	"SPELL_AURA_APPLIED 28371 373412",
	"SPELL_AURA_REMOVED 28371",
	"SPELL_DAMAGE 28375 54426"
)

local warnEnrage		= mod:NewTargetNoFilterAnnounce(19451, 3, nil , "Healer|Tank|RemoveEnrage", 2)
local warnRoar			= mod:NewSpellAnnounce(29685, 2)
local warnDecimateSoon	= mod:NewSoonAnnounce(28374, 2)
local warnDecimateNow	= mod:NewSpellAnnounce(28374, 3)

local specWarnEnrage	= mod:NewSpecialWarningDispel(19451, "RemoveEnrage", nil, nil, 1, 6)

local timerEnrage		= mod:NewBuffActiveTimer(8, 19451, nil, nil, nil, 5, nil, DBM_COMMON_L.ENRAGE_ICON)
local timerRoarCD		= mod:NewCDTimer(19.4, 29685, nil, nil, nil, 2)
local timerDecimate		= mod:NewCDTimer(104, 28374, nil, nil, nil, 2)
local enrageTimer		= mod:NewBerserkTimer(480)

local timerHorror = mod:NewCDTimer(8, 373417)
local timerWave = mod:NewCDTimer(20, 373411)
local specWarnHorror = mod:NewSpecialWarningInterrupt(373417, "HasInterrupt", nil, nil, 1, 2)
local specWarnPlague = mod:NewSpecialWarningStack(373412, nil, 4, nil, nil, 1, 2)
local warnWave = mod:NewSpellAnnounce(373411, 3)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerHorror:Start(8 - delay)
		timerWave:Start(20 - delay)
	end
	timerRoarCD:Start(19.4 - delay)
	enrageTimer:Start()
	local opening = self:IsHeroic() and 115 or 104
	timerDecimate:Start(opening - delay)
	warnDecimateSoon:Schedule(opening - delay - 4)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(28374, 54426) then self:Decimate() end
	if args.spellId == 29685 then
		warnRoar:Show()
		timerRoarCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373412 and args:IsPlayer() and (args.amount or 0) >= 4 then
		specWarnPlague:Show(args.amount)
	end
	if args.spellId == 28371 then
		if self.Options.SpecWarn19451dispel then
			specWarnEnrage:Show(args.destName)
			specWarnEnrage:Play("enrage")
		else
			warnEnrage:Show(args.destName)
		end
		timerEnrage:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 28371 then
		timerEnrage:Stop()
	end
end

function mod:SPELL_DAMAGE(_, _, _, _, _, _, spellId)
	if spellId == 28375 or spellId == 54426 then self:Decimate() end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373417 then
		timerHorror:Start()
		specWarnHorror:Show(args.sourceName)
		specWarnHorror:Play("kickcast")
	elseif args.spellId == 373411 then
		timerWave:Start()
		warnWave:Show()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:Decimate()
	if self:AntiSpam(20, "decimate") then
		if self:IsHeroic() then
			timerWave:Start()
			timerHorror:Start()
		end
		warnDecimateNow:Show()
		local interval = self:IsHeroic() and 90 or 104
		timerDecimate:Start(interval)
		warnDecimateSoon:Schedule(interval - 8)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ConstructQuarter/Thaddius.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Thaddius", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15928)

mod:RegisterCombat("combat_yell", L.Yell)

mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 28089 373419 373424",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_AURA player"
)

local warnShiftSoon			= mod:NewPreWarnAnnounce(28089, 5, 3)
local warnShiftCasting		= mod:NewCastAnnounce(28089, 4)
local warnChargeChanged		= mod:NewSpecialWarning("WarningChargeChanged", nil, nil, nil, 3, 2, nil, nil, 28089)
local warnChargeNotChanged	= mod:NewSpecialWarning("WarningChargeNotChanged", false, nil, nil, 1, 12, nil, nil, 28089)

local warnThrowSoon			= mod:NewSoonAnnounce(28338, 1)

local enrageTimer			= mod:NewBerserkTimer(365)
local timerNextShift		= mod:NewNextTimer(30, 28089, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON)
local timerShiftCast		= mod:NewCastTimer(3, 28089, nil, nil, nil, 2)
local timerThrow			= mod:NewNextTimer(20.6, 28338, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

if not DBM.Options.GroupOptionsBySpell then
	mod:AddMiscLine(DBM_CORE_L.OPTION_CATEGORY_DROPDOWNS)
end
mod:AddDropdownOption("ArrowsEnabled", {"Never", "TwoCamp", "ArrowsRightLeft", "ArrowsInverse"}, "Never", "misc", nil, 28089)

mod:SetBossHealthInfo(
	15930, L.Boss1,
	15929, L.Boss2
)

local currentCharge
local down = 0

local timerPulse = mod:NewCastTimer(15, 373419)
local timerPulseCD = mod:NewCDTimer(78, 373419)
local timerRecoil = mod:NewCDTimer(17, 373424)
local warnPulse = mod:NewSpellAnnounce(373419, 3)
local warnRecoil = mod:NewSpellAnnounce(373424, 2)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self:IsHeroic() and self.vb.phase == 1 and (msg == L.Active1 or msg == L.Active2 or msg == L.Active3) then
		self:SetStage(2)
		timerPulseCD:Start(62)
		timerRecoil:Start()
	end
end

local function TankThrow(self)
	if not self:IsInCombat() or self.vb.phase == 2 then
		DBM.BossHealth:Hide()
		return
	end
	timerThrow:Start()
	warnThrowSoon:Schedule(17.6)
	self:Schedule(20.6, TankThrow, self)
end

function mod:OnCombatStart(delay)
	self:SetStage(1)
	currentCharge = nil
	down = 0
	self:Schedule(20.6 - delay, TankThrow, self)
	timerThrow:Start(-delay)
	warnThrowSoon:Schedule(17.6 - delay)
end

do
	local lastShift = 0
	function mod:SPELL_CAST_START(args)
		if args.spellId == 373419 then
			warnPulse:Show()
			timerPulse:Start()
			timerPulseCD:Start()
			timerRecoil:Start(34)
			return
		elseif args.spellId == 373424 then
			warnRecoil:Show()
			timerRecoil:Start()
			return
		end
		if args.spellId == 28089 then
			if self.vb.phase ~= 2 then self:SetStage(2) end
			timerNextShift:Start()
			timerShiftCast:Start()
			warnShiftCasting:Show()
			warnShiftSoon:Schedule(25)
			lastShift = GetTime()
		end
	end

	function mod:UNIT_AURA()
		if self.vb.phase ~= 2 or (GetTime() - lastShift) > 5 or (GetTime() - lastShift) < 3 then return end
		local charge
		local i = 1
		while DBM:UnitDebuff("player", i) do
			local _, _, icon, count = DBM:UnitDebuff("player", i)
			if icon == "Interface\\Icons\\Spell_ChargeNegative" then
				if count > 1 then return end
				charge = L.Charge1
			elseif icon == "Interface\\Icons\\Spell_ChargePositive" then
				if count > 1 then return end
				charge = L.Charge2
			end
			i = i + 1
		end
		if charge then
			lastShift = 0
			if charge == currentCharge then
				warnChargeNotChanged:Show()
				warnChargeNotChanged:Play("dontmove")
				if self.Options.ArrowsEnabled == "ArrowsInverse" then
					self:ShowLeftArrow()
				elseif self.Options.ArrowsEnabled == "ArrowsRightLeft" then
					self:ShowRightArrow()
				end
			else
				warnChargeChanged:Show(charge)
				warnChargeChanged:Play("stilldanger")
				if self.Options.ArrowsEnabled == "ArrowsInverse" then
					self:ShowRightArrow()
				elseif self.Options.ArrowsEnabled == "ArrowsRightLeft" then
					self:ShowLeftArrow()
				elseif self.Options.ArrowsEnabled == "TwoCamp" then
					self:ShowUpArrow()
				end
			end
			currentCharge = charge
		end
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:match(L.Emote) or msg:match(L.Emote2) or msg:find(L.Emote) or msg:find(L.Emote2) or msg == L.Emote or msg == L.Emote2 then
		down = down + 1
		if down == 2 then
			self:Unschedule(TankThrow)
			timerThrow:Cancel()
			warnThrowSoon:Cancel()
			DBM.BossHealth:Hide()
			enrageTimer:Start()
		end
	end
end

local function arrowOnUpdate(self, elapsed)
	self.elapsed = (self.elapsed or 0) + elapsed
	if self.elapsed >= 3.5 and self.elapsed < 4.5 then
		self:SetAlpha(4.5 - self.elapsed)
	elseif self.elapsed >= 4.5 then
		self:Hide()
	end
end

local function arrowOnShow(self)
	self.elapsed = 0
	self:SetAlpha(1)
end

local arrowLeft = CreateFrame("Frame", nil, UIParent)
arrowLeft:Hide()
local arrowLeftTexture = arrowLeft:CreateTexture(nil, "BACKGROUND")
arrowLeftTexture:SetTexture("Interface\\MoneyFrame\\Arrow-Left-Up")
arrowLeftTexture:SetSize(96, 96)
arrowLeftTexture:SetPoint("CENTER", arrowLeft, "CENTER")
arrowLeft:SetHeight(1)
arrowLeft:SetWidth(1)
arrowLeft:SetPoint("CENTER", UIParent, "CENTER", -150, -30)
arrowLeft:SetScript("OnShow", arrowOnShow)
arrowLeft:SetScript("OnUpdate", arrowOnUpdate)

local arrowRight = CreateFrame("Frame", nil, UIParent)
arrowRight:Hide()
local arrowRightTexture = arrowRight:CreateTexture(nil, "BACKGROUND")
arrowRightTexture:SetTexture("Interface\\MoneyFrame\\Arrow-Right-Up")
arrowRightTexture:SetSize(96, 96)
arrowRightTexture:SetPoint("CENTER", arrowRight, "CENTER")
arrowRight:SetHeight(1)
arrowRight:SetWidth(1)
arrowRight:SetPoint("CENTER", UIParent, "CENTER", 150, -30)
arrowRight:SetScript("OnShow", arrowOnShow)
arrowRight:SetScript("OnUpdate", arrowOnUpdate)

local arrowUp = CreateFrame("Frame", nil, UIParent)
arrowUp:Hide()
local arrowUpTexture = arrowUp:CreateTexture(nil, "BACKGROUND")
arrowUpTexture:SetTexture("Interface\\Buttons\\Arrow-Up-Up")
arrowUpTexture:SetSize(96, 96)
arrowUpTexture:SetPoint("CENTER", arrowUp, "CENTER")
arrowUp:SetHeight(1)
arrowUp:SetWidth(1)
arrowUp:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
arrowUp:SetScript("OnShow", arrowOnShow)
arrowUp:SetScript("OnUpdate", arrowOnUpdate)

function mod:ShowRightArrow()
	arrowRight:Show()
end

function mod:ShowLeftArrow()
	arrowLeft:Show()
end

function mod:ShowUpArrow()
	arrowUp:Show()
end
end
loadModule(pack.modId, pack.private)
end

-- PlagueQuarter/Noth.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Noth", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15954)

mod:RegisterCombat("combat_yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 372059 372060 372061 373607",
	"SPELL_CAST_SUCCESS 29213 54835 29212 29208",
	"SPELL_AURA_APPLIED 29208 29209 29210 29211 372059 372060 372061 373607 372056 300623",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_SPELLCAST_SUCCEEDED boss1"
)

local warnTeleportNow	= mod:NewAnnounce("WarningTeleportNow", 3, 46573)
local warnTeleportSoon	= mod:NewAnnounce("WarningTeleportSoon", 1, 46573)
local warnCurse			= mod:NewSpellAnnounce(29213, 2)
local warnBlinkSoon		= mod:NewSoonAnnounce(29208, 1)
local warnBlink			= mod:NewSpellAnnounce(29208, 3)

local specWarnAdds		= mod:NewSpecialWarningAdds(29212, "-Healer", nil, nil, 1, 2)

local timerTeleport		= mod:NewTimer(90, "TimerTeleport", 46573, nil, nil, 6)
local timerTeleportBack	= mod:NewTimer(70, "TimerTeleportBack", 46573, nil, nil, 6)
local timerCurseCD		= mod:NewCDTimer(53.3, 29213, nil, nil, nil, 5, nil, DBM_COMMON_L.CURSE_ICON)
local timerAddsCD		= mod:NewAddsTimer(30, 29212, nil, "-Healer")
local timerBlink		= mod:NewNextTimer(25, 29208)

mod.vb.teleCount = 0
mod.vb.addsCount = 0
mod.vb.curseCount = 0

local timerImpale = mod:NewCDTimer(14, 372059)
local warnImpale = mod:NewTargetAnnounce(372059, 3)

function mod:Balcony()
	self:SetStage(2)
	if self:IsHeroic() then timerImpale:Start(4) end
	self.vb.teleCount = self.vb.teleCount + 1
	self.vb.addsCount = 0
	timerCurseCD:Stop()
	timerAddsCD:Stop()
	timerBlink:Stop()
	local timer
	if self.vb.teleCount == 1 then
		timer = 70
		timerAddsCD:Start(5)
	elseif self.vb.teleCount == 2 then
		timer = 97
		timerAddsCD:Start(5)
	elseif self.vb.teleCount == 3 then
		timer = 126
		timerAddsCD:Start(5)
	else
		timer = 55
	end
	timerTeleportBack:Start(timer)
	warnTeleportSoon:Schedule(timer - 20)
	warnTeleportNow:Schedule(timer)

end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerImpale:Start(16 - delay)
	end
	self:SetStage(1)
	self.vb.teleCount = 0
	self.vb.addsCount = 0
	self.vb.curseCount = 0
	timerAddsCD:Start(7-delay)
	timerCurseCD:Start((self:IsHeroic() and 22 or 9.5) - delay)
	timerTeleport:Start(90.8-delay)
	warnTeleportSoon:Schedule(70.8-delay)
	self:ScheduleMethod(90.8-delay, "Balcony")
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(29213, 54835) then
		self.vb.curseCount = self.vb.curseCount + 1
		warnCurse:Show()
		if self.vb.teleCount == 2 and self.vb.curseCount == 2 or self.vb.teleCount == 3 and self.vb.curseCount == 1 then
			timerCurseCD:Start(67)
		elseif self.vb.curseCount < 2 then
			timerCurseCD:Start()
		end

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(372059, 372060, 372061, 373607) then
		warnImpale:CombinedShow(0.4, args.destName)
	elseif args:IsSpellID(372056, 300623) and self:AntiSpam(2, "curse") then
		warnCurse:Show()
		timerCurseCD:Start(30)
	end
	if args:IsSpellID(29208, 29209, 29210, 29211) then
		warnBlink:Show()
		timerBlink:Start()
		warnBlinkSoon:Schedule(26)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.Adds or msg:find(L.Adds) then
		self:SendSync("Adds")
	elseif msg == L.AddsTwo or msg:find(L.AddsTwo) then
		self:SendSync("AddsTwo")
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(_, spellName)
	if spellName == GetSpellInfo(29231) then
		self:SetStage(1)
		if self:IsHeroic() then timerImpale:Start(15) end
		self.vb.addsCount = 0
		self.vb.curseCount = 0
		timerAddsCD:Stop()
		local timer
		if self.vb.teleCount == 1 then
			timer = 109
			timerAddsCD:Start(10)
		elseif self.vb.teleCount == 2 then
			timer = 173
			timerAddsCD:Start(17)
		elseif self.vb.teleCount == 3 then
			timer = 93
		else
			timer = 35
		end
		timerTeleport:Start(timer)
		warnTeleportSoon:Schedule(timer - 20)
		warnTeleportNow:Show()
		if self:IsHeroic() then
			timerCurseCD:Start(24)
		elseif self.vb.teleCount == 4 then
			timerCurseCD:Start(17)
		else
			timerCurseCD:Start(11)
		end
		self:ScheduleMethod(timer, "Balcony")
	end
end

function mod:OnSync(msg)
	if not self:IsInCombat() then return end
	if msg == "Adds" then
		self.vb.addsCount = self.vb.addsCount + 1
		specWarnAdds:Show()
		specWarnAdds:Play("killmob")
		if self.vb.teleCount < 4 then
			if self.vb.teleCount == 0 and self.vb.addsCount < 3 then
				timerAddsCD:Start(30)
			elseif self.vb.teleCount == 1 then
				if self.vb.addsCount == 1 then
					timerAddsCD:Start(33.9)
				elseif self.vb.addsCount == 1 then
					timerAddsCD:Start(47.3)
				end
			elseif self.vb.teleCount == 2 then
				if self.vb.addsCount == 1 or self.vb.addsCount == 4 then
					timerAddsCD:Start(30)
				elseif self.vb.addsCount == 2 or self.vb.addsCount == 3 then
					timerAddsCD:Start(32)
				end
			end
		end
	elseif msg == "AddsTwo" then
		self.vb.addsCount = self.vb.addsCount + 1
		specWarnAdds:Show()
		specWarnAdds:Play("killmob")

		if self.vb.teleCount < 4 and self.vb.addsCount == 1 then
			if self.vb.teleCount == 3 then
				timerAddsCD:Start(60)
			elseif self.vb.teleCount == 2 then
				timerAddsCD:Start(46)
			else
				timerAddsCD:Start(30)
			end
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(372059, 372060, 372061, 373607) and self:AntiSpam(2, "impale") then
		timerImpale:Start(self.vb.phase == 2 and 9 or 14)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- PlagueQuarter/Heigan.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Heigan", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15936)

mod:RegisterCombat("combat_yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 373551",
	"SPELL_AURA_APPLIED 373551",
	"SPELL_CAST_START 373551 373558"
)

local warnTeleportSoon			= mod:NewAnnounce("WarningTeleportSoon", 2, 46573)
local warnTeleportNow			= mod:NewAnnounce("WarningTeleportNow", 3, 46573)
local warnPlagueCloudEnd		= mod:NewEndAnnounce(30122, 1)

local timerTeleport				= mod:NewTimer(90, "TimerTeleport", 46573, nil, nil, 6)
local timerPlagueCloud			= mod:NewBuffActiveTimer(45, 30122, nil, nil, nil, 6)

local timerMark = mod:NewCDTimer(30, 373551)
local timerExplosion = mod:NewTargetTimer(10, 373552)
local timerFlash = mod:NewCDTimer(17, 373558)
local warnMark = mod:NewTargetAnnounce(373551, 3)
local specWarnMark = mod:NewSpecialWarningMoveAway(373551, nil, nil, nil, 1, 2)
local specWarnFlash = mod:NewSpecialWarningInterrupt(373558, "HasInterrupt", nil, nil, 1, 2)
local yellMark = mod:NewYell(373551)

function mod:DancePhase()
	timerMark:Stop()
	timerFlash:Stop()
	timerPlagueCloud:Start()
	warnTeleportSoon:Schedule(35, 10)
	warnPlagueCloudEnd:Schedule(45)
	self:ScheduleMethod(45, "BackInRoom", 88)
	self:SetStage(2)
end

function mod:BackInRoom(time, delay)
	if self:IsHeroic() then
		timerMark:Start(30 - (delay or 0))
		timerFlash:Start(17 - (delay or 0))
	end
	timerTeleport:Show(time)
	warnTeleportSoon:Schedule(time - 15, 15)
	warnTeleportNow:Schedule(time)
	self:ScheduleMethod(time, "DancePhase")
	self:SetStage(1)
end

function mod:OnCombatStart(delay)
	self:SetStage(1)
	self:BackInRoom(90 - delay, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373551 then
		timerMark:Start()
	elseif args.spellId == 373558 then
		timerFlash:Start()
		specWarnFlash:Show(args.sourceName)
		specWarnFlash:Play("kickcast")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373551 then
		warnMark:CombinedShow(0.3, args.destName)
		timerExplosion:Start(args.destName)
		if args:IsPlayer() then
			specWarnMark:Show()
			specWarnMark:Play("runout")
			yellMark:Yell()
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 373551 then timerExplosion:Stop(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- PlagueQuarter/Loatheb.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Loatheb", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16011)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 373490",
	"SPELL_CAST_SUCCESS 29234 29204 55052 30281 55593 373497",
	"SPELL_AURA_APPLIED 29185 29194 29196 29198 373486 373593",
	"SPELL_AURA_REMOVED 29185 29194 29196 29198 373486 373593",
	"SPELL_DAMAGE",
	"SWING_DAMAGE",
	"UNIT_DIED"
)

local warnSporeNow	= mod:NewSpellAnnounce(32329, 2)
local warnSporeSoon	= mod:NewSoonAnnounce(32329, 1)
local warnDoomNow	= mod:NewSpellAnnounce(29204, 3)
local warnRemoveCurse		= mod:NewSpellAnnounce(30281, 3)
local warnHealSoon	= mod:NewAnnounce("WarningHealSoon", 4, 48071, nil, nil, nil, 55593)
local warnHealNow	= mod:NewAnnounce("WarningHealNow", 1, 48071, false, nil, nil, 55593)

local timerSpore	= mod:NewNextTimer(36, 32329, nil, nil, nil, 5, 42524, DBM_COMMON_L.DAMAGE_ICON)
local timerDoom		= mod:NewNextTimer(180, 29204, nil, nil, nil, 2)

local timerAura		= mod:NewBuffActiveTimer(17, 55593, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)

mod:AddInfoFrameOption(55593, "Tank|Healer")
mod:AddBoolOption("SporeDamageAlert", false)
if not DBM.Options.GroupOptionsBySpell then
	mod:AddMiscLine(DBM_CORE_L.OPTION_CATEGORY_DROPDOWNS)
end
mod:AddDropdownOption("CorruptedSorting", {"Alphabetical", "Duration"}, "Alphabetical", "misc", nil, 55593)

mod.vb.doomCounter	= 0
mod.vb.sporeTimer	= 36
mod.vb.sporeCounter = 0
local hadCorrupted	= {}

local updateInfoFrame
local timerWhip = mod:NewCDTimer(18, 373497)
local timerWrath = mod:NewCDTimer(17, 373490)
local timerShield = mod:NewCDTimer(30, 373486)
local warnWhip = mod:NewSpellAnnounce(373497, 2)
local warnWrath = mod:NewSpellAnnounce(373490, 3)
local warnShield = mod:NewSpellAnnounce(373486, 2)
local specWarnGrowth = mod:NewSpecialWarningInterrupt(373487, "HasInterrupt", nil, nil, 1, 2)

do
	local ipairs, pairs, tostring = ipairs, pairs, tostring
	local mfloor, mmax, tinsert, tsort, twipe = math.floor, math.max, table.insert, table.sort, table.wipe
	local lines, sortedLines, corruptKeys = {}, {}, {}
	local function addLine(key, value)

		lines[key] = value
		sortedLines[#sortedLines + 1] = key
	end
	updateInfoFrame = function()
		twipe(lines)
		twipe(sortedLines)
		twipe(corruptKeys)

		local refreshTime = GetTime()

		for name, _ in pairs(hadCorrupted) do
			tinsert(corruptKeys, name)
		end
		if mod.Options.CorruptedSorting == "Duration" then
			tsort(corruptKeys, function (a, b) return (hadCorrupted[a] or refreshTime) > (hadCorrupted[b] or refreshTime) end)
		else
			tsort(corruptKeys)
		end

		for _, name in ipairs(corruptKeys) do
			addLine(name, tostring(mfloor(mmax(hadCorrupted[name] - refreshTime, 0))))
		end

		return lines, sortedLines
	end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerWhip:Start(18 - delay)
		timerWrath:Start(22 - delay)
		timerShield:Start(30 - delay)
	end
	self.vb.doomCounter = 0
	self.vb.sporeCounter = 0

	if self:IsDifficulty("heroic25") then
		self.vb.sporeTimer = 18
	elseif self:IsDifficulty("normal25") then
		self.vb.sporeTimer = 15
	else
		self.vb.sporeTimer = 36
	end
	timerSpore:Start(self.vb.sporeTimer - delay, 1)
	warnSporeSoon:Schedule(self.vb.sporeTimer - 5 - delay)
	timerDoom:Start((self:IsHeroic() and 120 or 90) - delay, self.vb.doomCounter + 1)

	local startTime = GetTime()
	table.wipe(hadCorrupted)
	for unit in DBM:GetGroupMembers() do
		local _, cls = UnitClass(unit)
		if not UnitIsDeadOrGhost(unit) and (cls == "DRUID" or cls == "PALADIN" or cls == "PRIEST" or cls == "SHAMAN") then
			hadCorrupted[UnitName(unit)] = startTime
		end
	end
	if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
		DBM.InfoFrame:SetHeader(DBM:GetSpellInfo(55593))
		DBM.InfoFrame:Show(25, "function", updateInfoFrame, false, false)
		DBM.InfoFrame:SetColumns(2)
	end
end

function mod:OnCombatEnd()
	if DBM.InfoFrame:IsShown() then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 373497 then
		timerWhip:Start()
		warnWhip:Show()
	end
	local spellId = args.spellId
	if spellId == 29234 then
		self.vb.sporeCounter = self.vb.sporeCounter + 1
		timerSpore:Start(self.vb.sporeTimer, self.vb.sporeCounter + 1)
		warnSporeNow:Show()
		warnSporeSoon:Schedule(self.vb.sporeTimer - 5)
	elseif args:IsSpellID(29204, 55052) then
		self.vb.doomCounter = self.vb.doomCounter + 1
		local timer = 30
		if self.vb.doomCounter >= 7 then
			if self.vb.doomCounter % 2 == 0 then timer = 17
			else timer = 12 end
		end
		warnDoomNow:Show(self.vb.doomCounter)
		timerDoom:Start(timer, self.vb.doomCounter + 1)
	elseif spellId == 30281 then
		warnRemoveCurse:Show()

	elseif spellId == 55593 then
		timerAura:Start()
		warnHealSoon:Schedule(14)
		warnHealNow:Schedule(17)
	end
end

function mod:SPELL_DAMAGE(_, sourceName, _, destGUID, destName, _, spellId, _, _, amount)
	if self.Options.SporeDamageAlert and spellId ~= 62124 and self:GetCIDFromGUID(destGUID) == 16286 and sourceName and amount and DBM:GetRaidRank() >= 1 and self:AntiSpam(3, sourceName) then
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "RAID_WARNING")
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "WHISPER", nil, sourceName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(373486, 373593) and self:AntiSpam(2, "shield") then
		warnShield:Show()
		timerShield:Start()
	end
	if args:IsSpellID(29194, 29196, 29185, 29198) and DBM:UnitDebuff(args.destName, 29184, 29195, 29197, 29199) then
		hadCorrupted[args.destName] = GetTime() + 60
		if args:IsPlayer() then
			warnHealSoon:Schedule(55)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(373486, 373593) and self:AntiSpam(2, "growth") then
		specWarnGrowth:Show(args.destName)
		specWarnGrowth:Play("kickcast")
	end
	if args:IsSpellID(29194, 29196, 29185, 29198) and not DBM:UnitDebuff(args.destName, 29184, 29195, 29197, 29199) then
		if args:IsPlayer() then
			warnHealNow:Show()
		end
	end
end

function mod:SWING_DAMAGE(_, sourceName, _, destGUID, destName, _, amount)
	if self.Options.SporeDamageAlert and self:GetCIDFromGUID(destGUID) == 16286 and sourceName and amount and DBM:GetRaidRank() >= 1 and self:AntiSpam(3, sourceName) then
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "RAID_WARNING")
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "WHISPER", nil, sourceName)
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 16011 then
		warnSporeSoon:Cancel()
		warnHealSoon:Cancel()
		warnHealNow:Cancel()
	elseif hadCorrupted[args.destName] then
		hadCorrupted[args.destName] = nil
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373490 then
		warnWrath:Show()
		timerWrath:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MilitaryQuarter/Razuvious.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Razuvious", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16061)

mod:RegisterCombat("combat_yell", L.Yell1, L.Yell2, L.Yell3, L.Yell4)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 372066",
	"SPELL_CAST_SUCCESS 55543 29107 29060 29061 373475 26613",
	"SPELL_AURA_APPLIED 605 372081 373480 373476 372069 372070 372071 372072",
	"UNIT_DIED"
)

local warnShoutNow		= mod:NewSpellAnnounce(29107, 1)
local warnShoutSoon		= mod:NewSoonAnnounce(29107, 3)
local warnShieldWall	= mod:NewAnnounce("WarningShieldWallSoon", 3, 29061, nil, nil, nil, 29061)

local timerShout		= mod:NewNextTimer(16, 29107, nil, nil, nil, 2)
local timerTaunt		= mod:NewCDTimer(20, 29060, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerShieldWall	= mod:NewCDTimer(20, 29061, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerMindControl	= mod:NewBuffActiveTimer(60, 605, nil, nil, nil, 6)

local timerTraining = mod:NewBuffActiveTimer(25, 372066)
local timerTrainingCD = mod:NewCDTimer(50, 372066)
local timerArmy = mod:NewCDTimer(11, 372081)
local timerChains = mod:NewCDTimer(20, 373475)
local warnTraining = mod:NewSpellAnnounce(372066, 3)
local warnChains = mod:NewTargetAnnounce(373476, 2)
local warnPact = mod:NewTargetAnnounce(373480, 2)
local warnStrike = mod:NewTargetAnnounce(26613, 2, nil, "Tank")
local warnWeapon = {
	[372069] = mod:NewSpellAnnounce(372069, 3),
	[372070] = mod:NewSpellAnnounce(372070, 3),
	[372071] = mod:NewSpellAnnounce(372071, 3),
	[372072] = mod:NewSpellAnnounce(372072, 3)
}

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerTrainingCD:Start(50 - delay)
		timerArmy:Start(11 - delay)
		timerChains:Start(20 - delay)
	end
	timerShout:Start(16 - delay)
	warnShoutSoon:Schedule(11 - delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 373475 then
		timerChains:Start()
	elseif args.spellId == 26613 and args.destName then
		warnStrike:Show(args.destName)
	end
	local spellId = args.spellId
	if args:IsSpellID(55543, 29107) then
		timerShout:Start()
		warnShoutNow:Show()
		warnShoutSoon:Schedule(11)
	elseif spellId == 29060 then
		timerTaunt:Start(20, args.sourceGUID)
	elseif spellId == 29061 then
		timerShieldWall:Start(20, args.sourceGUID)
		warnShieldWall:Schedule(15)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 372081 then
		if self:AntiSpam(2, "army") then timerArmy:Start() end
	elseif args.spellId == 373480 then
		warnPact:CombinedShow(0.3, args.destName)
	elseif args.spellId == 373476 then
		warnChains:CombinedShow(0.3, args.destName)
	elseif warnWeapon[args.spellId] and args:GetDestCreatureID() == 16061 then
		warnWeapon[args.spellId]:Show()
	end
	if args.spellId == 605 and args:IsSrcTypePlayer() then
		timerMindControl:Start(nil, args.sourceName)
	end
end

function mod:UNIT_DIED(args)
	local guid = args.destGUID
	local cid = self:GetCIDFromGUID(guid)
	if cid == 16803 then
		timerTaunt:Stop(args.destGUID)
		timerShieldWall:Stop(args.destGUID)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 372066 then
		timerTraining:Start()
		timerTrainingCD:Start()
		warnTraining:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MilitaryQuarter/Gothik.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Gothik", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16060)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"SPELL_AURA_APPLIED 372086",
	"SPELL_CAST_START 372084 373299 372088 372089",
	"SPELL_SUMMON 372091",
	"UNIT_DIED"
)

local warnWaveNow		= mod:NewAnnounce("WarningWaveSpawned", 3, nil, false)
local warnWaveSoon		= mod:NewAnnounce("WarningWaveSoon", 2)
local warnRiderDown		= mod:NewAnnounce("WarningRiderDown", 4)
local warnKnightDown	= mod:NewAnnounce("WarningKnightDown", 2)
local warnPhase2		= mod:NewPhaseAnnounce(2, 3)

local timerPhase2		= mod:NewTimer(277, "TimerPhase2", 27082, nil, nil, 6)
local timerWave			= mod:NewTimer(20, "TimerWave", 5502, nil, nil, 1)
local timerGate			= mod:NewTimer(155, "TimerGate", 9484)

mod.vb.wave = 0
local wavesNormal = {
	{2, L.Trainee, timer = 20},
	{2, L.Trainee, timer = 20},
	{2, L.Trainee, timer = 10},
	{1, L.Knight, timer = 10},
	{2, L.Trainee, timer = 15},
	{1, L.Knight, timer = 5},
	{2, L.Trainee, timer = 20},
	{1, L.Knight, 2, L.Trainee, timer = 10},
	{1, L.Rider, timer = 10},
	{2, L.Trainee, timer = 5},
	{1, L.Knight, timer = 15},
	{2, L.Trainee, 1, L.Rider, timer = 10},
	{2, L.Knight, timer = 10},
	{2, L.Trainee, timer = 10},
	{1, L.Rider, timer = 5},
	{1, L.Knight, timer = 5},
	{2, L.Trainee, timer = 20},
	{1, L.Rider, 1, L.Knight, 2, L.Trainee, timer = 15},
	{2, L.Trainee},
}

local wavesHeroic = {
	{3, L.Trainee, timer = 20},
	{3, L.Trainee, timer = 20},
	{3, L.Trainee, timer = 10},
	{2, L.Knight, timer = 10},
	{3, L.Trainee, timer = 15},
	{2, L.Knight, timer = 5},
	{3, L.Trainee, timer = 20},
	{3, L.Trainee, 2, L.Knight, timer = 10},
	{3, L.Trainee, timer = 10},
	{1, L.Rider, timer = 5},
	{3, L.Trainee, timer = 15},
	{1, L.Rider, timer = 10},
	{2, L.Knight, timer = 10},
	{1, L.Rider, timer = 10},
	{1, L.Rider, 3, L.Trainee, timer = 5},
	{1, L.Knight, 3, L.Trainee, timer = 5},
	{1, L.Rider, 3, L.Trainee, timer = 20},
	{1, L.Rider, 2, L.Knight, 3, L.Trainee},
}

local waves = wavesNormal

local timerObelisk = mod:NewCDTimer(25, 372091)
local timerVolley = mod:NewCDTimer(30, 373299)
local timerStorm = mod:NewCDTimer(42, 372084)
local timerShield = mod:NewCDTimer(16, 372088)
local timerSpikes = mod:NewCDTimer(28, 372089)
local warnObelisk = mod:NewSpellAnnounce(372091, 3)
local warnVolley = mod:NewSpellAnnounce(373299, 2)
local warnStorm = mod:NewSpellAnnounce(372084, 2)
local warnShield = mod:NewSpellAnnounce(372088, 2)
local specWarnSpikes = mod:NewSpecialWarningDodge(372089, nil, nil, nil, 1, 2)
local specWarnStorm = mod:NewSpecialWarningMove(372086, nil, nil, nil, 1, 2)

local function getWaveString(wave)
	local waveInfo = waves[wave]
	if #waveInfo == 2 then
		return L.WarningWave1:format(unpack(waveInfo))
	elseif #waveInfo == 4 then
		return L.WarningWave2:format(unpack(waveInfo))
	elseif #waveInfo == 6 then
		return L.WarningWave3:format(unpack(waveInfo))
	end
end

local function NextWave(self)
	self.vb.wave = self.vb.wave + 1
	warnWaveNow:Show(self.vb.wave, getWaveString(self.vb.wave))
	local timer = waves[self.vb.wave].timer
	if timer then
		timerWave:Start(timer, self.vb.wave + 1)
		warnWaveSoon:Schedule(timer - 3, self.vb.wave + 1, getWaveString(self.vb.wave + 1))
		self:Schedule(timer, NextWave, self)
	end
end

local function StartPhase2(self)
	if self.vb.phase ~= 1 then return end
	self:SetStage(2)
	self:Unschedule(NextWave)
	timerPhase2:Stop()
	timerGate:Stop()
	timerWave:Stop()
	warnWaveSoon:Cancel()
	warnPhase2:Show()
	if self:IsHeroic() then
		timerVolley:Start(20)
		timerObelisk:Start(42)
		timerShield:Start(12)
		timerSpikes:Start(17)
		timerStorm:Start(60)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.Ground, 1, true) then StartPhase2(self) end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerStorm:Start(42 - delay)
		timerObelisk:Start(25 - delay)
	end
	self:SetStage(1)
	if self:IsDifficulty("normal25", "heroic25") then
		waves = wavesHeroic
	else
		waves = wavesNormal
	end
	self.vb.wave = 0
	timerGate:Start()
	timerPhase2:Start(277 - delay)
	timerWave:Start(25, self.vb.wave + 1)
	warnWaveSoon:Schedule(22, self.vb.wave + 1, getWaveString(self.vb.wave + 1))
	self:Schedule(25, NextWave, self)
	self:Schedule(277 - delay, StartPhase2, self)
end

function mod:OnTimerRecovery()
	if self:IsDifficulty("normal25", "heroic25") then
		waves = wavesHeroic
	else
		waves = wavesNormal
	end
end

function mod:UNIT_DIED(args)
	if C_GUID.IsCreature(args.destGUID) then
		local cid = self:GetCIDFromGUID(args.destGUID)
		if cid == 16126 then
			warnRiderDown:Show()
		elseif cid == 16125 then
			warnKnightDown:Show()
		end
	end
end

function mod:SPELL_SUMMON(args)
	if args.spellId == 372091 and self:AntiSpam(2, "obelisk") then
		warnObelisk:Show()
		timerObelisk:Start(self.vb.phase == 2 and 42 or 25)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373299 then
		if self.vb.phase == 1 then StartPhase2(self) end
		warnVolley:Show()
		timerVolley:Start()
	elseif args.spellId == 372084 then
		warnStorm:Show()
		timerStorm:Start()
	elseif args.spellId == 372088 then
		warnShield:Show()
		timerShield:Start()
	elseif args.spellId == 372089 then
		timerSpikes:Start()
		specWarnSpikes:Show()
		specWarnSpikes:Play("watchstep")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 372086 and args:IsPlayer() and self:AntiSpam(2, "storm") then
		specWarnStorm:Show()
		specWarnStorm:Play("watchfeet")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MilitaryQuarter/Horsemen.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Horsemen", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16063, 16064, 16065, 30549)

mod:RegisterCombat("combat", 16063, 16064, 16065, 30549)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 28884 57467 373308 373311 373317",
	"SPELL_CAST_SUCCESS 28832 28833 28834 28835 28883 53638 57466 32455 28863",
	"SPELL_AURA_APPLIED 29061 373307",
	"SPELL_AURA_REMOVED 29061",
	"SPELL_AURA_APPLIED_DOSE 28832 28833 28834 28835",
	"UNIT_DIED"
)

local warnMarkSoon				= mod:NewAnnounce("WarningMarkSoon", 1, 28835, false, nil, nil, 28835)
local warnMeteor				= mod:NewSpellAnnounce(57467, 4)
local warnVoidZone				= mod:NewTargetNoFilterAnnounce(28863, 3)
local warnHolyWrath				= mod:NewTargetNoFilterAnnounce(28883, 3, nil, false)
local warnBoneBarrier			= mod:NewTargetNoFilterAnnounce(29061, 2)

local specWarnMarkOnPlayer		= mod:NewSpecialWarning("SpecialWarningMarkOnPlayer", nil, nil, nil, 1, 6, nil, nil, 28835)
local specWarnVoidZone			= mod:NewSpecialWarningYou(28863, nil, nil, nil, 1, 2)
local yellVoidZone				= mod:NewYell(28863)

local timerLadyMark				= mod:NewNextTimer(16, 28833, nil, nil, nil, 3)
local timerZeliekMark			= mod:NewNextTimer(16, 28835, nil, nil, nil, 3)
local timerBaronMark			= mod:NewNextTimer(15, 28834, nil, nil, nil, 3)
local timerThaneMark			= mod:NewNextTimer(15, 28832, nil, nil, nil, 3)
local timerMeteorCD				= mod:NewCDTimer(15, 57467, nil, nil, nil, 3)

local timerHolyWrathCD			= mod:NewCDTimer(13, 28883, nil, nil, nil, 3)
local timerBoneBarrier			= mod:NewTargetTimer(20, 29061, nil, nil, nil, 5)

mod:AddRangeFrameOption("12")

mod:SetBossHealthInfo(
	16064, L.Korthazz,
	30549, L.Rivendare,
	16065, L.Blaumeux,
	16063, L.Zeliek
)

mod.vb.markCount = 0

local warnChains = mod:NewTargetAnnounce(373307, 3)
local timerChains = mod:NewCDTimer(50, 373307)
local timerSkull = mod:NewCastTimer(15, 373308)
local timerFlurry = mod:NewCastTimer(15, 373311)
local timerFlurryCD = mod:NewCDTimer(50, 373311)
local specWarnFlurry = mod:NewSpecialWarningSpell(373311, nil, nil, nil, 2, 2)

local function MeteorCast(self)
	self:Unschedule(MeteorCast)
	timerMeteorCD:Start()
	self:Schedule(15, MeteorCast, self)
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerChains:Start(35 - delay)
		timerFlurryCD:Start(67 - delay)
	end
	self.vb.markCount = 0
	local firstMark = self:IsHeroic() and 33 or 15
	timerLadyMark:Start((self:IsHeroic() and 33 or 16) - delay)
	timerZeliekMark:Start((self:IsHeroic() and 33 or 16) - delay)
	timerBaronMark:Start(firstMark - delay)
	timerThaneMark:Start(firstMark - delay)
	warnMarkSoon:Schedule(firstMark - delay - 3)
	timerMeteorCD:Start((self:IsHeroic() and 20 or 15) - delay)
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
	if args.spellId == 373308 then
		timerSkull:Start()
	elseif args.spellId == 373311 then
		timerFlurry:Start()
		timerFlurryCD:Start()
		specWarnFlurry:Show()
	end
	if args:IsSpellID(28884, 57467, 373317) then
		warnMeteor:Show()
		MeteorCast(self)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if args:IsSpellID(28832, 28833, 28834, 28835) and self:AntiSpam(5, spellId) then
		self.vb.markCount = self.vb.markCount + 1
		if spellId == 28833 then
			timerLadyMark:Start(15)
		elseif spellId == 28835 then
			timerZeliekMark:Start(15)
		elseif spellId == 28834 then
			timerBaronMark:Start()
		elseif spellId == 28832 then
			timerThaneMark:Start()
		end
		warnMarkSoon:Schedule(12)
	elseif args.spellId == 28863 then

		if args:IsPlayer() then
			specWarnVoidZone:Show()
			specWarnVoidZone:Play("targetyou")
			yellVoidZone:Yell()
		elseif self:CheckNearby(12, args.destName) then
			warnVoidZone:Show(args.destName)
		end
	elseif args:IsSpellID(28883, 53638, 57466, 32455) then
		warnHolyWrath:Show(args.destName)
		timerHolyWrathCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373307 then
		warnChains:CombinedShow(0.3, args.destName)
		if self:AntiSpam(3, "chains") then timerChains:Start() end
	end
	if args.spellId == 29061 then
		warnBoneBarrier:Show(args.destName)
		timerBoneBarrier:Start(20, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 29061 then
		timerBoneBarrier:Stop(args.destName)
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(28832, 28833, 28834, 28835) and args:IsPlayer() then
		local amount = args.amount or 1
		if amount >= 4 then
			specWarnMarkOnPlayer:Show(args.spellName, amount)
			specWarnMarkOnPlayer:Play("stackhigh")
		end
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 16064 then
		timerThaneMark:Cancel()
		timerMeteorCD:Cancel()
		self:Unschedule(MeteorCast)
	elseif cid == 30549 then
		timerBaronMark:Cancel()
	elseif cid == 16065 then
		timerLadyMark:Cancel()
	elseif cid == 16063 then
		timerZeliekMark:Cancel()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- FrostwyrmLair/Sapphiron.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Sapphiron", addon, 5)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15989)

mod:RegisterCombat("combat")
mod:SetModelScale(0.1)

mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 373512",
	"SPELL_CAST_START 373510",

	"SPELL_CAST_SUCCESS 28542 55665 373515",
	"SPELL_AURA_APPLIED 28522 55699 28547 373498 373512",
	"CHAT_MSG_MONSTER_EMOTE",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_HEALTH boss1"
)

local warnDrainLifeNow	= mod:NewSpellAnnounce(28542, 2)
local warnDrainLifeSoon	= mod:NewSoonAnnounce(28542, 1)
local warnIceBlock		= mod:NewTargetAnnounce(28522, 2)
local warnAirPhaseSoon	= mod:NewAnnounce("WarningAirPhaseSoon", 3, "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp")
local warnAirPhaseNow	= mod:NewAnnounce("WarningAirPhaseNow", 4, "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp")
local warnLanded		= mod:NewAnnounce("WarningLanded", 4, "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp")

local specWarnLowHP		= mod:NewSpecialWarning("SpecWarnSapphLow")
local specWarnBlizzard	= mod:NewSpecialWarningGTFO(28547, nil, nil, nil, 1, 8)
local specWarnDeepBreath= mod:NewSpecialWarningSpell(28524, nil, nil, nil, 1, 2)
local yellIceBlock		= mod:NewYell(28522)

local timerDrainLife	= mod:NewCDTimer(24, 28542, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
local timerAirPhase		= mod:NewTimer(66, "TimerAir", "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp", nil, nil, 6)
local timerLanding		= mod:NewTimer(28.5, "TimerLanding", "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp", nil, nil, 6)
local timerIceBlast		= mod:NewCastTimer(8, 28524, nil, nil, nil, 2, DBM_COMMON_L.DEADLY_ICON)

local berserkTimer		= mod:NewBerserkTimer(900)

local UnitAffectingCombat = UnitAffectingCombat
local noTargetTime = 0
local warned_lowhp = false
mod.vb.isFlying = false

mod:AddRangeFrameOption("12")

local timerDarkBreath = mod:NewCDTimer(90, 373510)
local timerSphere = mod:NewCDTimer(21, 373515)
local timerWaves = mod:NewCDTimer(12, 373500)
local timerCrush = mod:NewCDTimer(30, 373499)
local timerCloud = mod:NewTargetTimer(20, 373512)
local warnMark = mod:NewTargetAnnounce(373498, 3)
local specWarnMark = mod:NewSpecialWarningYou(373498, nil, nil, nil, 1, 2)
local yellMark = mod:NewYell(373498)
local warnSphere = mod:NewSpellAnnounce(373515, 2)
local warnWaves = mod:NewSpellAnnounce(373500, 3)
local warnBreath = mod:NewSpellAnnounce(373510, 3)

local function resetIsFlying(self)
	self.vb.isFlying = false
end

local function Landing(self)
	if not self:AntiSpam(10, "landing") then return end
	self:Unschedule(Landing)
	timerLanding:Stop()
	if self:IsHeroic() then
		timerCrush:Start()
		timerWaves:Start(34)
		warnWaves:Cancel()
		warnWaves:Schedule(34)
		timerSphere:Start()
	end
	warnLanded:Show()
	warnDrainLifeSoon:Schedule(5)
	timerDrainLife:Start(10.5)
	warnAirPhaseSoon:Schedule(56)
	timerAirPhase:Start()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
		self:Schedule(65, DBM.RangeCheck.Show, DBM.RangeCheck, 12)
	end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerDarkBreath:Start(40 - delay)
		timerSphere:Start(14 - delay)
	end
	noTargetTime = 0
	warned_lowhp = false
	self.vb.isFlying = false
	warnDrainLifeSoon:Schedule(6.5 - delay)
	timerDrainLife:Start(12 - delay)
	warnAirPhaseSoon:Schedule(38.5 - delay)
	timerAirPhase:Start(48.5 - delay)
	berserkTimer:Start(-delay)
	if self.Options.RangeFrame then
		self:Schedule(46 - delay, DBM.RangeCheck.Show, DBM.RangeCheck, 12)
	end
	self:RegisterOnUpdateHandler(function(self, elapsed)
		if not self:IsInCombat() then return end
		local foundBoss, target
		for uId in DBM:GetGroupMembers() do
			local unitID = uId.."target"
			if self:GetUnitCreatureId(unitID) == 15989 and UnitAffectingCombat(unitID) then
				target = DBM:GetUnitFullName(unitID.."target")
				foundBoss = true
				break
			end
		end
		if foundBoss and not target then
			noTargetTime = noTargetTime + elapsed
		elseif foundBoss then
			noTargetTime = 0
		end
		if noTargetTime > 0.5 and not self.vb.isFlying then
			noTargetTime = 0
			self.vb.isFlying = true
			self:Schedule(60, resetIsFlying, self)
			timerSphere:Stop()
			timerCrush:Stop()
			timerWaves:Stop()
			warnWaves:Cancel()
			timerDrainLife:Cancel()
			timerAirPhase:Cancel()
			warnAirPhaseNow:Show()
			timerLanding:Start()
		end
	end, 0.2)
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373498 then
		warnMark:CombinedShow(0.3, args.destName)
		if args:IsPlayer() then
			specWarnMark:Show()
			specWarnMark:Play("targetyou")
			yellMark:Yell()
		end
	elseif args.spellId == 373512 then
		timerCloud:Start(args.destName)
	end
	if args.spellId == 28522 then
		warnIceBlock:CombinedShow(0.5, args.destName)
		if args:IsPlayer() then
			yellIceBlock:Yell()
		end
	elseif args:IsSpellID(55699, 28547) and args:IsPlayer() and self:AntiSpam(1) then
		specWarnBlizzard:Show(args.spellName)
		specWarnBlizzard:Play("watchfeet")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 373515 and self:AntiSpam(2, "sphere") then
		warnSphere:Show()
		timerSphere:Start()
		timerWaves:Start()
		warnWaves:Cancel()
		warnWaves:Schedule(12)
	end
	if args:IsSpellID(28542, 55665) then
		warnDrainLifeNow:Show()
		warnDrainLifeSoon:Schedule(18.5)
		timerDrainLife:Start()
	end
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	if msg:find(L.Ground, 1, true) then
		Landing(self)
	elseif msg == L.EmoteBreath or msg:find(L.EmoteBreath) then
		self:SendSync("DeepBreath")
	end
end
mod.CHAT_MSG_RAID_BOSS_EMOTE = mod.CHAT_MSG_MONSTER_EMOTE

function mod:UNIT_HEALTH(uId)
	if not warned_lowhp and self:GetUnitCreatureId(uId) == 15989 and UnitHealth(uId) / UnitHealthMax(uId) < 0.1 then
		warned_lowhp = true
		specWarnLowHP:Show()
		timerAirPhase:Cancel()
	end
end

function mod:OnSync(event)
	if event == "DeepBreath" and self:AntiSpam(4, "breath") then
		timerIceBlast:Start()
		timerLanding:Update(14)
		self:Schedule(14.5, Landing, self)
		specWarnDeepBreath:Show()
		specWarnDeepBreath:Play("findshelter")
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373510 then
		warnBreath:Show()
		timerDarkBreath:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 373512 then timerCloud:Stop(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- FrostwyrmLair/Kel'Thuzad.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Kel'Thuzad", addon, 5)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15990)
mod:SetMinCombatTime(60)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat_yell", L.Yell)

mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"SPELL_CAST_START 373567 373568 373559 373564 373569 373578 373581",
	"SPELL_AURA_APPLIED_DOSE 373588",
	"SPELL_AURA_APPLIED 27808 27819 28410 373739 373650 373565 373569 373578 373581",
	"SPELL_AURA_REMOVED 28410 373739",
	"SPELL_CAST_SUCCESS 27810 27819 27808 28410",
	"UNIT_HEALTH boss1"
)

local warnAddsSoon			= mod:NewAnnounce("warnAddsSoon", 1, "Interface\\Icons\\INV_Misc_MonsterSpiderCarapace_01")
local warnPhase2			= mod:NewPhaseAnnounce(2, 3)
local warnBlastTargets		= mod:NewTargetAnnounce(27808, 2)
local warnFissure			= mod:NewTargetNoFilterAnnounce(27810, 4)
local warnMana				= mod:NewTargetAnnounce(27819, 2)
local warnChainsTargets		= mod:NewTargetNoFilterAnnounce(28410, 4)
local warnMindControlSoon 	= mod:NewSoonAnnounce(28410, 4)

local specwarnP2Soon		= mod:NewSpecialWarning("specwarnP2Soon")
local specWarnManaBomb		= mod:NewSpecialWarningMoveAway(27819, nil, nil, nil, 1, 2)
local specWarnManaBombNear	= mod:NewSpecialWarningClose(27819, nil, nil, nil, 1, 2)
local yellManaBomb			= mod:NewShortYell(27819)
local specWarnBlast			= mod:NewSpecialWarningTarget(27808, "Healer", nil, nil, 1, 2)
local specWarnFissureYou	= mod:NewSpecialWarningYou(27810, nil, nil, nil, 3, 2)
local specWarnFissureClose	= mod:NewSpecialWarningClose(27810, nil, nil, nil, 2, 2)
local yellFissure			= mod:NewYellMe(27810)

local blastTimer			= mod:NewBuffActiveTimer(4, 27808, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerManaBomb			= mod:NewCDTimer(20, 27819, nil, nil, nil, 3)
local timerFrostBlast		= mod:NewCDTimer(30, 27808, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local timerFissure			= mod:NewTargetTimer(5, 27810, nil, nil, 2, 3)
local timerFissureCD  		= mod:NewCDTimer(14, 27810)
local timerMC				= mod:NewBuffActiveTimer(20, 28410, nil, nil, nil, 3)
local timerMCCD				= mod:NewCDTimer(90, 28410, nil, nil, nil, 3)
local timerPhase2			= mod:NewTimer(227, "TimerPhase2", nil, nil, nil, 6)

DBM.MindControl:Register(mod, 28410)
mod:AddBoolOption("EqUneqTimer", false, nil, nil, nil, nil, 28410)
mod:AddSetIconOption("SetIconOnMC", 28410, true, false, {1, 2, 3})
mod:AddSetIconOption("SetIconOnManaBomb", 27819, false, false, {8})
mod:AddSetIconOption("SetIconOnFrostTomb", 28169, true, false, {1, 2, 3, 4, 5, 6, 7, 8})
mod:AddRangeFrameOption(12, 27819)

mod.vb.warnedAdds = false
mod.vb.MCIcon = 1
local frostBlastTargets = {}
local chainsTargets = {}
local timerTomb = mod:NewTargetTimer(5, 373739)
local timerTombCD = mod:NewCDTimer(35, 373739)
local timerSticky = mod:NewBuffActiveTimer(6, 373588)
local timerBlow = mod:NewCDTimer(20, 373568)
local timerSpirit = mod:NewCDTimer(16, 373559)
local timerHorror = mod:NewCDTimer(50, 373564)
local timerSpecial = mod:NewTimer(50, "TimerSpecial", 373567)
local timerSpores = mod:NewCastTimer(10, 373570)
local timerRecoil = mod:NewCastTimer(5, 373580)
local timerFlurry = mod:NewCastTimer(12, 373585)
local warnSpirits = mod:NewTargetAnnounce(373559, 3)
local warnHorror = mod:NewTargetAnnounce(373564, 3)
local warnSpores = mod:NewTargetAnnounce(373569, 3)
local warnRecoil = mod:NewSpellAnnounce(373578, 2)
local warnFlurry = mod:NewSpellAnnounce(373581, 2)
local specWarnSpirit = mod:NewSpecialWarningYou(373559, nil, nil, nil, 1, 2)
local specWarnSpore = mod:NewSpecialWarningYou(373569, nil, nil, nil, 1, 2)
local specWarnSticky = mod:NewSpecialWarningStack(373588, nil, 12, nil, nil, 1, 2)
local yellSpore = mod:NewYell(373569)
local yellTomb = mod:NewYell(373739)

mod.vb.spiritCount = 0

local function AnnounceChainsTargets(self)
	warnChainsTargets:Show(table.concat(chainsTargets, "< >"))
	table.wipe(chainsTargets)
	self.vb.MCIcon = 1
end

local function AnnounceBlastTargets(self)
	if self.Options.SpecWarn27808target then
		specWarnBlast:Show(table.concat(frostBlastTargets, "< >"))
		specWarnBlast:Play("healall")
	else
		warnBlastTargets:Show(table.concat(frostBlastTargets, "< >"))
	end
	if not self:IsHeroic() then blastTimer:Start(3.5) end
	if self.Options.SetIconOnFrostTomb then
		for i = 1, math.min(8, #frostBlastTargets) do
			self:SetIcon(frostBlastTargets[i], 9 - i, 4.5)
		end
	end
	table.wipe(frostBlastTargets)
end

local function scheduleChains(self, duration, lead)
	timerMCCD:Start(duration)
	warnMindControlSoon:Cancel()
	warnMindControlSoon:Schedule(duration - 5)
	DBM.MindControl:Prepare(self, duration - lead)
end

local function chainsCast(self)
	if self:AntiSpam(2, 28410) then
		timerMC:Start()
		scheduleChains(self, 60, 2)
	end
end

local function StartPhase2(self)
	if self.vb.phase == 1 then
		self:SetStage(2)
		warnPhase2:Show()
		warnPhase2:Play("ptwo")
		timerPhase2:Stop()
		specwarnP2Soon:Cancel()
		if self:IsHeroic() then
			timerFissureCD:Start(10)
			timerTombCD:Start(40)
			timerManaBomb:Start()
			scheduleChains(self, 90, 1)
		elseif self:IsDifficulty("normal25") then
			scheduleChains(self, 61, 1)
		end
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(12)
		end
	end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		self.vb.spiritCount = 0
	end
	self:SetStage(1)
	table.wipe(chainsTargets)
	table.wipe(frostBlastTargets)
	self.vb.warnedAdds = false
	self.vb.MCIcon = 1
	local phaseTime = (self:IsHeroic() and 110 or 227) - delay
	specwarnP2Soon:Schedule(phaseTime - 10)
	timerPhase2:Start(phaseTime)
	self:Schedule(phaseTime, StartPhase2, self)
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 27810 then
		timerFissure:Start(args.destName)
		timerFissureCD:Start()
		if args:IsPlayer() then
			specWarnFissureYou:Show()
			specWarnFissureYou:Play("targetyou")
			yellFissure:Yell()
		elseif self:CheckNearby(8, args.destName) then
			specWarnFissureClose:Show(args.destName)
			specWarnFissureClose:Play("watchfeet")
		else
			warnFissure:Show(args.destName)
		end
	elseif spellId == 28410 then
		chainsCast(self)
	elseif spellId == 27819 then
		timerManaBomb:Start()
	elseif spellId == 27808 then
		timerFrostBlast:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373739 then
		timerTomb:Start(args.destName)
		if self:AntiSpam(3, "tomb") then timerTombCD:Start() end
		if args:IsPlayer() then yellTomb:Yell() end
	elseif args.spellId == 373650 then
		warnSpirits:CombinedShow(0.3, args.destName)
		if args:IsPlayer() then specWarnSpirit:Show() end
	elseif args.spellId == 373565 then
		warnHorror:CombinedShow(0.3, args.destName)
	elseif args.spellId == 373569 then
		warnSpores:CombinedShow(0.3, args.destName)
		if self:AntiSpam(2, "spores") then timerSpores:Start() end
		if args:IsPlayer() then
			specWarnSpore:Show()
			yellSpore:Yell()
		end
	elseif args.spellId == 373578 and self:AntiSpam(2, "recoil") then
		warnRecoil:Show()
		timerRecoil:Start()
	elseif args.spellId == 373581 and self:AntiSpam(2, "flurry") then
		warnFlurry:Show()
		timerFlurry:Start()
	end
	local spellId = args.spellId
	if args:IsSpellID(27808, 373739) then
		table.insert(frostBlastTargets, args.destName)
		self:Unschedule(AnnounceBlastTargets)
		self:Schedule(0.5, AnnounceBlastTargets, self)
	elseif spellId == 27819 then
		if self.Options.SetIconOnManaBomb then
			self:SetIcon(args.destName, 8, 5.5)
		end
		if args:IsPlayer() then
			specWarnManaBomb:Show()
			specWarnManaBomb:Play("bombrun")
			yellManaBomb:Yell()
		elseif self:CheckNearby(12, args.destName) then
			specWarnManaBombNear:Show(args.destName)
			specWarnManaBombNear:Play("scatter")
		else
			warnMana:Show(args.destName)
		end
	elseif spellId == 28410 then
		chainsCast(self)
		if not args.destName or tContains(chainsTargets, args.destName) then return end
		chainsTargets[#chainsTargets + 1] = args.destName
		if self.Options.SetIconOnMC then
			self:SetIcon(args.destName, self.vb.MCIcon)
		end
		self.vb.MCIcon = self.vb.MCIcon + 1
		self:Unschedule(AnnounceChainsTargets)
		if #chainsTargets >= 3 then
			AnnounceChainsTargets(self)
		else
			self:Schedule(1.0, AnnounceChainsTargets, self)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 373739 then timerTomb:Stop(args.destName) end
	if args.spellId == 28410 then
		if self.Options.SetIconOnMC then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warnedAdds and self:GetUnitCreatureId(uId) == 15990 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.48 then
		self.vb.warnedAdds = true
		warnAddsSoon:Show()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373567 then
		timerBlow:Start()
		timerSpirit:Start()
		timerHorror:Start(68)
		timerSpecial:Start(48)
		self.vb.spiritCount = 0
	elseif args.spellId == 373568 then
		timerBlow:Start()
	elseif args.spellId == 373559 then
		self.vb.spiritCount = self.vb.spiritCount + 1
		timerSpirit:Start(self.vb.spiritCount % 2 == 0 and 32 or 16)
	elseif args.spellId == 373564 then
		timerHorror:Start()
	elseif args:IsSpellID(373569, 373578, 373581) then
		timerSpecial:Start()
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args.spellId == 373588 and args:IsPlayer() then
		timerSticky:Start()
		if (args.amount or 0) >= 12 then specWarnSticky:Show(args.amount) end
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.Engage, 1, true) then StartPhase2(self) end
end
end
loadModule(pack.modId, pack.private)
end
