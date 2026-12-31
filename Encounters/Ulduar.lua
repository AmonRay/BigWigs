-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Ulduar", kind = "RAID",
  name = ru and "Ульдуар" or "Ulduar",
  mapId = {530},
  zone = ru and {"Ульдуар"} or {"Ulduar"},
  subTabs = ru and {} or {},
  zonesEN = {"Ulduar"}, zonesRU = {"Ульдуар"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("FlameLeviathan")

L:SetGeneralLocalization({
	name = "Flame Leviathan"
})

L:SetMiscLocalization({
	YellPull	= "Hostile entities detected. Threat assessment protocol active. Primary target engaged. Time minus 30 seconds to re-evaluation.",
	Emote		= "%%s pursues (%S+)%."
})

L:SetWarningLocalization({
	PursueWarn				= "Pursuing >%s<",
	warnNextPursueSoon		= "Target change in 5 seconds",
	SpecialPursueWarnYou	= "You are being pursued - Run away",
	warnWardofLife			= "Ward of Life spawned"
})

L:SetOptionLocalization({
	SpecialPursueWarnYou	= "Show special warning when you are being $spell:62374",
	PursueWarn				= "Announce $spell:62374 targets",
	warnNextPursueSoon		= "Show pre-warning for next $spell:62374",
	warnWardofLife			= "Show special warning for Ward of Life spawn"
})

L = DBM:GetModLocalization("Ignis the Furnace Master")

L:SetGeneralLocalization({
	name = "Ignis the Furnace Master"
})

L = DBM:GetModLocalization("Razorscale")

L:SetGeneralLocalization({
	name = "Razorscale"
})

L:SetWarningLocalization({
	warnTurretsReadySoon		= "Last turret ready in 20 seconds",
	warnTurretsReady			= "Last turret ready"
})

L:SetTimerLocalization({
	timerTurret1	= "Turret 1",
	timerTurret2	= "Turret 2",
	timerTurret3	= "Turret 3",
	timerTurret4	= "Turret 4",
	timerGrounded	= "On the ground"
})

L:SetOptionLocalization({
	warnTurretsReadySoon		= "Show pre-warning for turrets",
	warnTurretsReady			= "Show warning for turrets",
	timerTurret1				= "Show timer for turret 1",
	timerTurret2				= "Show timer for turret 2",
	timerTurret3				= "Show timer for turret 3 (25 player)",
	timerTurret4				= "Show timer for turret 4 (25 player)",
	timerGrounded				= "Show timer for ground phase duration"
})

L:SetMiscLocalization({
	YellAir				= "Give us a moment to prepare to build the turrets.",
	YellAir2			= "Fires out! Let's rebuild those turrets!",
	YellGround			= "Move quickly! She won't remain grounded for long!",
	EmotePhase2			= "%%s grounded permanently!"
})

L = DBM:GetModLocalization("XT002")

L:SetGeneralLocalization({
	name = "XT-002 Deconstructor"
})

L = DBM:GetModLocalization("IronCouncil")

L:SetGeneralLocalization({
	name = "The Iron Council"
})

L:SetOptionLocalization({
	PlaySoundOnOverload = "Play sound on Overload",
	PlaySoundLightningTendrils = "Play sound on Lightning Tendrils",
	PlaySoundDeathRune = "Play sound on Rune of Death",
	AlwaysWarnOnOverload		= "Always warn on $spell:63481 (otherwise, only when targeted)"
})

L:SetMiscLocalization({
	Steelbreaker		= "Steelbreaker",
	RunemasterMolgeim	= "Runemaster Molgeim",
	StormcallerBrundir	= "Stormcaller Brundir"

})

L = DBM:GetModLocalization("Algalon")

L:SetGeneralLocalization({
	name = "Algalon the Observer"
})

L:SetWarningLocalization({
	WarningPhasePunch = "Phase Punch on >%s< (%d stacks)",
	WarningCosmicSmash = "Cosmic Smash in 4 seconds",
	WarnPhase2Soon = "Stage 2 soon",
	warnStarLow				= "Collapsing Star is low"
})

L:SetTimerLocalization({
	NextCollapsingStar		= "Next Collapsing Star"
})

L:SetOptionLocalization({
	WarningPhasePunch = "Announce Phase Punch targets",
	WarningCosmicSmash = "Warn before Cosmic Smash",
	WarnPhase2Soon = "Warn before stage 2",
	NextCollapsingStar		= "Show timer for next Collapsing Star",
	warnStarLow				= "Show special warning when Collapsing Star is low (at ~25%)"
})

L:SetMiscLocalization({
	YellPull = "Your actions are illogical. All possible results for this encounter have been calculated. The Pantheon will receive the Observer’s message regardless of outcome.",
	Phase2 = "Behold the tools of creation!",
	PullCheck = "Algalon the Observer will transmit the reply-code in (%d+) minutes",
	YellKill				= "I have seen worlds bathed in the Makers' flames, their denizens fading without as much as a whimper. Entire planetary systems born and razed in the time that it takes your mortal hearts to beat once. Yet all throughout, my own heart devoid of emotion... of empathy. I. Have. Felt. Nothing. A million-million lives wasted. Had they all held within them your tenacity? Had they all loved life as you do?",
	Emote_CollapsingStar	= "%s begins to Summon Collapsing Stars!",

	CollapsingStar			= "Collapsing Star"
})

L = DBM:GetModLocalization("Kologarn")

L:SetGeneralLocalization({
	name = "Kologarn"
})

L:SetTimerLocalization({
	timerLeftArm		= "Left Arm respawn",
	timerRightArm		= "Right Arm respawn",
	achievementDisarmed	= "Timer for Disarm"
})

L:SetOptionLocalization({
	timerLeftArm			= "Show timer for Left Arm respawn",
	timerRightArm			= "Show timer for Right Arm respawn",
	achievementDisarmed		= "Show timer for Disarm achievement"
})

L:SetMiscLocalization({

	Health_Body				= "Kologarn Body",
	Health_Right_Arm		= "Right Arm",
	Health_Left_Arm			= "Left Arm",
	FocusedEyebeam			= "his eyes on you"
})

L = DBM:GetModLocalization("Auriaya")

L:SetGeneralLocalization({
	name = "Auriaya"
})

L:SetWarningLocalization({
	WarnCatDied		= "Feral Defender down (%d lives remaining)",
	WarnCatDiedOne	= "Feral Defender down (1 life remaining)"
})

L:SetTimerLocalization({
	timerDefender	= "Feral Defender activates"
})

L:SetOptionLocalization({
	WarnCatDied		= "Show warning when Feral Defender dies",
	WarnCatDiedOne	= "Show warning when Feral Defender has 1 life remaining",
	timerDefender	= "Show timer for when Feral Defender is activated"
})

L:SetMiscLocalization({
	Defender = "Feral Defender (%d)",
	YellPull = "Some things are better left alone!"
})

L = DBM:GetModLocalization("Hodir")

L:SetGeneralLocalization({
	name = "Hodir"
})

L:SetMiscLocalization({
	YellKill	= "I... I am released from his grasp... at last."
})

L = DBM:GetModLocalization("Thorim")

L:SetGeneralLocalization({
	name = "Thorim"
})

L:SetTimerLocalization({
	TimerHardmode	= "Hard mode"
})

L:SetOptionLocalization({
	TimerHardmode	= "Show timer for hard mode",
	AnnounceFails	= "Post player fails for $spell:62017 to raid chat<br/>(requires announce to be enabled and leader/promoted status)"
})

L:SetMiscLocalization({
	YellPhase1	= "Interlopers! You mortals who dare to interfere with my sport will pay.... Wait--you...",
	YellPhase2	= "Impertinent whelps, you dare challenge me atop my pedestal? I will crush you myself!",
	YellKill	= "Stay your arms! I yield!",
	ChargeOn	= "Lightning Charge: %s",
	Charge		= "Lightning Charge fails (this try): %s"
})

L = DBM:GetModLocalization("Freya")

L:SetGeneralLocalization({
	name = "Freya"
})

L:SetWarningLocalization({
	WarnLifebinderSoon = "Eonar's Gift soon",
	EonarsGift = "Switch to Eonar's Gift",
	WarnSimulKill		= "First add down - Resurrection in ~12 seconds"
})

L:SetTimerLocalization({
	TimerSimulKill	= "Resurrection"
})

L:SetOptionLocalization({
	WarnLifebinderSoon = "Warn before Eonar's Gift",
	EonarsGift = "Warn when Eonar's Gift appears",
	MobsHealthFrame = "Show add health bars",
	WarnSimulKill	= "Announce first mob down",
	TimerSimulKill	= "Show timer for mob resurrection"
})

L:SetMiscLocalization({
	SpawnYell			= "Children, assist me!",
	WaterSpirit			= "Ancient Water Spirit",
	Snaplasher			= "Snaplasher",
	StormLasher			= "Storm Lasher",
	YellKill			= "His hold on me dissipates. I can see clearly once more. Thank you, heroes.",
	YellAdds1			= "Eonar, your servant requires aid!",
	YellAdds2			= "The swarm of the elements shall overtake you!",
	EmoteLGift			= "begins to grow!",
	TrashRespawnTimer	= "Freya trash respawn"
})

L = DBM:GetModLocalization("Freya_Elders")

L:SetGeneralLocalization({
	name = "Freya's Elders"
})

L:SetOptionLocalization({
	TrashRespawnTimer	= "Show timer for trash respawn"
})

L:SetMiscLocalization({
	TrashRespawnTimer	= "Freya trash respawn"
})

L = DBM:GetModLocalization("Mimiron")

L:SetGeneralLocalization({
	name = "Mimiron"
})

L:SetWarningLocalization({
	MagneticCore		= ">%s< has Magnetic Core",
	WarnBombSpawn		= "Bomb Bot spawned"
})

L:SetTimerLocalization({
	TimerHardmode	= "Hard mode - Self-destruct",
	TimeToPhase2	= "Phase 2",
	TimeToPhase3	= "Phase 3",
	TimeToPhase4	= "Phase 4"
})

L:SetOptionLocalization({
	HealthFramePhase4 = "Show health bars in stage 4",
	RangeFrame = "Show the range frame",
	TimeToPhase2			= "Show timer for Phase 2",
	TimeToPhase3			= "Show timer for Phase 3",
	TimeToPhase4			= "Show timer for Phase 4",
	MagneticCore			= "Announce Magnetic Core looters",
	WarnBombSpawn			= "Show warning for Bomb Bots",
	TimerHardmode			= "Show timer for hard mode"
})

L:SetMiscLocalization({
	MobPhase4 = "V-07-TR-0N",
	HARD_MODE = "Hard mode",
	MobPhase1		= "Leviathan Mk II",
	MobPhase2		= "VX-001",
	MobPhase3		= "Aerial Command Unit",
	YellPull		= "We haven't much time, friends! You're going to help me test out my latest and greatest creation. Now, before you change your minds, remember that you kind of owe it to me after the mess you made with the XT-002.",
	YellHardPull	= "Self-destruct sequence initiated.",
	YellPhase2		= "WONDERFUL! Positively marvelous results! Hull integrity at 98.9 percent! Barely a dent! Moving right along.",
	YellPhase3		= "Thank you, friends! Your efforts have yielded some fantastic data! Now, where did I put-- oh, there it is!",
	YellPhase4		= "Preliminary testing phase complete. Now comes the true test!",
	YellKilled		= "It would appear that I've made a slight miscalculation. I allowed my mind to be corrupted by the fiend in the prison. overriding my primary directive. All systems seem to be functional now. Clear.",
	LootMsg			= "([^%s]+).*Hitem:(%d+)"
})

L = DBM:GetModLocalization("GeneralVezax")

L:SetGeneralLocalization({
	name = "General Vezax"
})

L:SetTimerLocalization({
	hardmodeSpawn = "Saronite Animus spawn"
})

L:SetOptionLocalization({
	hardmodeSpawn					= "Show timer for Saronite Animus spawn (hard mode)",
	CrashArrow						= "Show DBM arrow when $spell:62660 is near you"
})

L:SetMiscLocalization({
	EmoteSaroniteVapors	= "A cloud of saronite vapors coalesces nearby!"
})

L = DBM:GetModLocalization("YoggSaron")

L:SetGeneralLocalization({
	name = "Yogg-Saron"
})

L:SetWarningLocalization({
	WarningGuardianSpawned 			= "Guardian %d spawned",
	WarningCrusherTentacleSpawned	= "Crusher Tentacle spawned",
	WarningSanity 					= "%d Sanity remaining",
	SpecWarnSanity 					= "%d Sanity remaining",
	SpecWarnGuardianLow				= "Stop attacking this Guardian",
	SpecWarnMadnessOutNow			= "Induce Madness ending - Move out",
	WarnBrainPortalSoon				= "Brain Portal in 3 seconds",
	SpecWarnBrainPortalSoon			= "Brain Portal soon"
})

L:SetTimerLocalization({
	NextPortal	= "Brain Portal"
})

L:SetOptionLocalization({
	WarningGuardianSpawned			= "Show warning for Guardian spawns",
	WarningCrusherTentacleSpawned	= "Show warning for Crusher Tentacle spawns",
	WarningSanity					= "Show warning when $spell:63050 is low",
	SpecWarnSanity					= "Show special warning when $spell:63050 is very low",
	SpecWarnGuardianLow				= "Show special warning when Guardian (Phase 1) is low (for DPS)",
	WarnBrainPortalSoon				= "Show pre-warning for Brain Portal",
	SpecWarnMadnessOutNow			= "Show special warning shortly before $spell:64059 ends",
	SpecWarnBrainPortalSoon			= "Show special warning for next Brain Portal",
	NextPortal						= "Show timer for next Brain Portal",
	ShowSaraHealth					= "Show health frame for Sara in Phase 1 (must be targeted or focused by at least one raid member)",
	MaladyArrow						= "Show DBM arrow when $spell:63881 is near you"
})

L:SetMiscLocalization({
	Mozg = "Brain of Yogg-Saron",
	HevTentacle = "Crusher Tentacle",
	S1TheLucidDream = "Stage 1 – The Lucid Dream",
	S2DescentIntoMadness = "Stage 2 – Descent into Madness",
	S3TrueFaceofDeath = "Stage 3 – The True Face of Death",
	DescentIntoMadness = "Descent into Madness",
	YellPull 			= "The time to strike at the head of the beast will soon be upon us! Focus your anger and hatred on his minions!",
	Sara 				= "Sara"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("FlameLeviathan")

L:SetGeneralLocalization({
	name = "Огненный Левиафан"
})

L:SetWarningLocalization({
	PursueWarn           = "Преследуется >%s<",
	warnNextPursueSoon   = "Смена цели через 5 секунд",
	SpecialPursueWarnYou = "Вас преследуют - бегите",
	warnWardofLife       = "Призыв Защитника жизни"
})

L:SetOptionLocalization({
	SpecialPursueWarnYou = "Спец-предупреждение, когда на вас $spell:62374",
	PursueWarn           = "Объявлять цели заклинания $spell:62374",
	warnNextPursueSoon   = "Предупреждать заранее о следующем $spell:62374",
	warnWardofLife       = "Спец-предупреждение для призыва Защитника жизни"
})

L:SetMiscLocalization({
	YellPull = "Обнаружены противники. Запуск протокола оценки угрозы. Главная цель выявлена. Повторный анализ через 30 секунд.",
	Emote    = "%%s наводится на (%S+)%."
})

L = DBM:GetModLocalization("Ignis the Furnace Master")

L:SetGeneralLocalization({
	name = "Повелитель Горнов Игнис"
})

L = DBM:GetModLocalization("Razorscale")

L:SetGeneralLocalization({
	name = "Острокрылая"
})

L:SetWarningLocalization({
	warnTurretsReadySoon = "Гарпунные пушки будут собраны через 20 секунд",
	warnTurretsReady     = "Гарпунные пушки собраны"
})

L:SetTimerLocalization({
	timerTurret1 = "Гарпунная пушка 1",
	timerTurret2 = "Гарпунная пушка 2",
	timerTurret3 = "Гарпунная пушка 3",
	timerTurret4 = "Гарпунная пушка 4",
	timerGrounded = "На земле"
})

L:SetOptionLocalization({
	warnTurretsReadySoon = "Пред-предупреждение для пушек",
	warnTurretsReady     = "Предупреждение для пушек",
	timerTurret1         = "Отсчет времени до пушки 1",
	timerTurret2         = "Отсчет времени до пушки 2",
	timerTurret3         = "Отсчет времени до пушки 3 (25 чел.)",
	timerTurret4         = "Отсчет времени до пушки 4 (25 чел.)",
	timerGrounded        = "Отсчет времени для наземной фазы"
})

L:SetMiscLocalization({
	YellAir     = "Дайте время подготовить пушки.",
	YellAir2    = "Огонь прекратился! Надо починить пушки!",
	YellGround  = "Быстрее! Сейчас она снова взлетит!",
	EmotePhase2 = "%%s обессилела и больше не может летать!"
})

L = DBM:GetModLocalization("XT002")

L:SetGeneralLocalization {
	name = "Разрушитель XT-002"
}

L:SetMiscLocalization {
	YellPull = "Новые игрушки ? Для меня ? Обещаю, в этот раз я их не поломаю!"
}

L:SetOptionLocalization {
	SetIconOnLightBombTarget   = "Устанавливать метку на цель заклинания $spell:312941",
	SetIconOnGravityBombTarget = "Устанавливать метку на цель заклинания $spell:312943",
	YellOnLightBomb            = "Кричать, когда на вас $spell:312941",
	YellOnGravityBomb          = "Кричать, когда на вас $spell:312943",
}

L = DBM:GetModLocalization("IronCouncil")

L:SetGeneralLocalization({
	name = "Железное собрание"
})

L:SetOptionLocalization({
	AlwaysWarnOnOverload       = "Всегда предупреждать при $spell:63481<br/>(иначе, только когда босс в цели)",
	PlaySoundLightningTendrils = "Звуковой сигнал при $spell:312786",
	SetIconOnOverwhelmingPower = "Устанавливать метку на цель заклинания $spell:312772",
	SetIconOnStaticDisruption  = "Устанавливать метку на цель заклинания $spell:312770",
	PlaySoundOnOverload        = "Звуковой сигнал при $spell:312782",
	PlaySoundDeathRune         = "Звуковой сигнал при $spell:312777"
})

L:SetMiscLocalization({
	Steelbreaker       = "Сталелом",
	RunemasterMolgeim  = "Мастер рун Молгейм",
	StormcallerBrundir = "Буревестник Брундир"

})

L = DBM:GetModLocalization("Algalon")

L:SetGeneralLocalization {
	name = "Алгалон Наблюдатель"
}

L:SetTimerLocalization {
	NextCollapsingStar      = "Вспыхивающая звезда",
	PossibleNextCosmicSmash = "Кара небесная",
	TimerCombatStart        = "Битва начнется через"
}

L:SetWarningLocalization {
	WarningPhasePunch  = "Фазовый удар на |3-5(>%s<) - cтак %d",
	WarningCosmicSmash = "Кара небесная - взрыв через 4 секунды",
	WarnPhase2Soon     = "Скоро фаза 2",
	warnStarLow        = "У Вспыхивающей звезды мало здоровья"
}

L:SetOptionLocalization {
	WarningPhasePunch       = "Объявлять цели заклинания Фазовый удар",
	NextCollapsingStar      = "Отсчет времени до появления Вспыхивающей звезды",
	WarningCosmicSmash      = "Предупреждение для Кары небесной",
	PossibleNextCosmicSmash = "Отсчет времени до следующей Кары небесной",
	TimerCombatStart        = "Отсчет времени до начала боя",
	WarnPhase2Soon          = "Предупреждать заранее о фазе 2 (на ~23%)",
	warnStarLow             = "Спец-предупреждение, когда у Вспыхивающей звезды мало здоровья (на ~25%)"
}

L:SetMiscLocalization {
	YellPull             = "Ваши действия нелогичны. Все возможные исходы этой схватки просчитаны. Пантеон получит сообщение от Наблюдателя в любом случае.",
	YellKill             = "Я видел миры, охваченные пламенем Творцов. Их жители гибли, не успев издать ни звука. Я был свидетелем того, как галактики рождались и умирали в мгновение ока. И все время я оставался холодным... и безразличным. Я. Не чувствовал. Ничего. Триллионы загубленных судеб. Неужели все они были подобны вам? Неужели все они так же любили жизнь?",
	Emote_CollapsingStar = "%s призывает вспыхивающие звезды!",
	CollapsingStar       = "Вспыхивающая звезда",
	Phase2               = "Узрите чудо созидания!",
	PullCheck            = "Алгалон подаст сигнал бедствия через (%d+) мин."
}

L = DBM:GetModLocalization("Kologarn")

L:SetGeneralLocalization({
	name = "Кологарн"
})

L:SetTimerLocalization({
	timerLeftArm        = "Возрождение левой руки",
	timerRightArm       = "Возрождение правой руки",
	achievementDisarmed = "Обезоружен"
})

L:SetOptionLocalization({
	timerLeftArm        = "Отсчет времени до Возрождения левой руки",
	timerRightArm       = "Отсчет времени до Возрождения правой руки",
	achievementDisarmed = "Отсчет времени для достижения Обезоружен"
})

L:SetMiscLocalization({

	Health_Body      = "Кологарн",
	Health_Right_Arm = "Правая рука",
	Health_Left_Arm  = "Левая рука",
	FocusedEyebeam   = "%s устремляет на вас свой взгляд!"
})

L = DBM:GetModLocalization("Auriaya")

L:SetGeneralLocalization({
	name = "Ауриайа"
})

L:SetWarningLocalization({
	WarnCatDied    = "Дикий эащитник погибает (осталось %d жизней)",
	WarnCatDiedOne = "Дикий эащитник погибает (осталась 1 жизнь)"
})

L:SetTimerLocalization({
	timerDefender = "Возрождение Дикого защитника"
})

L:SetOptionLocalization({
	WarnCatDied    = "Предупреждение, когда Дикий защитник погибает",
	WarnCatDiedOne = "Предупреждение, когда у Дикого защитника остается 1 жизнь",
	timerDefender  = "Отсчет времени до возрождения Дикого защитника"
})

L:SetMiscLocalization({
	Defender = "Дикий эащитник (%d)",
	YellPull = "Вы зря сюда заявились!"
})

L = DBM:GetModLocalization("Hodir")

L:SetGeneralLocalization({
	name = "Ходир"
})

L:SetMiscLocalization({
	YellKill = "Наконец-то я... свободен от его оков…"
})

L = DBM:GetModLocalization("Thorim")

L:SetGeneralLocalization({
	name = "Торим"
})

L:SetTimerLocalization({
	TimerHardmode = "Сложный режим"
})

L:SetOptionLocalization({
	TimerHardmode = "Отсчет времени для сложного режима",
	RangeFrame    = "Показывать окно проверки дистанции",
	AnnounceFails = "Объявлять игроков, попавших под $spell:62017, в рейд-чат<br/>(требуются права лидера или помощника)"
})

L:SetMiscLocalization({
	YellPhase1 = "Незваные гости! Вы заплатите за то, что посмели вмешаться... Погодите, вы...",
	YellPhase2 = "Бесстыжие выскочки, вы решили бросить вызов мне лично? Я сокрушу вас всех!",
	YellKill   = "Придержите мечи! Я сдаюсь.",
	ChargeOn   = "Разряд молнии: %s",
	Charge     = "Попали под Разряд молнии (в этом бою): %s"
})

L = DBM:GetModLocalization("Freya")

L:SetGeneralLocalization({
	name = "Фрейя"
})

L:SetWarningLocalization({
	WarnSimulKill = "Первый помощник погиб - воскрешение через ~12 сек.",
	WarnLifebinderSoon = "Скоро появится Дар Эонар!",
	EonarsGift = "Смена цели - переключитесь на Дар Эонара"
})

L:SetTimerLocalization({
	TimerSimulKill = "Воскрешение"
})

L:SetOptionLocalization({
	WarnSimulKill      = "Объявлять, когда первый монстр погибает",
	TimerSimulKill     = "Отсчет времени до воскрешения монстров",
	MobsHealthFrame    = "Показывать хп мобов",
	WarnLifebinderSoon = "Скоро древо?"
})

L:SetMiscLocalization({
	SpawnYell         = "Помогите мне, дети мои!",
	WaterSpirit       = "Древний дух воды",
	Snaplasher        = "Хватоплет",
	StormLasher       = "Грозовой плеточник",
	YellKill          = "Он больше не властен надо мной. Мой взор снова ясен. Благодарю вас, герои.",
	YellAdds1         = "Эонар, твоей прислужнице нужна помощь!",
	YellAdds2         = "Вас захлестнет сила стихий!",
	EmoteLGift        = "начинает расти!",
	TrashRespawnTimer = "Возрождение монстров"

})

L = DBM:GetModLocalization("Freya_Elders")

L:SetGeneralLocalization({
	name = "Древни Фрейи"
})

L:SetOptionLocalization({
	TrashRespawnTimer = "Отсчет времени до возрождения монстров"
})

L:SetMiscLocalization({
	TrashRespawnTimer = "Возрождение монстров",
})

L = DBM:GetModLocalization("Mimiron")

L:SetGeneralLocalization {
	name = "Мимирон"
}

L:SetWarningLocalization {
	MagneticCore      = "Магнитное ядро у |3-1(>%s<)",
	WarningShockBlast = "Шоковый удар - бегите",
	WarningSpinUp     = "Обстрел - бегите",
	WarnBombSpawn     = "Бомбот"
}

L:SetTimerLocalization {
	TimerHardmode = "Сложный режим - Самоуничтожение",
	TimeToPhase2 = "Фаза 2",
	TimeToPhase3 = "Фаза 3",
	TimeToPhase4 = "Фаза 4"
}

L:SetOptionLocalization {
	YellOnblastWarn       = "Кричать, когда на вас $spell:312790",
	YellOnshellWarn       = "Кричать, когда на вас $spell:312435",
	TimeToPhase2          = "Отсчет времени для фазы 2",
	TimeToPhase3          = "Отсчет времени для фазы 3",
	TimeToPhase4          = "Отсчет времени для фазы 4",
	MagneticCore          = "Объявлять подобравших Магнитное ядро",
	HealthFramePhase4     = "Отображать индикатор здоровья в фазе 4",
	TimerMine             = "Отображение таймера появления мин",
	WarnBombSpawn         = "Предупреждение о Бомботах",
	TimerHardmode         = "Отсчет времени для сложного режима",
	PlaySoundOnShockBlast = "Звуковой сигнал при $spell:312792",
	PlaySoundOnDarkGlare  = "Звуковой сигнал при $spell:312794",
	ShockBlastWarningInP1 = "Спец-предупреждение для $spell:312792 в фазе 1",
	ShockBlastWarningInP4 = "Спец-предупреждение для $spell:312792 в фазе 4",
	RangeFrame            = "Показывать окно проверки дистанции в фазе 1 (6 м)"
}

L:SetMiscLocalization {
	MobPhase1    = "Левиафан II",
	MobPhase2    = "VX-001",
	MobPhase3    = "Воздушное судно",
	MobPhase4    = "В-0-7-ТРОН",
	YellPull     = "У нас мало времени, друзья! Вы поможете испытать новейшее и величайшее из моих изобретений. И учтите: после того, что вы натворили с XT-002, отказываться просто некрасиво.",
	YellHardPull = "Так, зачем вы это сделали? Разве вы не видели надпись \"НЕ НАЖИМАЙТЕ ЭТУ КНОПКУ!\"? Ну как мы сумеем завершить испытания при включенном механизме самоликвидации, а?",
	YellPhase2   = "ПРЕВОСХОДНО! Просто восхитительный результат! Целостность обшивки – 98,9 процента! Почти что ни царапинки! Продолжаем!",
	YellPhase3   = "Спасибо, друзья! Благодаря вам я получил ценнейшие сведения! Так, а куда же я дел... – ах, вот куда.",
	YellPhase4   = "Фаза предварительной проверки завершена. Пора начать главный тест!",
	YellKilled   = "Очевидно, я совершил небольшую ошибку в расчетах. Пленный злодей затуманил мой разум и заставил меня отклониться от инструкций. Сейчас все системы в норме. Конец связи.",
	LootMsg      = "([^%s]+).*Hitem:(%d+)",
	HARD_MODE    = "Сложный режим"
}

L = DBM:GetModLocalization("GeneralVezax")

L:SetGeneralLocalization({
	name = "Генерал Везакс"
})

L:SetTimerLocalization({
	hardmodeSpawn = "Саронитовый враг"
})

L:SetOptionLocalization({
	SetIconOnShadowCrash = "Устанавливать метки на цели заклинания $spell:312978",
	SetIconOnLifeLeach   = "Устанавливать метки на цели заклинания $spell:312974",
	hardmodeSpawn        = "Отсчет времени до появления Саронитового врага (сложный режим)",
	CrashArrow           = "Показывать стрелку, когда $spell:62660 около вас",
	YellLeech            = "Вытягивание жизни на мне!",
	YellCrash            = "Темное сокрушение на мне!"
})

L:SetMiscLocalization({
	EmoteSaroniteVapors = "Поблизости начинают возникать саронитовые испарения!"
})

L = DBM:GetModLocalization("YoggSaron")

L:SetGeneralLocalization {
	name = "Йогг-Сарон"
}

L:SetMiscLocalization {
	YellPull             = "Скоро мы сразимся с главарем этих извергов! Обратите гнев и ненависть против его прислужников!",
	YellPhase2           = "Я – это сон наяву.",
	Sara                 = "Сара",
	Mozg                 = "Мозг Йог-Сарона",
	HevTentacle          = "Тяжёлое щупальце",
	WarningYellSqueeze   = "Выдавливание на мне! Помогите!",
	S1TheLucidDream      = "Фаза 1: осознанный сон",
	S2DescentIntoMadness = "Фаза 2: Провал Безумия",
	S3TrueFaceofDeath    = "Фаза 3: истинный лик смерти",
	DescentIntoMadness   = "Провал Безумия",
	ImmortalGuardian     = "Бессмертный страж"
}

L:SetWarningLocalization {
	WarningGuardianSpawned        = "Страж %d",
	WarningCrusherTentacleSpawned = "Тяжёлое щупальце",
	WarningSanity                 = "Осталось %d Здравомыслия",
	SpecWarnSanity                = "Осталось %d Здравомыслия",
	SpecWarnGuardianLow           = "Прекратите атаковать этого Стража",
	SpecWarnMadnessOutNow         = "Доведение до помешательства заканчивается - выбегайте",
	WarnBrainPortalSoon           = "Провал Безумия через 3 секунды",
	SpecWarnFervor                = "Рвение Сары на вас",
	SpecWarnFervorCast            = "Рвение Сары накладывается на вас",
	specWarnBrainPortalSoon       = "Скоро Провал Безумия"
}

L:SetTimerLocalization {
	NextPortal = "Провал Безумия",
	NextPortal2 = "Перезарядка Портала"
}

L:SetOptionLocalization {
	WarningGuardianSpawned        = "Предупреждение о появлении Стража",
	WarningCrusherTentacleSpawned = "Предупреждение о появлении Тяжелого щупальца",
	WarningSanity                 = "Предупреждение, когда у вас мало $spell:63050",
	SpecWarnSanity                = "Спец-предупреждение, когда у вас очень мало $spell:63050",
	SpecWarnGuardianLow           = "Спец-предупреждение, когда у Стража (в фазе 1) мало здоровья (для бойцов)",
	WarnBrainPortalSoon           = "Предупреждать заранее о Провале Безумия",
	SpecWarnMadnessOutNow         = "Спец-предупреждение незадолго до окончания $spell:313003",
	SpecWarnFervorCast            = "Спец-предупреждение, когда на вас накладывается $spell:312989\n(должна быть в цели или фокусе хотя бы у одного члена рейда)",
	specWarnBrainPortalSoon       = "Спец-предупреждение о следующем Провале Безумия",
	ShowSaraHealth                = "Показывает Здоровье Сары на 1 + Мозга на 2 (Сара на 1 фазе должна быть в фокусе хоть у 1 члена группы)",
	NextPortal                    = "Отсчёт времени до следующего Провала Безумия",
	MaladyArrow                   = "Показывать стрелку, когда $spell:313029 около вас",
}
end
loadModule(pack.modId, pack.private)
end

-- FlameLeviathan.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("FlameLeviathan", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")

mod:SetCreatureID(33113)

mod:RegisterCombat("combat", 33113)

mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 312690 312689 62396 312336",
	"SPELL_AURA_APPLIED 312689 312690 312336 62396 312339 312692 62475 312352 312705 62297 62374",
	"SPELL_SUMMON 62907 312355 312363 312708 312716"
)

local warnHodirsFury		= mod:NewTargetAnnounce(312705)
local pursueTargetWarn		= mod:NewAnnounce("PursueWarn", 2, 62374)
local warnNextPursueSoon	= mod:NewAnnounce("warnNextPursueSoon", 3, 62374)

local warnSystemOverload	= mod:NewSpecialWarningSpell(62475)
local pursueSpecWarn		= mod:NewSpecialWarning("SpecialPursueWarnYou", nil, nil, 2, 4)
local warnWardofLife		= mod:NewSpecialWarning("warnWardofLife")

local timerWardofLife		= mod:NewCDTimer(30, 62907, nil, nil, nil, 2)
local timerSystemOverload	= mod:NewBuffActiveTimer(20, 62475, nil, nil, nil, 6)
local timerFlameVents		= mod:NewCastTimer(10, 312689, nil, nil, nil, 2)
local timerPursued			= mod:NewTargetTimer(30, 62374, nil, nil, nil, 3)

local guids = {}
local function buildGuidTable(self)
	table.wipe(guids)
	for uId in DBM:GetGroupMembers() do
		local guid = UnitGUID(uId == "player" and "pet" or uId.."pet")
		if guid then
			guids[guid] = GetUnitName(uId, true)
		end
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 33113, "FlameLeviathan")
	buildGuidTable(self)
	if mod:IsDifficulty("heroic10") then
		timerWardofLife:Start(-delay)
	else
		timerWardofLife:Start(30)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 33113, "FlameLeviathan", wipe)

	timerWardofLife:Cancel()
	timerPursued:Cancel()
end

function mod:OnTimerRecovery()
	buildGuidTable(self)
end

function mod:SPELL_SUMMON(args)
	local spellId = args.spellId
	if spellId == 62907 or spellId == 312355 or spellId == 312363 or spellId == 312708 or spellId == 312716 then
		if self:AntiSpam(5, "warnWardofLife") then
			warnWardofLife:Show()
		timerWardofLife:Start(25)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 312689 or spellId == 312690 or spellId == 312336 or spellId == 62396 then
		timerFlameVents:Start()
	elseif spellId == 312339 or spellId == 312692 or spellId == 62475 then
		timerSystemOverload:Start()
		warnSystemOverload:Show()
	elseif spellId == 62374 then
		local target = guids[args.destGUID] or args.destName
		warnNextPursueSoon:Schedule(25)
		if target then
			timerPursued:Start(target)
			pursueTargetWarn:Show(target)
			if target == UnitName("player") then
				pursueSpecWarn:Show()
			end
		end
	elseif spellId == 312352 or spellId == 312705 or spellId == 62297 then
			warnHodirsFury:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 312690 or spellId == 312689 or spellId == 312336 or spellId == 62396 then
		timerFlameVents:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Ignis.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Ignis the Furnace Master", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(33118)
mod:SetUsedIcons(8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 312727 312728 62680 63472",
	"SPELL_CAST_SUCCESS 312729 312730 62548 63474",
	"SPELL_AURA_APPLIED 312732 312731 62717 63477 62382",
	"SPELL_AURA_REMOVED 312732 312731 62717 63477"
)

local announceSlagPot			= mod:NewTargetNoFilterAnnounce(312731, 3)
local announceConstruct			= mod:NewCountAnnounce(62488, 2)

local warnFlameJetsCast			= mod:NewSpecialWarningCast(312727, nil, nil, nil, 2, 2)
local warnFlameBrittle			= mod:NewSpecialWarningSwitch(62382, "Dps", nil, nil, 1, 2)

local timerFlameJetsCast		= mod:NewCastTimer(2.7, 312727)
local timerActivateConstruct	= mod:NewCDCountTimer(30, 62488, nil, nil, nil, 1)
local timerFlameJetsCooldown	= mod:NewCDCountTimer(42, 312727, nil, nil, nil, 2)
local timerScorchCooldown		= mod:NewCDTimer(31, 312730, nil, nil, nil, 5)
local timerScorchCast			= mod:NewCastTimer(3, 312730)
local timerSlagPot				= mod:NewTargetTimer(10, 312731, nil, nil, nil, 3)

mod.vb.FlameJetsCount = 0

mod:AddSetIconOption("SlagPotIcon", 63477, false, false, {8})

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 33118, "Ignis the Furnace Master")
	self.vb.FlameJetsCount = 0

	timerScorchCooldown:Start(12-delay)
	timerFlameJetsCooldown:Start(29, self.vb.FlameJetsCount)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 33118, "Ignis the Furnace Master", wipe)

end
function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 312727 or spellId == 312728 or spellId == 62680 or spellId == 63472 then
		timerFlameJetsCast:Start()
		warnFlameJetsCast:Show()
		warnFlameJetsCast:Play("stopcast")
		self.vb.FlameJetsCount = self.vb.FlameJetsCount + 1
		timerFlameJetsCooldown:Start(nil, self.vb.FlameJetsCount + 1)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 312729 or spellId == 312730 or spellId == 62548 or spellId == 63474 then
		timerScorchCast:Start()
		timerScorchCooldown:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 312732 or spellId == 312731 or spellId == 62717 or spellId == 63477 then
		announceSlagPot:Show(args.destName)
		timerSlagPot:Start(args.destName)
		if self.Options.SlagPotIcon then
			self:SetIcon(args.destName, 8, 10)
		end
	elseif args.spellId == 62382 and self:AntiSpam(5, 1) then
		warnFlameBrittle:Show()
		warnFlameBrittle:Play("killmob")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 312732 or spellId == 312731 or spellId == 62717 or spellId == 63477 then
		if self.Options.SlagPotIcon then
			self:RemoveIcon(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Razorscale.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Razorscale", addon)
local L = mod:GetLocalizedStrings()
local CL     = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(33186)

mod:RegisterCombat("yell", L.YellAir)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 63317 64021 63236",
	"SPELL_AURA_APPLIED 64771",
	"SPELL_AURA_APPLIED_DOSE 64771",
	"SPELL_DAMAGE 64733 64704",
	"SPELL_MISSED 64733 64704",
	"UNIT_SPELLCAST_SUCCEEDED boss1"
)
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnTurretsReadySoon = mod:NewAnnounce("warnTurretsReadySoon", 1, 48642)
local warnTurretsReady     = mod:NewAnnounce("warnTurretsReady", 3, 48642)
local warnFlame            = mod:NewTargetAnnounce(62660, 2, nil, false)
local warnFuseArmor        = mod:NewStackAnnounce(64771, 2, nil, "Tank")

local specWarnDevouringFlame     = mod:NewSpecialWarningMove(64733, nil, nil, nil, 1, 2)
local specWarnDevouringFlameYou  = mod:NewSpecialWarningYou(64733, false, nil, nil, 1, 2)
local specWarnDevouringFlameNear = mod:NewSpecialWarningClose(64733, false, nil, nil, 1, 2)
local yellDevouringFlame         = mod:NewYell(64733)
local specWarnFuseArmor          = mod:NewSpecialWarningStack(64771, nil, 2, nil, nil, 1, 6)
local specWarnFuseArmorOther     = mod:NewSpecialWarningTaunt(64771, nil, nil, nil, 1, 2)

local enrageTimer             = mod:NewBerserkTimer(840)
local timerDeepBreathCooldown = mod:NewCDTimer(21, 64021, nil, nil, nil, 5)
local timerDeepBreathCast     = mod:NewCastTimer(2.5, 64021)
local timerTurret1            = mod:NewTimer(53, "timerTurret1", 48642, nil, nil, 5)
local timerTurret2            = mod:NewTimer(73, "timerTurret2", 48642, nil, nil, 5)
local timerTurret3            = mod:NewTimer(93, "timerTurret3", 48642, nil, nil, 5)
local timerTurret4            = mod:NewTimer(113, "timerTurret4", 48642, nil, nil, 5)
local timerGrounded           = mod:NewTimer(35.5, "timerGrounded", nil, nil, nil, 6)
local timerFuseArmorCD        = mod:NewCDTimer(12.1, 64771, nil, "Tank", nil, 5, nil, CL.TANK_ICON)

local combattime = 0
local isGrounded = false

function mod:FlameTarget(targetname, uId)
	if not targetname then return end
	if targetname == UnitName("player") then
		specWarnDevouringFlameYou:Show()
		specWarnDevouringFlameYou:Play("targetyou")
		yellDevouringFlame:Yell()
	elseif targetname then
		if uId then
			local inRange = CheckInteractDistance(uId, 2)
			if inRange then
				specWarnDevouringFlameNear:Show(targetname)
				specWarnDevouringFlameNear:Play("runaway")
			end
		end
	else
		warnFlame:Show(targetname)
	end
end

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 33186, "Razorscale")
	self:SetStage(1)
	isGrounded = false
	enrageTimer:Start()
	combattime = GetTime()
	if self:IsDifficulty("normal10") then
		warnTurretsReadySoon:Schedule(53)
		warnTurretsReady:Schedule(73)
		timerTurret1:Start()
		timerTurret2:Start()
	else
		warnTurretsReadySoon:Schedule(93)
		warnTurretsReady:Schedule(113)
		timerTurret1:Start()
		timerTurret2:Start()
		timerTurret3:Start()
		timerTurret4:Start()
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if not cleanup then DBM:FireCustomEvent("DBM_EncounterEnd", 33186, "Razorscale", wipe) end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(63317, 64021) then
		timerDeepBreathCast:Start()
		timerDeepBreathCooldown:Start()
	elseif args.spellId == 63236 then
		self:BossTargetScanner(args.sourceGUID, "FlameTarget", 0.1, 12)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 64771 then
		local amount = args.amount or 1
		if amount >= 2 then
			if args:IsPlayer() then
				specWarnFuseArmor:Show(args.amount)
				specWarnFuseArmor:Play("stackhigh")
			else
				local _, _, _, _, _, _, expireTime = DBM:UnitDebuff("player", args.spellName)
				local remaining
				if expireTime then
					remaining = expireTime - GetTime()
				end
				if not UnitIsDeadOrGhost("player") and (not remaining or remaining and remaining < 12) then
					specWarnFuseArmorOther:Show(args.destName)
					specWarnFuseArmorOther:Play("tauntboss")
				else
					warnFuseArmor:Show(args.destName, amount)
				end
			end
		else
			warnFuseArmor:Show(args.destName, amount)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 64733 or spellId == 64704) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnDevouringFlame:Show()
		specWarnDevouringFlame:Play("runaway")
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:CHAT_MSG_RAID_BOSS_EMOTE(emote)
	if emote == L.EmotePhase2 or emote:find(L.EmotePhase2) then

		self:SetStage(2)
		isGrounded = true
		timerTurret1:Stop()
		timerTurret2:Stop()
		timerTurret3:Stop()
		timerTurret4:Stop()
		timerGrounded:Stop()
		timerFuseArmorCD:Start(15)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg, mob)
	if isGrounded and (msg == L.YellAir or msg == L.YellAir2) and GetTime() - combattime > 30 then
		isGrounded = false
		if self:IsDifficulty("normal10") then
			warnTurretsReadySoon:Schedule(23)
			warnTurretsReady:Schedule(43)
			timerTurret1:Start(23)
			timerTurret2:Start(43)
		else
			warnTurretsReadySoon:Schedule(110)
			warnTurretsReady:Schedule(115)
			timerTurret1:Start(53)
			timerTurret2:Start(73)
			timerTurret3:Start(95)
			timerTurret4:Start(115)
		end
	elseif msg == L.YellGround then
		timerGrounded:Start()
		isGrounded = true
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(uId, spellName)
	if spellName == GetSpellInfo(64821) then
		timerFuseArmorCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- XT002.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("XT002", addon)
local L = mod:GetLocalizedStrings()

local CL = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(33293)
mod:SetUsedIcons(1, 2)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 62776 312586 312939",
	"SPELL_AURA_APPLIED 62775 312587 312940 63018 65121 312588 312941 312943 312590 64234 63024 312945 63849",
	"SPELL_AURA_REMOVED 63018 65121 312588 312941 63024 64234 312590 312943 312945 63849",
	"SPELL_DAMAGE 64208 64206",
	"SPELL_MISSED 64208 64206"
)

local warnLightBomb   = mod:NewTargetAnnounce(312941, 3)
local warnGravityBomb = mod:NewTargetAnnounce(312943, 3)

local specWarnLightBomb    = mod:NewSpecialWarningMoveAway(312941, nil, nil, nil, 1, 2)
local yellLightBomb        = mod:NewYell(312941)
local specWarnGravityBomb  = mod:NewSpecialWarningMoveAway(312943, nil, nil, nil, 1, 2)
local yellGravityBomb      = mod:NewYell(312943)
local specWarnConsumption  = mod:NewSpecialWarningMove(64206, nil, nil, nil, 1, 2)
local yellGravityBombFades = mod:NewShortFadesYell(312943)
local yellLightBombFades   = mod:NewShortFadesYell(312941)

local enrageTimer              = mod:NewBerserkTimer(600)
local timerTympanicTantrumCast = mod:NewCastTimer(62776)
local timerTympanicTantrum     = mod:NewBuffActiveTimer(8, 312939, nil, nil, nil, 5, nil, CL.HEALER_ICON)
local timerTympanicTantrumCD   = mod:NewCDTimer(35, 312939, nil, nil, nil, 2, nil, CL.HEALER_ICON)
local timerHeart               = mod:NewCastTimer(30, 312945, nil, nil, nil, 6, nil, CL.DAMAGE_ICON)
local timerLightBomb           = mod:NewTargetTimer(9, 312941, nil, nil, nil, 3)
local timerGravityBomb         = mod:NewTargetTimer(9, 312943, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnLightBombTarget", 312941, true, true, { 7 })
mod:AddSetIconOption("SetIconOnGravityBombTarget", 64234, true, true, { 8 })
mod:AddNamePlateOption("LightBombPlate", 312941, true)
mod:AddNamePlateOption("GravityBombPlate", 312943, true)
mod:AddRangeFrameOption(12, nil, true)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 33293, "XT-002 Deconstructor")
	enrageTimer:Start(-delay)

	if self:IsDifficulty("normal10") then
		timerTympanicTantrumCD:Start(35 - delay)
	else
		timerTympanicTantrumCD:Start(60 - delay)
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if not cleanup then DBM:FireCustomEvent("DBM_EncounterEnd", 33293, "XT-002 Deconstructor", wipe) end
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(62776, 312586, 312939) then
		timerTympanicTantrumCast:Start()
		timerTympanicTantrumCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(62775, 312587, 312940) and args.auraType == "DEBUFF" then
		timerTympanicTantrum:Start()
	elseif args:IsSpellID(63018, 65121, 312588, 312941) then
		if args:IsPlayer() then
			specWarnLightBomb:Show()
			specWarnLightBomb:Play("runout")
			yellLightBomb:Yell()
			yellLightBombFades:Countdown(312941)
		end
		if self.Options.SetIconOnLightBombTarget then
			self:SetIcon(args.destName, 7)
		end
		warnLightBomb:Show(args.destName)
		timerLightBomb:Start(args.destName)
		if self.Options.LightBombPlate then
			DBM.Nameplate:Show(args.destGUID, 312941)
		end
	elseif args:IsSpellID(63024, 64234, 312590, 312943) then
		if args:IsPlayer() then
			specWarnGravityBomb:Show()
			specWarnGravityBomb:Play("runout")
			yellGravityBomb:Yell()
			yellGravityBombFades:Countdown(spellId)
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(30)
			end
		end
		if self.Options.SetIconOnGravityBombTarget then
			self:SetIcon(args.destName, 8)
		end
		warnGravityBomb:Show(args.destName)
		timerGravityBomb:Start(args.destName)
		if self.Options.GravityBombPlate then
			DBM.Nameplate:Show(args.destGUID, 312943)
		end
	elseif args:IsSpellID(312945, 63849) then
		timerHeart:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if args:IsSpellID(63018, 65121, 312588, 312941) then
		if args:IsPlayer() then
			DBM.RangeCheck:Hide()
		end
		if self.Options.SetIconOnLightBombTarget then
			self:RemoveIcon(args.destName)
		end
		if args:IsPlayer() then
			yellLightBombFades:Cancel()
		end
		if self.Options.LightBombPlate then
			DBM.Nameplate:Hide(args.destGUID, 312941)
		end
	elseif args:IsSpellID(63024, 64234, 312590, 312943) then
		if args:IsPlayer() then
			DBM.RangeCheck:Hide()
		end
		if self.Options.SetIconOnGravityBombTarget then
			self:RemoveIcon(args.destName)
		end
		if self.Options.GravityBombPlate then
			DBM.Nameplate:Hide(args.destGUID, 312943)
		end
		if args:IsPlayer() then
			yellGravityBombFades:Cancel()
		end
	elseif args:IsSpellID(312945, 63849) then
		timerHeart:Stop()
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 64208 or spellId == 64206) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnConsumption:Show()
		specWarnConsumption:Play("runaway")
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE
end
loadModule(pack.modId, pack.private)
end

-- IronCouncil.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("IronCouncil", addon)
local L = mod:GetLocalizedStrings()
local CL = DBM_COMMON_L

mod:SetRevision("20261219000000")

mod:SetCreatureID(32857, 32867, 32927)
mod:RegisterCombat("combat",32857, 32867, 32927)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterEvents(
	"SPELL_CAST_START 312766 312770 312417 312413 61920 312780 312427 63479 61879 312783 312430 63483 61915 312769 312416 61903 63493 312775 312774 312421 62274 63489 312779 312778 312425 312426 62273 61973 64321 61974 63495 61912 63494",
	"SPELL_AURA_APPLIED 312769 312416 61903 63493 312424 312777 62269 63490 312775 312774 312421 62274 63489 312771 312772 312418 312419 64637 61888 312786 312785 312432 312433 63486 61887 312770 312417 63495 61912 63494 63483 61915",
	"SPELL_CAST_SUCCESS 312777 312424 63490 62269 312781 312428 61869 63481",
	"UNIT_DIED"
)

mod:SetBossHealthInfo(
	32867, L.Steelbreaker,
	32927, L.RunemasterMolgeim,
	32857, L.StormcallerBrundir
)

local warnSupercharge			= mod:NewSpellAnnounce(312766, 3)

local warnChainlight			= mod:NewSpellAnnounce(312780, 2, nil, false, 2)
local timerOverload				= mod:NewCastTimer(6, 312782, nil, nil, nil, 2)
local timerLightningWhirl		= mod:NewCastTimer(5, 312784, nil, nil, nil, 4, nil, CL.INTERRUPT_ICON)
local specwarnLightningTendrils	= mod:NewSpecialWarningRun(312786, nil, nil, nil, 4, 2)
local timerLightningTendrils	= mod:NewBuffActiveTimer(27, 312786, nil, nil, nil, 6)
local specwarnOverload			= mod:NewSpecialWarningRun(312782, nil, nil, nil, 4, 2)
local specWarnLightningWhirl	= mod:NewSpecialWarningInterrupt(63483, "HasInterrupt", nil, nil, 1, 2)
mod:AddBoolOption("AlwaysWarnOnOverload", false, "announce")
mod:AddBoolOption("PlaySoundOnOverload", true)
mod:AddBoolOption("PlaySoundLightningTendrils", true)

local warnFusionPunch			= mod:NewSpellAnnounce(312769, 4)
local timerFusionPunchCast		= mod:NewCastTimer(3, 312769, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerFusionPunchActive	= mod:NewTargetTimer(4,312769, nil, nil, nil, 5, nil, CL.TANK_ICON)
local warnOverwhelmingPower		= mod:NewTargetAnnounce(312772, 2)
local timerOverwhelmingPower	= mod:NewTargetTimer(25, 312772, nil, nil, nil, 5, nil, CL.TANK_ICON)
local warnStaticDisruption		= mod:NewTargetAnnounce(312770, 3)
local timerStaticDisruption		= mod:NewNextTimer(32, 312770, nil,nil, nil, 5)
mod:AddSetIconOption("SetIconOnOverwhelmingPower", 61888, false, false, {8})
mod:AddSetIconOption("SetIconOnStaticDisruption", 312770, false, false, {1, 2, 3, 4, 5, 6, 7})

local timerShieldofRunes		= mod:NewBuffActiveTimer(15, 312775)
local warnRuneofPower			= mod:NewTargetAnnounce(61973, 2)
local warnRuneofDeath			= mod:NewSpellAnnounce(312777, 2)
local warnShieldofRunes			= mod:NewSpellAnnounce(312774, 2)
local warnRuneofSummoning		= mod:NewSpellAnnounce(312778, 3)
local specwarnRuneofDeath		= mod:NewSpecialWarningMove(312777, nil, nil, nil, 1, 2)
local specWarnRuneofShields		= mod:NewSpecialWarningDispel(63967, "MagicDispeller", nil, nil, 1, 2)
local timerRuneofDeathDura		= mod:NewNextTimer(35, 312777, nil, nil, nil, 3)
local timerRuneofPower			= mod:NewCDTimer(35, 61973, nil, nil, nil, 5)

mod:AddBoolOption("PlaySoundDeathRune", true, "announce")

local enrageTimer				= mod:NewBerserkTimer(900)

local disruptTargets = {}
local disruptIcon = 7

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 32857, "IronCouncil")
	enrageTimer:Start()
	timerRuneofPower:Start(21)
	table.wipe(disruptTargets)
	disruptIcon = 7
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 32857, "IronCouncil", wipe)
	DBM.RangeCheck:Hide()
end

function mod:RuneTarget(targetname)
	if not targetname then return end
		warnRuneofPower:Show(targetname)
end

local function warnStaticDisruptionTargets()
	warnStaticDisruption:Show(table.concat(disruptTargets, "<, >"))
	table.wipe(disruptTargets)
	disruptIcon = 7
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(312766, 312413, 61920) then
		warnSupercharge:Show()
	elseif args:IsSpellID(312780, 312427, 63479, 61879) then
		warnChainlight:Show()
	elseif args:IsSpellID(312783, 312430, 63483, 61915) then
		timerLightningWhirl:Start()
	elseif args:IsSpellID(312769, 312416, 61903, 63493) then
		warnFusionPunch:Show()
		timerFusionPunchCast:Start()
	elseif args:IsSpellID(312775, 312774, 312421, 62274, 63489) then
		warnShieldofRunes:Show()
	elseif args:IsSpellID(312779, 312778, 312425, 312426, 62273) then
		warnRuneofSummoning:Show()
	elseif args:IsSpellID(312770, 312417, 63495, 61912, 63494) then
		timerStaticDisruption:Start()
	elseif args:IsSpellID(61973, 64321, 61974) then
			self:ScheduleMethod(0.1, "RuneTarget")
			timerRuneofPower:Start()
	end
end

function mod:UNIT_DIED(args)
	if args.destName == L.StormcallerBrundir then
        timerRuneofPower:Start(25)
        timerRuneofDeathDura:Start(25)
        timerShieldofRunes:Start(27)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(312777, 312424, 63490, 62269) then
		warnRuneofDeath:Show()
		timerRuneofDeathDura:Start()
	elseif args:IsSpellID(312781, 312428, 61869, 63481) then
		timerOverload:Start()
		if self.Options.AlwaysWarnOnOverload or UnitName("target") == L.StormcallerBrundir then
			specwarnOverload:Show()
			specwarnOverload:Play("justrun")
			if self.Options.PlaySoundOnOverload then
				DBM:PlaySoundFile("Sound\\Creature\\HoodWolf\\HoodWolfTransformPlayer01.wav")
			end
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(312769, 312416, 61903, 63493) then
		timerFusionPunchActive:Start(args.destName)
	elseif args:IsSpellID(312424, 312777, 62269, 63490) then
		if args:IsPlayer() then
			specwarnRuneofDeath:Show()
			specwarnRuneofDeath:Play("runaway")
			if self.Options.PlaySoundDeathRune then
				DBM:PlaySoundFile("Sound\\Creature\\HoodWolf\\HoodWolfTransformPlayer01.wav")
			end
		end
	elseif args:IsSpellID(312775, 312774, 312421, 62274, 63489) and not args:IsDestTypePlayer() then
		timerShieldofRunes:Start()
		specWarnRuneofShields:Show(args.destName)
		specWarnRuneofShields:Play("dispelboss")
	elseif args:IsSpellID(312771, 312772, 312418, 312419, 64637, 61888) then
		warnOverwhelmingPower:Show(args.destName)
		if mod:IsDifficulty("heroic10") then
			timerOverwhelmingPower:Start(60, args.destName)
		else
			timerOverwhelmingPower:Start(35, args.destName)
		end

		if self.Options.SetIconOnOverwhelmingPower then
			if mod:IsDifficulty("heroic10") then
				self:SetIcon(args.destName, 8, 60)
			else
				self:SetIcon(args.destName, 8, 35)
			end
		end
	elseif args:IsSpellID(312786, 312785, 312432, 312433, 63486, 61887) then
		timerLightningTendrils:Start()
		specwarnLightningTendrils:Show()
		specwarnLightningTendrils:Play("justrun")
		if self.Options.PlaySoundLightningTendrils then
			DBM:PlaySoundFile("Sound\\Creature\\HoodWolf\\HoodWolfTransformPlayer01.wav")
		end
	elseif args:IsSpellID(312770, 312417, 63495, 61912, 63494) then
		disruptTargets[#disruptTargets + 1] = args.destName
		if self.Options.SetIconOnStaticDisruption then
			self:SetIcon(args.destName, disruptIcon, 20)
			disruptIcon = disruptIcon - 1
		end
		self:Unschedule(warnStaticDisruptionTargets)
		self:Schedule(0.3, warnStaticDisruptionTargets)
	elseif args:IsSpellID(63483, 61915) then
		timerLightningWhirl:Start()
		if self:CheckInterruptFilter(args.destGUID, false, true) then
			specWarnLightningWhirl:Show(args.destName)
			specWarnLightningWhirl:Play("kickcast")
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Kologarn.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Kologarn", addon)
local L = mod:GetLocalizedStrings()
local CL = DBM_COMMON_L
local bband = bit.band
mod:SetRevision("20261219000000")

mod:SetCreatureID(32930, 32933, 32934)
mod:RegisterCombat("combat", 32930, 32933, 32934)
mod:SetUsedIcons(5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 64003",
	"SPELL_AURA_APPLIED 312758 312757 312760 312407 312405 312404 64290 64292 312748 312395 64002 63355",
	"SPELL_AURA_APPLIED_DOSE 312758 312757 312760 312407 312405 312404 64290 64292 312748 312395 64002 63355",
	"SPELL_AURA_REMOVED 312758 312757 312760 312407 312405 312404 64290 64292",
	"SPELL_DAMAGE 312399 312752 63783 63982 312412 312765 63346 63976",

	"UNIT_DIED"
)
mod:RegisterEvents(
	"CHAT_MSG_RAID_BOSS_WHISPER"
)

mod:SetBossHealthInfo(
	32930, L.Health_Body,
	32934, L.Health_Right_Arm,
	32933, L.Health_Left_Arm
)

local warnFocusedEyebeam		= mod:NewTargetAnnounce(312765, 3)
local warnGrip					= mod:NewTargetAnnounce(312757, 2)
local warnCrunchArmor			= mod:NewTargetAnnounce(312748, 2, nil, "Tank")

local specWarnCrunchArmor2		= mod:NewSpecialWarningStack(312748, nil, 2, nil, 2, 1, 6)
local specWarnEyebeam			= mod:NewSpecialWarningYou(312765, nil, nil, nil, 4, 2)
local yellBeam					= mod:NewYell(63346)

local timerCrunch10             = mod:NewTargetTimer(6, 312395)
local timerNextSmash			= mod:NewCDTimer(20.4, 64003, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerNextShockwave		= mod:NewCDTimer(23, 312752)
local timerNextEyebeam			= mod:NewCDTimer(18.2, 63346, nil, nil, nil, 3)
local timerNextGrip				= mod:NewCDTimer(20, 64292, nil, nil, nil, 3)
local timerRespawnLeftArm		= mod:NewTimer(48, "timerLeftArm", nil, nil, nil, 1)
local timerRespawnRightArm		= mod:NewTimer(48, "timerRightArm", nil, nil, nil, 1)
local timerTimeForDisarmed		= mod:NewTimer(10, "achievementDisarmed")

mod:AddSetIconOption("SetIconOnGripTarget", 64292, true, false, {7, 6, 5})
mod:AddSetIconOption("SetIconOnEyebeamTarget", 63346, true, false, {8})

mod.vb.disarmActive = false
mod.vb.gripIcon = 7

local function armReset(self)
	self.vb.disarmActive = false
end

function mod:OnCombatStart(delay)
	self.vb.disarmActive = false
	DBM:FireCustomEvent("DBM_EncounterStart", 32930, "Kologarn")
	timerNextSmash:Start(10-delay)
	timerNextEyebeam:Start(11-delay)
	timerNextShockwave:Start(15.7-delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 32930, "Kologarn", wipe)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 64003 then
		timerNextSmash:Start()
	end
end

function mod:UNIT_DIED(args)
	if self:GetCIDFromGUID(args.destGUID) == 32934 then
		timerRespawnRightArm:Start()
		timerNextGrip:Cancel()
		if not self.vb.disarmActive then
			self.vb.disarmActive = true
			timerTimeForDisarmed:Start(12)
			self:Schedule(12, armReset, self)
		end
	elseif self:GetCIDFromGUID(args.destGUID) == 32933 then
		timerRespawnLeftArm:Start()
		timerNextShockwave:Cancel()
		if not self.vb.disarmActive then
			self.vb.disarmActive = true
			timerTimeForDisarmed:Start(12)
			self:Schedule(12, armReset, self)
		end
	end
end

function mod:SPELL_DAMAGE(_, _, _, _, _, destFlags, spellId)
	if bband(destFlags, COMBATLOG_OBJECT_TYPE_PLAYER) == 0 then return end
	if spellId == 312399 or spellId == 312752 or spellId == 63783 or spellId == 63982 then
		if self:AntiSpam(2, 312752) then timerNextShockwave:Start() end
	elseif spellId == 312412 or spellId == 312765 or spellId == 63346 or spellId == 63976 then
		if self:AntiSpam(12, 63346) then timerNextEyebeam:Start() end
		if bband(destFlags, COMBATLOG_OBJECT_AFFILIATION_MINE) == 0 or not self:AntiSpam(2, "beamDamage") then return end
		specWarnEyebeam:Show()
	end
end

function mod:CHAT_MSG_RAID_BOSS_WHISPER(msg)
	if self:IsInCombat() and msg:find(L.FocusedEyebeam) then
		if self:AntiSpam(12, 63346) then timerNextEyebeam:Start() end
		specWarnEyebeam:Show()
		specWarnEyebeam:Play("justrun")
		specWarnEyebeam:ScheduleVoice(1, "keepmove")
		yellBeam:Yell()
	end
end

function mod:OnSync(msg, target)
	if msg == "EyeBeamOn" then
		if self:AntiSpam(12, 63346) then timerNextEyebeam:Start() end
		warnFocusedEyebeam:Show(target)
		if target == UnitName("player") then
			specWarnEyebeam:Show()
			if self.Options.PlaySoundOnEyebeam then
				DBM:PlaySoundFile("Sound\\Creature\\HoodWolf\\HoodWolfTransformPlayer01.wav")
			end
		end
		if self.Options.SetIconOnEyebeamTarget then
			self:SetIcon(target, 8, 8)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(312758, 312757, 312760, 312407, 312405, 312404, 64290, 64292) then
		if args.event == "SPELL_AURA_APPLIED_DOSE" then return end
		if self:AntiSpam(1, 64292) then
			timerNextGrip:Start()
			self.vb.gripIcon = 7
		end
		if self.Options.SetIconOnGripTarget and self.vb.gripIcon >= 5 then
			self:SetIcon(args.destName, self.vb.gripIcon, 10)
			self.vb.gripIcon = self.vb.gripIcon - 1
		end
		warnGrip:Show(args.destName)
	elseif args:IsSpellID(312748, 312395, 64002, 63355) then
		if self:IsDifficulty("heroic10") then timerCrunch10:Start(args.destName) end
		local amount = args.amount or 1
		if amount >= 2 and args:IsSpellID(312748, 64002) and args:IsPlayer() then
			specWarnCrunchArmor2:Show(amount)
			specWarnCrunchArmor2:Play("stackhigh")
		else
			warnCrunchArmor:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(312758, 312757, 312760, 312407, 312405, 312404, 64290, 64292) then
		if self.Options.SetIconOnGripTarget then self:RemoveIcon(args.destName) end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Auriaya.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Auriaya", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")

mod:SetCreatureID(33515)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 64678 64389 312600 312953 64386 312602 312955 64688 64422 312601 312954",
	"SPELL_AURA_APPLIED 64396 312603 312956 64455 312619 312972",
	"SPELL_DAMAGE 64459 64675 312610 312963",
	"SPELL_MISSED 64459 64675 312610 312963",
	"UNIT_DIED"
)

local warnSwarm 		= mod:NewTargetAnnounce(312956, 2)
local warnFearSoon	 	= mod:NewSoonAnnounce(312955, 1)
local warnCatDied 		= mod:NewAnnounce("WarnCatDied", 3, 312972)
local warnCatDiedOne	= mod:NewAnnounce("WarnCatDiedOne", 3, 312972)

local specWarnFear		= mod:NewSpecialWarningSpell(312955, nil, nil, nil, 2, 2)
local specWarnBlast		= mod:NewSpecialWarningInterrupt(64389, "HasInterrupt", nil, 2, 1, 2)
local specWarnVoid 		= mod:NewSpecialWarningMove(312971, nil, nil, nil, 1, 2)
local specWarnSonic		= mod:NewSpecialWarningMoveTo(312954, nil, nil, nil, 2, 2)
local specWarnCat		= mod:NewSpecialWarningAddsCustom(312972, nil, nil, nil, 2, 2)

local enrageTimer		= mod:NewBerserkTimer(600)
local timerDefender 	= mod:NewTimer(30, "timerDefender", 64455, nil, nil, 1)
local timerFear			= mod:NewCastTimer(312955, nil, nil, nil, 4)
local timerNextFear 	= mod:NewNextTimer(35.5, 312955, nil, nil, nil, 4)
local timerNextSwarm 	= mod:NewNextTimer(36, 312956, nil, nil, nil, 1)
local timerNextSonic 	= mod:NewNextTimer(25, 312954, nil, nil, nil, 2)
local timerSonic		= mod:NewCastTimer(312954, nil, nil, nil, 2)

mod.vb.catLives = 9
mod.vb.DefenderCount = 0
function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 33515, "Auriaya")
	self.vb.catLives = 9
	enrageTimer:Start(-delay)
	timerNextFear:Start(40-delay)
	timerNextSonic:Start(60-delay)
	timerDefender:Start(60-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 33515, "Auriaya", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(64678, 64389, 312600, 312953) then
		specWarnBlast:Show(args.sourceName)
		specWarnBlast:Play("kickcast")
	elseif args:IsSpellID(64386, 312602, 312955) then
		specWarnFear:Show()
		specWarnFear:Play("fearsoon")
		timerFear:Start()
		timerNextFear:Schedule(2)
		warnFearSoon:Schedule(34)
	elseif args:IsSpellID(64688, 64422, 312601, 312954) then
		specWarnSonic:Show(TANK)
		specWarnSonic:Play("gathershare")
		timerSonic:Start()
		timerNextSonic:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(64396, 312603, 312956) then
		warnSwarm:Show(args.destName)
		timerNextSwarm:Start()
	elseif args:IsSpellID(64455, 312619, 312972) then
		specWarnCat:Show(args.destName)
		DBM.BossHealth:AddBoss(34035, L.Defender:format(9))
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 64459 or spellId == 64675 or spellId == 312610 or spellId == 312963) and destGUID == UnitGUID("player") and self:AntiSpam(3) then
		specWarnVoid:Show()
		specWarnVoid:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 34035 then
		self.vb.catLives = self.vb.catLives - 1
		if self.vb.catLives > 0 then
			if self.vb.catLives == 1 then
				warnCatDiedOne:Show()
				timerDefender:Start()
			else
				warnCatDied:Show(self.vb.catLives)
				timerDefender:Start()
			end
			if self.Options.HealthFrame then
				DBM.BossHealth:RemoveBoss(34035)
				DBM.BossHealth:AddBoss(34035, L.Defender:format(self.vb.catLives))
			end
		else
			if self.Options.HealthFrame then
				DBM.BossHealth:RemoveBoss(34035)
			end
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Mimiron.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Mimiron", addon)
local L = mod:GetLocalizedStrings()
local CL  = DBM_COMMON_L

mod:SetRevision("20261219000000")

mod:SetCreatureID(33670, 33651, 33432)
mod:SetModelID(33350)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("yell", L.YellPull)
mod:RegisterCombat("yell", L.YellHardPull)
mod:RegisterKill("yell", L.YellKilled)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL",
	"CHAT_MSG_LOOT"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 63631 312439 312792 64529 62997 312437 312790 64570 312434 312787 64623 64383",
	"SPELL_CAST_SUCCESS 63027 63667 63016 312789 63414 312794 312441 65192 312440 312793 63041 64402 64064 63681 63036 65034"
	,
	"SPELL_AURA_APPLIED 63666 65026 312347 312435 312700 312788 63041 64402 64064 63681 63036 65034 64529 62997 312437 312790 64616"
	,
	"SPELL_AURA_REMOVED 63666 65026 312347 312435 312700 312788",
	"UNIT_SPELLCAST_CHANNEL_STOP boss1 boss2 boss3 boss4",
	"UNIT_SPELLCAST_SUCCEEDED boss1 boss2 boss3 boss4"
)

mod:AddRangeFrameOption("6")
mod:AddBoolOption("RangeFrame")

local timerP1toP2 = mod:NewTimer(41, "TimeToPhase2", 312813, nil, nil, 6)
local timerP2toP3 = mod:NewTimer(22, "TimeToPhase3", 312813, nil, nil, 6)
local timerP3toP4 = mod:NewTimer(27, "TimeToPhase4", 312813, nil, nil, 6)
local enrage      = mod:NewBerserkTimer(900)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1) .. ": " .. L.MobPhase1)
local blastWarn = mod:NewTargetNoFilterAnnounce(312790, 4, nil, "Tank|Healer")
local shellWarn = mod:NewTargetNoFilterAnnounce(312788, 2, nil, "Healer")

local warnShockBlast  = mod:NewSpecialWarningRun(63631, "Melee", nil, nil, 4, 2)
local warnPlasmaBlast = mod:NewSpecialWarningDefensive(64529, nil, nil, nil, 1, 2)

local timerProximityMines = mod:NewNextTimer(12.5, 312789, nil, nil, nil, 3)
local timerShell          = mod:NewCDTimer(6, 312788, nil, "Healer", 2, 5, nil, CL.HEALER_ICON)
local timerPlasmaBlastCD  = mod:NewCDTimer(30, 312790, nil, nil, 2, 5, nil, CL.TANK_ICON)
local timerShockBlast     = mod:NewCastTimer(4, 312792, nil, nil, nil, 2, nil, CL.DEADLY_ICON)
local timerShockBlastCD   = mod:NewCDTimer(40, 312792, nil, nil, nil, 2, nil, CL.DEADLY_ICON)
local timerNextShockblast = mod:NewNextTimer(34, 312792, nil, nil, nil, 2, nil, CL.DEADLY_ICON)

mod:AddSetIconOption("SetIconOnNapalm", 65026, false, false, { 1, 2, 3, 4, 5, 6, 7 })
mod:AddSetIconOption("SetIconOnPlasmaBlast", 64529, false, false, { 8 })

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2) .. ": " .. L.MobPhase2)
local specwarnDarkGlare    = mod:NewSpecialWarningDodge(63293, nil, nil, nil, 4, 2)
local specWarnRocketStrike = mod:NewSpecialWarningDodge(64402, nil, nil, nil, 2, 2)

local timerSpinUp         = mod:NewCastTimer(4, 312794, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local timerRocketStrikeCD = mod:NewCDTimer(20, 63631, nil, nil, nil, 3)
local timerDarkGlareCast  = mod:NewCastTimer(10, 63274, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local timerNextDarkGlare  = mod:NewNextTimer(37, 63274, nil, nil, nil, 3, nil, CL.DEADLY_ICON)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3) .. ": " .. L.MobPhase3)
local lootannounce  = mod:NewAnnounce("MagneticCore", 1, 64444, nil, nil, nil, 64444)
local warnBombSpawn = mod:NewAnnounce("WarnBombSpawn", 3, 63811, nil, nil, nil, 63811)

local timerBombBotSpawn = mod:NewCDTimer(15, 63811, nil, nil, nil, 2)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(4) .. ": " .. L.MobPhase4)
local timerSelfRepair = mod:NewCastSourceTimer(15, 312460, nil, nil, nil, 7, nil, CL.IMPORTANT_ICON)
mod:AddBoolOption("HealthFramePhase4", true)

mod:AddTimerLine(L.HARD_MODE)
local warnFlamesSoon = mod:NewSoonAnnounce(64566, 1)

local timerHardmode   = mod:NewTimer(610, "TimerHardmode", 312812)
local timerNextFlames = mod:NewNextTimer(28, 312803, nil, nil, nil, 7, nil, CL.IMPORTANT_ICON)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1) .. ": " .. L.MobPhase1 .. " " .. L.HARD_MODE)
local timerNextFlameSuppressant = mod:NewNextTimer(10, 312793, nil, "Melee", nil, 3)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2) .. ": " .. L.MobPhase2 .. " " .. L.HARD_MODE)
local warnFrostBomb = mod:NewSpecialWarningDodge(64623, nil, nil, nil, 2, 2)

local timerNextFrostBomb    = mod:NewNextTimer(60, 64623, nil, nil, nil, 3, nil, CL.HEROIC_ICON)
local timerFlameSuppressant = mod:NewCastTimer(71, 312793, nil, nil, nil, 3)
local timerBombExplosion    = mod:NewCastTimer(15, 312804, nil, nil, nil, 3)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3) .. ": " .. L.MobPhase3 .. " " .. L.HARD_MODE)
local specWarnDeafeningSiren = mod:NewSpecialWarningMove(64616, nil, nil, nil, 1, 2)

mod:GroupSpells(63274, 63293)
mod:GroupSpells(64623, 65333)

mod.vb.hardmode = false
local napalmShellIcon = 7
local spinningUp = DBM:GetSpellInfo(312794)
local lastSpinUp = 0
mod.vb.is_spinningUp = false
local napalmShellTargets = {}

local function ResetRange(self)
	if self.Options.RangeFrame then
		DBM.RangeCheck:DisableBossMode()
	end
end

local function warnNapalmShellTargets(self)
	shellWarn:Show(table.concat(napalmShellTargets, "<, >"))
	table.wipe(napalmShellTargets)
	napalmShellIcon = 7
end

local function Flames(self)
	timerNextFlames:Start()
	self:Schedule(28, Flames, self)
	warnFlamesSoon:Schedule(18)
	warnFlamesSoon:Schedule(23)
end

local function BombBot(self)
	if self.vb.phase == 3 then
		timerBombBotSpawn:Start()
		self:Schedule(15, BombBot, self)
	end
end

local function show_warning_for_spinup(self)
	if self.vb.is_spinningUp then
		specwarnDarkGlare:Show()
		specwarnDarkGlare:Play("watchstep")
		specwarnDarkGlare:ScheduleVoice(1, "keepmove")
	end
end

local function Mine(self)
	if self.vb.phase == 4 or self.vb.phase == 1 then
		timerProximityMines:Start(38)
		self:Schedule(38, Mine, self)
	end
end

local function NextPhase(self)
	self:NextStage()
	if self.vb.phase == 1 then
		if self.Options.HealthFrame then
			DBM.BossHealth:Clear()
			DBM.BossHealth:AddBoss(33432, L.MobPhase1)
		end
	elseif self.vb.phase == 2 then
		timerNextShockblast:Stop()
		timerFlameSuppressant:Stop()
		timerP1toP2:Start()
		timerProximityMines:Stop()
		timerPlasmaBlastCD:Stop()
		self:Unschedule(Mine)
		timerNextDarkGlare:Start(73)
		if self.Options.HealthFrame then
			DBM.BossHealth:Clear()
			DBM.BossHealth:AddBoss(33651, L.MobPhase2)
		end
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
		if self.vb.hardmode then
			timerNextFrostBomb:Start(76)
		end
	elseif self.vb.phase == 3 then
		timerDarkGlareCast:Cancel()
		timerNextDarkGlare:Cancel()
		timerNextFrostBomb:Cancel()
		timerP2toP3:Start()
		timerBombBotSpawn:Start(32)
		self:Schedule(32, BombBot, self)
		if self.Options.HealthFrame then
			DBM.BossHealth:Clear()
			DBM.BossHealth:AddBoss(33670, L.MobPhase3)
		end

	elseif self.vb.phase == 4 then
		timerBombBotSpawn:Cancel()
		self:Unschedule(BombBot)
		timerP3toP4:Start()
		timerProximityMines:Start(34)
		timerNextDarkGlare:Start(59.8)
		timerNextShockblast:Start(75)
		if self.vb.hardmode then
			timerNextFrostBomb:Start(29)
		end
		if self.Options.HealthFramePhase4 or self.Options.HealthFrame then
			DBM.BossHealth:Show(L.name)
			DBM.BossHealth:AddBoss(33670, L.MobPhase3)
			DBM.BossHealth:AddBoss(33651, L.MobPhase2)
			DBM.BossHealth:AddBoss(33432, L.MobPhase1)
		end
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 33670, "Mimiron")
	self.vb.phase = 0
	self.vb.hardmode = false
	enrage:Start(-delay)
	NextPhase(self)
	self.vb.is_spinningUp = false
	napalmShellIcon = 7
	table.wipe(napalmShellTargets)
	timerPlasmaBlastCD:Start(-delay)
	timerShockBlastCD:Start(28 - delay)
	timerProximityMines:Start()
	self:Schedule(12.5, Mine, self)

	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(6)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 33670, "Mimiron", wipe)
	DBM.BossHealth:Hide()
	timerBombBotSpawn:Cancel()
	self:Unschedule(BombBot)
	self:Unschedule(Flames)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:UNIT_SPELLCAST_CHANNEL_STOP(_, spellName)
	if spellName == spinningUp and GetTime() - lastSpinUp < 3.9 then
		self.vb.is_spinningUp = false
		self:SendSync("SpinUpFail")
	end
end

function mod:CHAT_MSG_LOOT(msg)
	local player, itemID = msg:match(L.LootMsg)
	if player and itemID and tonumber(itemID) == 46029 and self:IsInCombat() then
		player = DBM:GetUnitFullName(player) or UnitName("player")
		self:SendSync("LootMsg", player)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(63631, 312439, 312792) then
		warnShockBlast:Show()
		warnShockBlast:Play("runout")
		timerShockBlast:Start()
		timerNextShockblast:Start()
		if self.Options.RangeFrame then

		end
	elseif args:IsSpellID(64529, 62997, 312437, 312790) then
		timerPlasmaBlastCD:Start()
		local tanking, status = UnitDetailedThreatSituation("player", "boss1")
		if tanking or (status == 3) then
			warnPlasmaBlast:Show()
			warnPlasmaBlast:Play("defensive")
		end
	elseif args:IsSpellID(64570, 312434, 312787) then
		timerFlameSuppressant:Start()
	elseif args:IsSpellID(64623) then
		warnFrostBomb:Show()
		timerBombExplosion:Start()
		timerNextFrostBomb:Start()
	elseif args:IsSpellID(64383) then
		timerSelfRepair:Start(args.sourceName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(63666, 65026, 312347, 312435, 312700, 312788) and args:IsDestTypePlayer() then
		napalmShellTargets[#napalmShellTargets + 1] = args.destName
		timerShell:Start()
		if self.Options.SetIconOnNapalm then
			self:SetIcon(args.destName, napalmShellIcon, 6)
		end
		napalmShellIcon = napalmShellIcon - 1
		self:Unschedule(warnNapalmShellTargets)
		self:Schedule(0.3, warnNapalmShellTargets, self)
	elseif args:IsSpellID(63041, 64402, 64064, 63681, 63036, 65034) then
		timerRocketStrikeCD:Start()
	elseif args:IsSpellID(64529, 62997, 312437, 312790) then
		blastWarn:Show(args.destName)
		if self.Options.SetIconOnPlasmaBlast then
			self:SetIcon(args.destName, 8, 6)
		end
	elseif args.spellId == 64616 and args:IsPlayer() then
		specWarnDeafeningSiren:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(63027, 63667, 63016, 312789) then
		timerProximityMines:Start()
	elseif args:IsSpellID(63414, 312794, 312441) then
		self.vb.is_spinningUp = true
		timerSpinUp:Start()
		timerDarkGlareCast:Schedule(4)
		timerNextDarkGlare:Schedule(19)
		DBM:Schedule(0.15, show_warning_for_spinup, self)
		lastSpinUp = GetTime()
	elseif args:IsSpellID(65192, 312440, 312793) then
		timerNextFlameSuppressant:Start()
	elseif args:IsSpellID(63041, 64402, 64064, 63681, 63036, 65034) then
		timerRocketStrikeCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(63666, 65026, 312347, 312435, 312700, 312788) then
		if self.Options.SetIconOnNapalm then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellPhase2 or msg:find(L.YellPhase2) then
		self:SendSync("Phase2")
	elseif msg == L.YellPhase3 or msg:find(L.YellPhase3) then
		self:SendSync("Phase3")

	elseif msg == L.YellPhase4 or msg:find(L.YellPhase4) then
		self:SendSync("Phase4")
	elseif msg == L.YellHardPull or msg:find(L.YellHardPull) then
		timerHardmode:Start()
		enrage:Stop()
		self.vb.hardmode = true
		timerNextFlames:Start(1.5)
		self:Schedule(1.5, Flames, self)
		warnFlamesSoon:Schedule(1)
		timerPlasmaBlastCD:Start(28)
		timerFlameSuppressant:Start(69)
		timerProximityMines:Start(21)
		timerNextShockblast:Start(37)
	elseif (msg == L.YellKilled or msg:find(L.YellKilled)) then
		enrage:Stop()
		timerHardmode:Stop()
		timerNextFlames:Stop()
		self:Unschedule(Flames)
		timerNextFrostBomb:Stop()
		timerNextDarkGlare:Stop()
		warnFlamesSoon:Cancel()
		warnFlamesSoon:Cancel()
		timerDarkGlareCast:Stop()
		timerNextDarkGlare:Stop()
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(_, spellName)
	if spellName == GetSpellInfo(34098) then
		self.vb.phase = self.vb.phase + 1
		if self.vb.phase == 2 then
			timerNextShockblast:Stop()
			timerProximityMines:Stop()
			timerFlameSuppressant:Stop()

			timerPlasmaBlastCD:Stop()
			timerP1toP2:Start()
			if self.Options.RangeFrame then
				DBM.RangeCheck:Hide()
			end
			timerRocketStrikeCD:Start(63)
			timerNextDarkGlare:Start(78)
			if self.vb.hardmode then
				timerNextFrostBomb:Start(94)
			end
		elseif self.vb.phase == 3 then
			timerDarkGlareCast:Stop()
			timerNextDarkGlare:Stop()
			timerNextFrostBomb:Stop()
			timerRocketStrikeCD:Stop()
			timerP2toP3:Start()
		elseif self.vb.phase == 4 then
			timerNextFlames:Stop()
			timerNextFlames:Start()
			timerP3toP4:Start()
			if self.vb.hardmode then
				timerNextFrostBomb:Start(32)
			end
			timerRocketStrikeCD:Start(50)
			timerNextDarkGlare:Start(59.8)
			timerNextShockblast:Start(81)
		end
	elseif spellName == GetSpellInfo(64402) or spellName == GetSpellInfo(65034) then
		specWarnRocketStrike:Show()
		specWarnRocketStrike:Play("watchstep")
		timerRocketStrikeCD:Start()
	end
end

function mod:OnSync(event, args)
	if event == "SpinUpFail" then
		self.vb.is_spinningUp = false
		timerSpinUp:Cancel()
		timerDarkGlareCast:Cancel()
		timerNextDarkGlare:Cancel()
		specwarnDarkGlare:Cancel()
	elseif event == "Phase2" and self.vb.phase == 1 then
		NextPhase(self)
	elseif event == "Phase3" and self.vb.phase == 2 then
		NextPhase(self)
	elseif event == "Phase4" and self.vb.phase == 3 then
		NextPhase(self)
	elseif event == "LootMsg" and args and self:AntiSpam(2, 1) then
		lootannounce:Show(args)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Freya.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Freya", addon)
local L = mod:GetLocalizedStrings()
local CL = DBM_COMMON_L

mod:SetRevision("20261219000000")

mod:SetCreatureID(32906)
mod:RegisterCombat("combat", 32906)
mod:RegisterKill("yell", L.YellKill)
mod:SetUsedIcons(4, 5, 6, 7, 8)
mod.respawnTime = 20

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 62437 62859 312489 312842",
	"SPELL_CAST_SUCCESS 312883 63571 62589 312527 312880 62566 63601",
	"SPELL_AURA_APPLIED 62861 62438 312490 312507 312843 312860 62451 62865 312535 312888",
	"SPELL_AURA_REMOVED 62519 312486 312839 62861 62438 312490 312507 312843 312860",
	"UNIT_DIED"
)
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnPhase2			= mod:NewPhaseAnnounce(2, 3)
local warnSimulKill			= mod:NewAnnounce("WarnSimulKill", 1)
local warnFury				= mod:NewTargetAnnounce(312880, 2)
local warnRoots				= mod:NewTargetAnnounce(312860, 2)

local specWarnnLifebinderSoon = mod:NewAnnounce("WarnLifebinderSoon", 2, 62568)
local specWarnEonarsGift    = mod:NewSpecialWarning("EonarsGift", nil, nil, nil, 3, 2, nil, nil, 62568)
local specWarnFury			= mod:NewSpecialWarningMoveAway(312880, nil, nil, nil, 1, 2)
local yellFury				= mod:NewYell(312880)
local yellRoots				= mod:NewYell(312860)
local specWarnTremor		= mod:NewSpecialWarningCast(312842, nil, nil, 2, 1, 2)
local specWarnBeam			= mod:NewSpecialWarningMove(312888, nil, nil, nil, 1, 2)

local enrage 				= mod:NewBerserkTimer(600)
local timerAlliesOfNature	= mod:NewNextTimer(60, 62678, nil, nil, nil, 1, nil, CL.DAMAGE_ICON)
local timerSimulKill		= mod:NewTimer(12, "TimerSimulKill", nil, nil, nil, 5, CL.DAMAGE_ICON)
local timerFury				= mod:NewTargetTimer(10, 312880, nil, nil, nil, 2)
local timerTremorCD 		= mod:NewCDTimer(28, 312842, nil, nil, nil, 2)
local timerBoom 		    = mod:NewCDTimer(31, 312883, nil, nil, nil, 2)
local timerLifebinderCD 	= mod:NewCDTimer(40, 62568, nil, nil, nil, 1)
local timerRootsCD 			= mod:NewCDTimer(29.6, 312856, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnFury", 312881, false, false, {7, 8})
mod:AddSetIconOption("SetIconOnRoots", 312860, false, false, {6, 5, 4})
mod:AddBoolOption("MobsHealthFrame", true)

local adds	= {}
local killTime	= 0
mod.vb.iconId = 6
mod.vb.altIcon = true

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 32906, "Freya")
	self.vb.altIcon = true
	self.vb.iconId = 6
	self:SetStage(1)
	enrage:Start()
	timerAlliesOfNature:Start(10)
	table.wipe(adds)
	timerLifebinderCD:Start(25)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 32906, "Freya", wipe)
	DBM.BossHealth:Hide()
	if not wipe then
		if  DBT:GetBar(L.TrashRespawnTimer) then
			DBT:CancelBar(L.TrashRespawnTimer)
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(62437, 62859, 312489, 312842) and self:AntiSpam() then
		specWarnTremor:Show()
		timerTremorCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(312883) then
		timerBoom:Start(8)
	elseif args:IsSpellID(63571, 62589, 312527, 312880, 62566) then
		if self.Options.SetIconOnFury then
			self.vb.altIcon = not self.vb.altIcon
			self:SetIcon(args.destName, self.vb.altIcon and 7 or 8, 10)
		end
		if args:IsPlayer() then
			specWarnFury:Show()
			specWarnFury:Play("runout")
			yellFury:Yell()
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(8)
			end
		else
			warnFury:Show(args.destName)
		end
		timerFury:Start(args.destName)
	elseif args.spellId == 63601 then
			timerRootsCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(62861, 62438, 312490, 312507, 312843, 312860) then
		warnRoots:CombinedShow(0.5, args.destName)
		if args:IsPlayer() then
			yellRoots:Yell()
		end
		self.vb.iconId = self.vb.iconId - 1
		if self.Options.SetIconOnRoots then
			self:SetIcon(args.destName, self.vb.iconId, 15)
		end
	elseif args:IsSpellID(62451, 62865, 312535, 312888) and args:IsPlayer() then
		specWarnBeam:Show()
		specWarnBeam:Play("runaway")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(62519, 312486, 312839) then
		warnPhase2:Show()
		self:SetStage(2)
		timerBoom:Start()
	elseif args:IsSpellID(62861, 62438, 312490, 312507, 312843, 312860) then
		self:RemoveIcon(args.destName)
		mod.vb.iconId = mod.vb.iconId + 1
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.SpawnYell then
		timerAlliesOfNature:Start()
		if self.Options.MobsHealthFrame then
			if not adds[33202] then DBM.BossHealth:AddBoss(33202, L.WaterSpirit) end
			if not adds[32916] then DBM.BossHealth:AddBoss(32916, L.Snaplasher) end
			if not adds[32919] then DBM.BossHealth:AddBoss(32919, L.StormLasher) end
		end
		adds[33202] = true
		adds[32916] = true
		adds[32919] = true
	elseif msg == L.YellAdds1 then
		timerAlliesOfNature:Start()
	elseif msg == L.YellAdds2 then
		timerAlliesOfNature:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, mob)
	if strmatch(msg, L.EmoteLGift) then
		specWarnEonarsGift:Show()
		timerLifebinderCD:Start()
		specWarnnLifebinderSoon:Schedule(35)
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 33202 or cid == 32916 or cid == 32919 then
		if self.Options.MobsHealthFrame then
			DBM.BossHealth:RemoveBoss(cid)
		end
		if (GetTime() - killTime) > 20 then
			killTime = GetTime()
			timerSimulKill:Start()
			warnSimulKill:Show()
		end
		adds[cid] = nil
		local counter = 0
		for _, _ in pairs(adds) do
			counter = counter + 1
		end
		if counter == 0 then
			timerSimulKill:Stop()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Freya_Elders.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Freya_Elders", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetModelID(32914)

mod:RegisterEvents(
	"SPELL_CAST_START 62344 62325 62932",
	"SPELL_AURA_APPLIED 62310 62928",
	"SPELL_AURA_REMOVED 62310 62928",
	"UNIT_DIED"
)

local specWarnImpale			= mod:NewSpecialWarningTaunt(62928, nil, nil, nil, 1, 2)
local specWarnFistofStone		= mod:NewSpecialWarningRun(62344, "Tank", nil, nil, 4, 2)
local specWarnGroundTremor		= mod:NewSpecialWarningCast(62932, "SpellCaster", nil, nil, 1, 2)

local timerImpale				= mod:NewTargetTimer(5, 62928, nil, "Healer|Tank", nil, 5)

function mod:SPELL_CAST_START(args)
	if args.spellId == 62344 then
		specWarnFistofStone:Show()
		specWarnFistofStone:Play("justrun")
	elseif args:IsSpellID(62325, 62932) then
		specWarnGroundTremor:Show()
		specWarnGroundTremor:Play("stopcast")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(62310, 62928) then
		if not args:IsPlayer() then
			specWarnImpale:Show(args.destName)
			specWarnImpale:Play("tauntboss")
		end
		timerImpale:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(62310, 62928) then
		timerImpale:Stop(args.destName)
	end
end

function mod:UNIT_DIED(args)
	if self.Options.TrashRespawnTimer and not DBT:GetBar(L.TrashRespawnTimer) then
		local guid = args:GetDestCreatureID()
		if guid == 33430 or guid == 33355 or guid == 33354 then
			DBT:CreateBar(7200, L.TrashRespawnTimer)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Thorim.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Thorim", addon)
local L = mod:GetLocalizedStrings()
local CL     = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(32865)
mod:SetUsedIcons(7)

mod:RegisterCombat("yell", L.YellPhase1)
mod:RegisterKill("yell", L.YellKill)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 312542 312895",
	"SPELL_AURA_APPLIED 312889 312536 62042 312898 312545 62130 312911 312910 312558 312557 62526 62527 62507",
	"SPELL_AURA_APPLIED_DOSE 312889 312536 62042 312898 312545 62130 312911 312910 312558 312557 62526 62527",
	"SPELL_CAST_SUCCESS 62042 62507 312897 312896 312898 312545 62604 312895 312542 300871 64390 64213",
	"SPELL_DAMAGE 62017 312539 312892 312897"
)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

local warnPhase2          = mod:NewPhaseAnnounce(2, 1)
local warnStormhammer     = mod:NewTargetAnnounce(312907, 2)
local warnLightningCharge = mod:NewSpellAnnounce(312897, 2)
local warningBomb         = mod:NewTargetAnnounce(312911, 4)

local yellBomb                      = mod:NewYell(312911)
local specWarnBomb                  = mod:NewSpecialWarningClose(312911, nil, nil, nil, 1, 2)
local specWarnLightningShock        = mod:NewSpecialWarningMove(62017, nil, nil, nil, 1, 2)
local specWarnUnbalancingStrikeSelf = mod:NewSpecialWarningDefensive(312898, nil, nil, nil, 1, 2)
local specWarnUnbalancingStrike     = mod:NewSpecialWarningTaunt(312898, nil, nil, nil, 1, 2)

mod:AddBoolOption("AnnounceFails", false, "announce")

local enrageTimer            = mod:NewBerserkTimer(369)
local timerStormhammer       = mod:NewBuffActiveTimer(16, 62042, nil, nil, nil, 3)
local timerLightningCharge   = mod:NewCDTimer(16, 312897, nil, nil, nil, 3)
local timerUnbalancingStrike = mod:NewCDTimer(15, 312898, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerHardmode          = mod:NewTimer(175, "TimerHardmode", 312898)

local timerChainLightning    = mod:NewNextTimer(13, 312895)
local timerFBVolley          = mod:NewCDTimer(13, 62604)

mod:AddRangeFrameOption("11")
mod:AddSetIconOption("SetIconOnRunic", 62527, false, false, { 7 })

local lastcharge = {}

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 32865, "Thorim")
	self:SetStage(1)
	enrageTimer:Start()
	timerHardmode:Start()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(11)
	end
	table.wipe(lastcharge)
end

local sortedFailsC = {}
local function sortFails1C(e1, e2)
	return (lastcharge[e1] or 0) > (lastcharge[e2] or 0)
end

function mod:OnCombatEnd(wipe, cleanup)
	if not cleanup then DBM:FireCustomEvent("DBM_EncounterEnd", 32865, "Thorim", wipe) end
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.AnnounceFails then
		local lcharge = ""
		for k, _ in pairs(lastcharge) do
			table.insert(sortedFailsC, k)
		end
		table.sort(sortedFailsC, sortFails1C)
		for _, v in ipairs(sortedFailsC) do
			lcharge = lcharge .. " " .. v .. "(" .. (lastcharge[v] or "") .. ")"
		end
		SendChatMessage(L.Charge:format(lcharge), "RAID")
		table.wipe(sortedFailsC)
	end
end

function mod:SPELL_CAST_START(args)

	if args:IsSpellID(312542, 312895) then
		timerChainLightning:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)

	if args:IsSpellID(312889, 312536) then
		warnStormhammer:Show(args.destName)
	elseif args:IsSpellID(62507) then
		timerHardmode:Start(150)
	elseif args:IsSpellID(312898, 312545, 62130) then
		if args:IsPlayer() then
			specWarnUnbalancingStrikeSelf:Show()
			specWarnUnbalancingStrikeSelf:Play("defensive")
		else
			specWarnUnbalancingStrike:Show(args.destName)
		end
	elseif args:IsSpellID(312911, 312910, 312558, 312557, 62526, 62527) then
		if args:IsPlayer() then
			yellBomb:Yell()
		elseif self:CheckNearby(10, args.destName) then
			specWarnBomb:Show(args.destName)
			specWarnBomb:Play("runaway")
		else
			warningBomb:Show(args.destName)
		end
		if self.Options.SetIconOnRunic then
			self:SetIcon(args.destName, 7, 5)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 62042 then
		timerStormhammer:Schedule(2)
	elseif args:IsSpellID(312897, 312896) then
		warnLightningCharge:Show()
		timerLightningCharge:Start()
	elseif args:IsSpellID(312898, 312545) then
		if self:IsDifficulty("normal10", "heroic10") then
			timerUnbalancingStrike:Start(22)
		else
			timerUnbalancingStrike:Start()
		end
	elseif spellId == 62604 then
		timerFBVolley:Start()
	elseif args:IsSpellID(312895, 312542, 300871, 64390, 64213) then
		timerChainLightning:Start()
	end
end

function mod:SPELL_DAMAGE(_, _, _, _, destName, destFlags, spellId)
	if spellId == 62017 or spellId == 312539 or spellId == 312892 then
		if bit.band(destFlags, COMBATLOG_OBJECT_AFFILIATION_MINE) ~= 0
			and bit.band(destFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0
			and self:AntiSpam(5) then
			specWarnLightningShock:Show()
			specWarnLightningShock:Play("runaway")
		end
	elseif self.Options.AnnounceFails and spellId == 312897 and DBM:GetRaidRank() >= 1 and
		DBM:GetRaidUnitId(destName) ~= "none" and destName then
		lastcharge[destName] = (lastcharge[destName] or 0) + 1
		SendChatMessage(L.ChargeOn:format(destName), "RAID")
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellPhase2 or msg:find(L.YellPhase2) then
		self:SendSync("Phase2")

	end
end

function mod:OnSync(event, arg)
	if event == "Phase2" and self:GetStage() < 2 and UnitAffectingCombat("player") and select(1, IsInInstance()) and
		select(2, IsInInstance()) == "raid" then
		self:SetStage(2)
		warnPhase2:Show()
		enrageTimer:Stop()
		timerHardmode:Stop()
		enrageTimer:Start(300)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hodir.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Hodir", addon)
local L = mod:GetLocalizedStrings()
local CL = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(32845,32926)
mod:SetUsedIcons(7, 8)

mod:RegisterCombat("combat")
mod:RegisterKill("yell", L.YellKill)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 312818 312465 61968",
	"SPELL_AURA_APPLIED 312817 312816 312464 312463 62478 63512 312831 312478 65123 65133",
	"SPELL_AURA_REMOVED 312831 312478 65123 65133",
	"SPELL_DAMAGE 62038 62188 312466 312819"
)

local warnStormCloud		= mod:NewTargetNoFilterAnnounce(312831)

local specWarnFlashFreeze	= mod:NewSpecialWarningSpell(312818, nil, nil, nil, 3, 2)
local specWarnStormCloud	= mod:NewSpecialWarningYou(65123, nil, nil, nil, 1, 2)
local yellStormCloud		= mod:NewYell(65133)
local yellStormCloudFades	= mod:NewShortFadesYell(65133)
local specWarnBitingCold	= mod:NewSpecialWarningMove(312819, nil, nil, nil, 1, 2)

local enrageTimer			= mod:NewBerserkTimer(475)
local timerFlashFreeze		= mod:NewCastTimer(9, 312818, nil, nil, nil, 2)
local timerFrozenBlows		= mod:NewBuffActiveTimer(20, 63512, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerFlashFrCD		= mod:NewCDTimer(60, 312818, nil, nil, nil, 2)

mod:AddSetIconOption("SetIconOnStormCloud", 65123, true, false, {8, 7})

mod.vb.stormCloudIcon = 8

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 32845, "Hodir")

	enrageTimer:Start(-delay)

	timerFlashFrCD:Start(-delay)
	self.vb.stormCloudIcon = 8
end
function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 32845, "Hodir", wipe)

end
function mod:SPELL_CAST_START(args)
	if args:IsSpellID(312818, 312465, 61968) then
		timerFlashFreeze:Start()
		specWarnFlashFreeze:Show()
		specWarnFlashFreeze:Play("findshelter")
		timerFlashFrCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(312817, 312816, 312464, 312463, 62478, 63512) then
		timerFrozenBlows:Start()
	elseif spellId == 312831 or spellId == 312478 or spellId == 65123 or spellId == 65133 then
		if args:IsPlayer() then
			specWarnStormCloud:Show()
			specWarnStormCloud:Play("gathershare")
			yellStormCloud:Yell()
			yellStormCloudFades:Countdown(spellId)
		else
			warnStormCloud:Show(args.destName)
		end
		if self.Options.SetIconOnStormCloud then
			self:SetIcon(args.destName, self.vb.stormCloudIcon)
		end
		if self.vb.stormCloudIcon == 8 then
			self.vb.stormCloudIcon = 7
		else
			self.vb.stormCloudIcon = 8
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(312831, 312478, 65123, 65133) then
		if self.Options.SetIconOnStormCloud then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 62038 or spellId == 62188 or spellId == 312466 or spellId == 312819) and destGUID == UnitGUID("player") and self:AntiSpam(4) then
		specWarnBitingCold:Show()
		specWarnBitingCold:Play("keepmove")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- GeneralVezax.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("GeneralVezax", addon)
local L = mod:GetLocalizedStrings()
local CL  = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(33271)
mod:SetUsedIcons(7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 312977 62661 312981 62662",
	"SPELL_INTERRUPT 312977 62661",
	"SPELL_AURA_APPLIED 312981 62662",
	"SPELL_AURA_REMOVED 62662 312981",
	"SPELL_CAST_SUCCESS 62660 63276 63364 312978 312974 312621"
)

local warnShadowCrash          = mod:NewTargetAnnounce(312978, 4)
local warnLeechLife            = mod:NewTargetNoFilterAnnounce(312974, 3)
local warnSaroniteVapor        = mod:NewSoonAnnounce(63337, 2)

local specWarnShadowCrash      = mod:NewSpecialWarningDodge(312978, nil, nil, nil, 1, 2)
local specWarnShadowCrashNear  = mod:NewSpecialWarningClose(312978, nil, nil, nil, 1, 2)
local yellShadowCrash          = mod:NewYell(312978)
local specWarnSurgeDarkness    = mod:NewSpecialWarningDefensive(312981, nil, nil, 2, 1, 2)
local specWarnLifeLeechYou     = mod:NewSpecialWarningMoveAway(312974, nil, nil, nil, 3, 2)
local yellLifeLeech            = mod:NewYell(312974)
local specWarnLifeLeechNear    = mod:NewSpecialWarningClose(312974, nil, nil, 2, 1, 2)
local specWarnSearingFlames    = mod:NewSpecialWarningInterruptCount(312977, "HasInterrupt", nil, nil, 1, 2)

local timerEnrage              = mod:NewBerserkTimer(600)
local timerSearingFlamesCast   = mod:NewCastTimer(2, 312977)
local timerSurgeofDarkness     = mod:NewBuffActiveTimer(10, 312981, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerNextSurgeofDarkness = mod:NewCDTimer(61.7, 312981, nil, "Tank", nil, 5, nil, CL.TANK_ICON)
local timerSaroniteVapors      = mod:NewNextCountTimer(30, 63322, nil, nil, nil, 5)
local timerShadowCrashCD       = mod:NewCDTimer(13.5, 312978, nil, nil, nil, 3)
local timerLifeLeech           = mod:NewTargetTimer(10, 312974, nil, false, 2, 3)
local timerLifeLeechCD         = mod:NewCDTimer(40, 312974, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnShadowCrash", 312978, true, false, { 8 })
mod:AddSetIconOption("SetIconOnLifeLeach", 312974, true, false, { 7 })
mod:AddBoolOption("CrashArrow", true)

mod:AddTimerLine(DBM_CORE_L.HARD_MODE)
local specWarnAnimus = mod:NewSpecialWarningSwitch(63145, nil, nil, nil, 1, 2)

local timerHardmode = mod:NewTimer(195, "hardmodeSpawn", nil, nil, nil, 1)

mod.vb.interruptCount = 0
mod.vb.vaporsCount = 0

function mod:ShadowCrashTarget(targetname, uId)
	if not targetname then return end
	if self.Options.SetIconOnShadowCrash then
		self:SetIcon(targetname, 8, 5)
	end
	if targetname == UnitName("player") then
		specWarnShadowCrash:Show()
		specWarnShadowCrash:Play("runaway")
		yellShadowCrash:Yell()
	elseif self:CheckNearby(11, targetname) then
		specWarnShadowCrashNear:Show(targetname)
		specWarnShadowCrashNear:Play("runaway")
		if uId then
			local x, y = GetPlayerMapPosition(uId)
			if x == 0 and y == 0 then
				SetMapToCurrentZone()
				x, y = GetPlayerMapPosition(uId)
			end
			if self.Options.CrashArrow then
				DBM.Arrow:ShowRunAway(x, y, 15, 5)
			end
			warnShadowCrash:Show(targetname)
		end
	end
end

local function Vapors(self)
	self.vb.vaporsCount = self.vb.vaporsCount + 1
	timerSaroniteVapors:Start(34, self.vb.vaporsCount + 1)
	warnSaroniteVapor:Schedule(30)
	warnSaroniteVapor:Schedule(33)
	self:Schedule(34, Vapors, self)
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 33271, "GeneralVezax")
	self.vb.interruptCount = 0
	self.vb.vaporsCount = 0
	timerShadowCrashCD:Start(9 - delay)
	timerLifeLeechCD:Start(39 - delay)
	timerSaroniteVapors:Start(30 - delay, 1)
	self:Schedule(30, Vapors, self)
	timerEnrage:Start(-delay)
	timerHardmode:Start(-delay)
	timerNextSurgeofDarkness:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 33271, "GeneralVezax", wipe)
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 312977 or spellId == 62661 then
		self.vb.interruptCount = self.vb.interruptCount + 1
		if self.vb.interruptCount == 4 then
			self.vb.interruptCount = 1
		end
		local kickCount = self.vb.interruptCount
		specWarnSearingFlames:Show(args.sourceName, kickCount)
		specWarnSearingFlames:Play("kick" .. kickCount .. "r")
		timerSearingFlamesCast:Start()
	elseif spellId == 312981 or spellId == 62662 then
		if self:IsTanking("player", "boss1", nil, true) then
			specWarnSurgeDarkness:Show()
			specWarnSurgeDarkness:Play("defensive")
		end
		timerNextSurgeofDarkness:Start()
	end
end

function mod:SPELL_INTERRUPT(args)
	local spellId = args.spellId
	if spellId == 312977 or spellId == 62661 then
		timerSearingFlamesCast:Stop()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 312981 or spellId == 62662 then
		timerSurgeofDarkness:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 312981 or spellId == 62662 then
		timerSurgeofDarkness:Stop()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if args:IsSpellID(312978, 62660) then
		self:BossTargetScanner(33271, "ShadowCrashTarget", 0.05, 20)
		timerShadowCrashCD:Start()
	elseif args:IsSpellID(312974, 63276, 312621) then
		if self.Options.SetIconOnLifeLeach then
			self:SetIcon(args.destName, 7, 10)
		end
		timerLifeLeech:Start(args.destName)
		timerLifeLeechCD:Start()
		if args:IsPlayer() then
			specWarnLifeLeechYou:Show()
			specWarnLifeLeechYou:Play("runout")
			yellLifeLeech:Yell()
		else
			warnLeechLife:Show(args.destName)
		end
	elseif spellId == 63364 then
		specWarnAnimus:Show()
		specWarnAnimus:Play("bigmob")
		self:Unschedule(Vapors)
		timerSaroniteVapors:Stop()
		warnSaroniteVapor:Cancel()
		warnSaroniteVapor:Cancel()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- YoggSaron.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("YoggSaron", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")

mod:SetCreatureID(33288)
mod:RegisterCombat("yell", L.YellPull)
mod:SetUsedIcons(8, 7, 6, 2, 1)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 312650 313003 64059 313000 64189 312647 63038 312644 312997 314683 312989",
	"SPELL_CAST_SUCCESS 64144 64465 313001 313002 313027 313028 313000 64189 312647",
	"SPELL_SUMMON 62979",
	"SPELL_AURA_APPLIED 312995 312994 312996 63802 63830 63881 312993 313029 64126 313031 63138 312989 63894 64775 313001 313002 313027 313028 64167 64163 64465",
	"SPELL_AURA_REMOVED 64465 312995 312989 63894 64775 313029 312993 63830 63881 313001 313002 313027 313028 64167 64163 312994 312996 63802",

	"SPELL_AURA_REMOVED_DOSE 63050"
)

local enrageTimer  = mod:NewBerserkTimer(900)

mod:AddTimerLine(L.S1TheLucidDream)
local warnFervor          = mod:NewTargetAnnounce(312989, 4)
local warnGuardianSpawned = mod:NewAnnounce("WarningGuardianSpawned", 3, 62979)

local specWarnFervor     = mod:NewSpecialWarningYou(312989, nil, nil, nil, 1, 2)
local specWarnDarkVolley = mod:NewSpecialWarningInterrupt(314683, "HasInterrupt", nil, 2, 1, 2)

local timerFervor = mod:NewTargetTimer(15, 312989, nil, false, 2)

mod:AddBoolOption("ShowSaraHealth", true)
mod:AddSetIconOption("SetIconOnFervorTarget", 312989, false, false, { 7 })

mod:AddTimerLine(L.S2DescentIntoMadness)
local warnP2     = mod:NewPhaseAnnounce(2, 2)
local warnSanity = mod:NewAnnounce("WarningSanity", 3, 63050, nil, nil, nil, 63050)

local specWarnSanity = mod:NewSpecialWarning("SpecWarnSanity", nil, nil, nil, nil, nil, nil, 63050, 63050)

DBM.MindControl:Register(mod, 63120)
mod:AddInfoFrameOption(63050)
local warnBrainLink              = mod:NewTargetAnnounce(312995, 3)
local warnSqueeze                = mod:NewTargetAnnounce(313031, 3)
local warnCrusherTentacleSpawned = mod:NewAnnounce("WarningCrusherTentacleSpawned", 2, 62979, nil, nil, nil, 62979)

local specWarnBrainLink = mod:NewSpecialWarningMoveTo(312995, nil, nil, nil, 1, 2)

local yellSqueeze       = mod:NewYell(313031)
local yellBrainLink     = mod:NewYell(312994)
local yellBrainLinkFade = mod:NewShortFadesYell(312994)

local timerBrainLinkCD = mod:NewCDTimer(25.5, 312995, nil, nil, nil, 3)
local timerMaladyCD    = mod:NewCDTimer(18.1, 313029, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnFearTarget", 313029, true, false, { 6 })
mod:AddSetIconOption("SetIconOnBrainLinkTarget", 312995, true, false, { 7, 8 })

mod:AddTimerLine(L.DescentIntoMadness)
local warnBrainPortalSoon = mod:NewAnnounce("WarnBrainPortalSoon", 2, 57687, nil, nil, nil, 64027)
local warnMadness = mod:NewCastAnnounce(313003, 2)
local specWarnMadnessOutNow = mod:NewSpecialWarning("SpecWarnMadnessOutNow")

local specWarnBrainPortalSoon = mod:NewSpecialWarning("WarnBrainPortalSoon", false, nil, nil, nil, nil, nil, 57687, 64027)

local brainportal          = mod:NewTimer(20, "NextPortal", 57687, nil, nil, 5)
local brainportal2         = mod:NewCDTimer(60, 64775, nil, nil, nil, 3)
local timerMadnessCD       = mod:NewCDTimer(60, 313003, nil, nil, nil, 3)
local timerNextLunaricGaze = mod:NewCDTimer(8.5, 313002, nil, nil, nil, 2)
local timerLunaricGaze     = mod:NewCastTimer(4, 313002, nil, nil, nil, 2)

mod:AddSetIconOption("SetIconOnBeacon", 64465, true, true, { 1, 2, 3, 4, 5, 6, 7, 8 })

mod:AddTimerLine(L.S3TrueFaceofDeath)
local warnP3               = mod:NewPhaseAnnounce(3, 2, nil, nil, nil, nil, nil, 2)
local warnEmpowerSoon      = mod:NewSoonAnnounce(313014, 4)
local timerEmpower         = mod:NewCDTimer(46, 64465, nil, nil, nil, 3)
local timerEmpowerDuration = mod:NewBuffActiveTimer(10, 64465, nil, nil, nil, 3)

mod:AddTimerLine(L.S3TrueFaceofDeath .. " - " .. DBM_CORE_L.HARD_MODE)
local specWarnLunaricGaze   = mod:NewSpecialWarningSpell(313002, nil, nil, nil, 1, 2)
local warnDeafeningRoarSoon = mod:NewPreWarnAnnounce(64189, 5, 3)
local specWarnDeafeningRoar = mod:NewSpecialWarningCount(313000, nil, nil, nil, 1, 2)

local timerCastDeafeningRoar = mod:NewCastTimer(2.3, 313000, nil, nil, nil, 2)
local timerNextDeafeningRoar = mod:NewCDCountTimer(25, 313000, nil, nil, nil, 2)

local SanityBuff = DBM:GetSpellInfoNew(63050)
mod.vb.brainLinkIcon = 2
mod.vb.RoarCount = 0
local brainLinkTargets = {}
local beaconIcon = 8
local Guardians = 0

mod:GroupSpells(64486, 64465)
function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 33288, "YoggSaron")
	self.vb.brainLinkIcon = 2
	self.vb.RoarCount = 0
	beaconIcon = 8
	Guardians = 0
	self:SetStage(1)
	enrageTimer:Start()

	if self.Options.ShowSaraHealth and not self.Options.HealthFrame then
		DBM.BossHealth:Show(L.name)
	end
	if self.Options.ShowSaraHealth then
		DBM.BossHealth:AddBoss(33134, L.Sara)
	end
	table.wipe(brainLinkTargets)
	if self.Options.InfoFrame then
		DBM.InfoFrame:SetHeader(SanityBuff)
		DBM.InfoFrame:Show(30, "playerdebuffstacks", SanityBuff, 2)
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 33288, "YoggSaron", wipe)
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:FervorTarget(targetname)
	if not targetname then return end
	if targetname == UnitName("player") and self:AntiSpam(4, 1) then
		specWarnFervor:Show()
		specWarnFervor:Play("targetyou")
	end
end

local function nextRoar(self)
	self.vb.RoarCount = self.vb.RoarCount + 1
	timerNextDeafeningRoar:Start(nil, self.vb.RoarCount + 1)
end

local function warnBrainLinkWarning(self)
	warnBrainLink:Show(table.concat(brainLinkTargets, "<, >"))
	timerBrainLinkCD:Start()
	table.wipe(brainLinkTargets)
	self.vb.brainLinkIcon = 2
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(312650, 313003, 64059) then
		warnMadness:Show()
		specWarnMadnessOutNow:Schedule(55)
	elseif args:IsSpellID(313000, 64189, 312647) and self:AntiSpam(5, 313000) then
		nextRoar(self)
		timerCastDeafeningRoar:Start()
		specWarnDeafeningRoar:Show(self.vb.RoarCount)
		specWarnDeafeningRoar:Play("silencesoon")
	elseif args:IsSpellID(312989) then
		self:BossTargetScanner(args.sourceGUID, "FervorTarget", 0.1, 12, true, nil, nil, nil, true)
	elseif args:IsSpellID(63038, 312644, 312997, 314683) then
		specWarnDarkVolley:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(64144) and self:GetCIDFromGUID(args.sourceGUID) == 33966 then
		warnCrusherTentacleSpawned:Show()
	elseif args.spellId == 64465 and self:AntiSpam(3, 4) then
		timerEmpower:Start()
		timerEmpowerDuration:Start()
		warnEmpowerSoon:Schedule(40)
	elseif args:IsSpellID(313001, 313002, 313027, 313028) and self:AntiSpam(3, 3) then

		brainportal:Start(60)
		brainportal2:Start(90)

		warnBrainPortalSoon:Schedule(55)
	elseif args:IsSpellID(313000, 64189, 312647) and self:AntiSpam(5, 313000) then
		nextRoar(self)
	end
end

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(62979) then
		Guardians = Guardians + 1
		warnGuardianSpawned:Show(Guardians)
	end

end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 312995 or spellId == 312994 or spellId == 312996 or spellId == 63802 then
		self:Unschedule(warnBrainLinkWarning)
		brainLinkTargets[#brainLinkTargets + 1] = args.destName
		if self.Options.SetIconOnBrainLinkTarget then
			self:SetIcon(args.destName, self.vb.brainLinkIcon)
		end
		self.vb.brainLinkIcon = self.vb.brainLinkIcon - 1
		if args:IsPlayer() then
			specWarnBrainLink:Show()
			specWarnBrainLink:Play("linegather")
			yellBrainLink:Yell()
			yellBrainLinkFade:Countdown(spellId)
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(20)
			end
		end
		if #brainLinkTargets == 2 then
			warnBrainLinkWarning(self)
		else
			self:Schedule(0.5, warnBrainLinkWarning, self)
		end
	elseif spellId == 63830 or spellId == 63881 or spellId == 312993 or spellId == 313029 then
		if self.Options.SetIconOnFearTarget then
			self:SetIcon(args.destName, 8, 30)
		end
	elseif spellId == 64126 or spellId == 313031 or spellId == 63138 then
		warnSqueeze:Show(args.destName)
		if args:IsPlayer() then
			yellSqueeze:Yell()
		end
	elseif spellId == 312989 or spellId == 63138 then
		warnFervor:Show(args.destName)
		timerFervor:Start(args.destName)
		if self.Options.SetIconOnFervorTarget then
			self:SetIcon(args.destName, 7)
		end
		if args:IsPlayer() and self:AntiSpam(4, 1) then
			specWarnFervor:Show()
			specWarnFervor:Play("targetyou")
		end
	elseif (spellId == 63894 or spellId == 64775) then
		self:SetStage(2)
		warnP2:Show()
		brainportal2:Start(60)
		warnBrainPortalSoon:Schedule(57)
		if self.Options.ShowSaraHealth then
			DBM.BossHealth:RemoveBoss(33134)
			DBM.BossHealth:AddBoss(33890, L.Mozg)
			DBM.BossHealth:AddBoss(33966, L.HevTentacle)
		end
	elseif args:IsSpellID(313001, 313002, 313027, 313028, 64167, 64163) then
		timerLunaricGaze:Start()
		if self.vb.phase == 3 then
			specWarnLunaricGaze:Show()
			brainportal:Cancel()
			brainportal2:Cancel()
			warnBrainPortalSoon:Cancel()
			if self.Options.ShowSaraHealth then
				DBM.BossHealth:RemoveBoss(33890)
				DBM.BossHealth:RemoveBoss(33966)
			end
		end
	elseif spellId == 64465 then
		if self.Options.SetIconOnBeacon then
			self:ScanForMobs(args.destGUID, 2, beaconIcon, 1, 0.2, 10, "SetIconOnBeacon")
		end
		beaconIcon = beaconIcon - 1
		if beaconIcon == 0 then
			beaconIcon = 8
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 64465 and self.Options.SetIconOnBeacon then
		self:RemoveIcon(args.destName)
	end
	if spellId == 312995 and self.Options.SetIconOnBrainLinkTarget then
		self:RemoveIcon(args.destName)
		if args:IsPlayer() then
			if self.Options.RangeFrame then
				DBM.RangeCheck:Hide()
			end
		end
	elseif spellId == 312989 and self.Options.SetIconOnFervorTarget then
		self:RemoveIcon(args.destName)
	elseif spellId == 63894 or spellId == 64775 then
		self:SendSync("Phase3")
	elseif args:IsSpellID(313001, 313002, 313027, 313028, 64167, 64163) and self:AntiSpam(3, 2) then
		timerNextLunaricGaze:Start()
	elseif args:IsSpellID(313029, 312993, 63830, 63881) and self.Options.SetIconOnFearTarget then
		self:RemoveIcon(args.destName)
	elseif spellId == 64465 then
		if self.Options.SetIconOnBeacon then
			self:ScanForMobs(args.destGUID, 2, 0, 1, 0.2, 12, "SetIconOnBeacon")
		end
	elseif spellId == 312995 or spellId == 312994 or spellId == 312996 or spellId == 63802 then
		if args:IsPlayer() then
			yellBrainLinkFade:Cancel()
		end
	end
end

function mod:SPELL_AURA_REMOVED_DOSE(args)
	if args.spellId == 63050 and args.destGUID == UnitGUID("player") then
		local amount = args.amount or 1
		if amount == 50 then
			warnSanity:Show(args.amount)
		elseif amount == 35 or amount == 25 or amount == 15 then
			specWarnSanity:Show(amount)
		end
	end
end

function mod:OnSync(msg)
	if msg == "Phase3" then
		self:SetStage(3)
		brainportal:Cancel()
		brainportal2:Cancel()
		warnBrainPortalSoon:Cancel()
		specWarnMadnessOutNow:Cancel()
		timerMaladyCD:Cancel()
		timerBrainLinkCD:Cancel()
		timerMadnessCD:Cancel()
		timerEmpower:Cancel()
		warnP3:Show()
		warnEmpowerSoon:Schedule(40)
		timerNextDeafeningRoar:Start(nil, self.vb.RoarCount + 1)
		warnDeafeningRoarSoon:Schedule(15)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Algalon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Algalon", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(32871)

mod:RegisterCombat("combat_yell", L.YellPull)
mod:RegisterKill("yell", L.YellKill)
mod:SetWipeTime(20)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 313034 64443 64584",
	"SPELL_CAST_SUCCESS 313039 64122 65108 64598 62301 313037 313036",
	"SPELL_AURA_APPLIED 313033 64412",
	"SPELL_AURA_APPLIED_DOSE 313033 64412",
	"UNIT_HEALTH"
)
mod:RegisterEvents(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"CHAT_MSG_MONSTER_YELL"
)

local announceBigBang     = mod:NewSpellAnnounce(313034, 4)
local warnPhase2          = mod:NewPhaseAnnounce(2)
local warnPhase2Soon      = mod:NewAnnounce("WarnPhase2Soon", 2)
local announcePreBigBang  = mod:NewPreWarnAnnounce(313034, 10, 3)
local announceBlackHole   = mod:NewSpellAnnounce(313039, 2)
local announceCosmicSmash = mod:NewAnnounce("WarningCosmicSmash", 3, 313036)
local announcePhasePunch  = mod:NewAnnounce("WarningPhasePunch", 4, 313039, "Tank")

local specwarnStarLow         = mod:NewSpecialWarning("warnStarLow", "Tank", nil, nil, 1, 2)
local specWarnPhasePunch      = mod:NewSpecialWarningStack(313033, nil, 4, nil, nil, 1, 6)
local specWarnBigBang         = mod:NewSpecialWarningDefensive(313034, "Tank", nil, nil, 3, 2)
local specWarnCosmicSmash     = mod:NewSpecialWarningCount(313036, nil, nil, nil, 2, 2)
local enrageTimer             = mod:NewBerserkTimer(360)
local timerNextBigBang        = mod:NewNextTimer(90.5, 313034, nil, nil, nil, 2)
local timerBigBangCast        = mod:NewCastTimer(8, 313034)
local timerNextCollapsingStar = mod:NewTimer(15, "NextCollapsingStar")
local timerCDCosmicSmash      = mod:NewCDCountTimer(25, 313036, nil, nil, nil, 2)
local timerCastCosmicSmash    = mod:NewCastTimer(4.5, 313036)
local timerPhasePunch         = mod:NewBuffActiveTimer(45, 313033, nil, "Tank", nil, 6)
local timerNextPhasePunch     = mod:NewNextTimer(16, 313033, nil, "Tank", nil, 6)
local timerCombatStart		  = mod:NewCombatTimer(8)

mod.vb.SmashCount = 0
local warned_preP2 = false
local warned_star = false

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 32871, "Algalon")
	self.vb.SmashCount = 0
	warned_preP2 = false
	warned_star = false
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 32871, "Algalon", wipe)
end

function mod:startTimers()
	enrageTimer:Start()
	timerNextBigBang:Start()
	announcePreBigBang:Schedule(80)
	timerCDCosmicSmash:Start(nil, self.vb.SmashCount + 1)
	timerNextCollapsingStar:Start()
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(313034, 64443, 64584) then
		timerBigBangCast:Start()
		timerNextBigBang:Start()
		announceBigBang:Show()
		announcePreBigBang:Schedule(80)
		specWarnBigBang:Show()
		specWarnBigBang:Play("defensive")
		DBM:PlaySoundFile("Sound\\Creature\\illidan\\black_illidan_04.wav")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(313039, 64122, 65108) then
		announceBlackHole:Show()
		warned_star = false
	elseif args:IsSpellID(64598, 62301, 313037, 313036) then
		self.vb.SmashCount = self.vb.SmashCount + 1
		timerCastCosmicSmash:Start()
		timerCDCosmicSmash:Start(nil, self.vb.SmashCount + 1)
		announceCosmicSmash:Show()
		specWarnCosmicSmash:Show(self.vb.SmashCount)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(313033, 64412) then
		timerNextPhasePunch:Start()
		local amount = args.amount or 1
		if args:IsPlayer() and amount >= 3 then
			specWarnPhasePunch:Show(args.amount)
		end
		timerPhasePunch:Start(args.destName)
		announcePhasePunch:Show(args.destName, amount)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.Emote_CollapsingStar or msg:find(L.Emote_CollapsingStar) then
		timerNextCollapsingStar:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.Phase2 or msg:find(L.Phase2) then
		timerNextCollapsingStar:Cancel()
		warnPhase2:Show()
	elseif msg == L.YellPull or msg:find(L.YellPull) then
	    timerCombatStart:Start(26)
		self:ScheduleMethod(26, "startTimers")
    elseif msg == L.PullCheck or msg:find(L.PullCheck) then
		timerCombatStart:Start()
		self:ScheduleMethod(8, "startTimers")
	end
end

function mod:UNIT_HEALTH(uId)
	if not warned_preP2 and self:GetUnitCreatureId(uId) == 32871 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.23 then
		warned_preP2 = true
		warnPhase2Soon:Show()
	elseif not warned_star and self:GetUnitCreatureId(uId) == 32955 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.10 then
		warned_star = true
		specwarnStarLow:Show()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end
