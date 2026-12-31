-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Icecrown", kind = "RAID",
  name = ru and "Цитадель Ледяной Короны" or "Icecrown Citadel",
  mapId = {605, 905},
  zone = ru and {"Цитадель Ледяной Короны"} or {"Icecrown Citadel"},
  subTabs = ru and {"Шпиль", "Чумодельня", "Багровый зал", "Зал Ледокрылых", "Ледяной Трон", "Прислужники"} or {"The Lower Spire", "The Plagueworks", "The Crimson Hall", "Frostwing Halls", "The Frozen Throne", "Trash"},
  zonesEN = {"Icecrown Citadel"}, zonesRU = {"Цитадель Ледяной Короны"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("LordMarrowgar")

L:SetGeneralLocalization({
	name = "Lord Marrowgar"
})

L = DBM:GetModLocalization("Deathwhisper")

L:SetGeneralLocalization({
	name = "Lady Deathwhisper"
})

L:SetTimerLocalization({
	TimerAdds	= "New Adds"
})

L:SetWarningLocalization({
	WarnReanimating				= "Add reviving",
	WarnAddsSoon				= "New adds soon",
	SpecWarnVengefulShade		= "Vengeful Shade attacking you - Run Away"
})

L:SetOptionLocalization({
	AnnounceVengefulShadeTargets = "Announce likely Vengeful Shade targets",
	WarnAddsSoon				= "Show pre-warning for adds spawning",
	WarnReanimating				= "Show warning when an add is being revived",
	TimerAdds					= "Show timer for new adds",
	SpecWarnVengefulShade		= "Show special warning when you are attacked by Vengeful Shade",
	ShieldHealthFrame			= "Show boss health with a health bar for $spell:70842",
	SoundWarnCountingMC			= "Play a 5 second audio countdown for Mind Control"
})

L:SetMiscLocalization({
	YellPull = "What is this disturbance? You dare trespass upon this hallowed ground? This shall be your final resting place!",
	YellReanimatedFanatic	= "Arise, and exult in your pure form!",
	ShieldPercent			= "Mana Barrier",
	Fanatic1				= "Cult Fanatic",
	Fanatic2				= "Deformed Fanatic",
	Fanatic3				= "Reanimated Fanatic"
})

L = DBM:GetModLocalization("GunshipBattle")

L:SetGeneralLocalization({
	name = "Icecrown Gunship Battle"
})

L:SetWarningLocalization({
	WarnAddsSoon	= "New adds soon"
})

L:SetOptionLocalization({
	WarnAddsSoon		= "Show pre-warning for adds spawning",
	TimerAdds			= "Show timer for new adds"
})

L:SetTimerLocalization({
	TimerAdds			= "New adds"
})

L:SetMiscLocalization({
	PullAlliance	= "Fire up the engines! We got a meetin' with destiny, lads!",
	PullHorde		= "Rise up, sons and daughters of the Horde! Today we battle a hated enemy of the Horde! LOK'TAR OGAR!",

	AddsAlliance	= "Reavers, Sergeants, attack",
	AddsHorde		= "Marines, Sergeants, attack",
	MageAlliance	= "We're taking hull damage, get a battle-mage out here to shut down those cannons!",
	MageHorde		= "We're taking hull damage, get a sorcerer out here to shut down those cannons!",
	KillAlliance	= "Don't say I didn't warn ya, scoundrels! Onward, brothers and sisters!",
	KillHorde		= "The Alliance falter. Onward to the Lich King!"
})

L = DBM:GetModLocalization("Deathbringer")

L:SetGeneralLocalization({
	name = "Deathbringer Saurfang"
})

L:SetOptionLocalization({
	RemoveHOP = "Cancel $spell:10278 when used to prevent $spell:72385",
	RunePowerFrame		= "Show Boss Health + $spell:72371 bar",
	RemoveDI			= "Remove $spell:19752 if used to prevent $spell:72293 cast"
})

L:SetMiscLocalization({
	RemoveDIOff = "Divine Intervention removal disabled by %s",
	RunePower			= "Blood Power",
	PullAlliance		= "For every Horde soldier that you killed -- for every Alliance dog that fell, the Lich King's armies grew. Even now the val'kyr work to raise your fallen as Scourge.",
	PullHorde			= "Kor'kron, move out! Champions, watch your backs. The Scourge have been..."
})

L = DBM:GetModLocalization("Festergut")

L:SetGeneralLocalization({
	name = "Festergut"
})

L:SetOptionLocalization({
	AnnounceSporeIcons	= "Announce icons for $spell:69279 targets to raid chat<br/>(requires raid leader)",
	AchievementCheck	= "Announce 'Flu Shot Shortage' achievement failure to raid<br/>(requires promoted status)"
})

L:SetMiscLocalization({
	SporeSet			= "Gas Spore icon {rt%d} set on %s",
	AchievementFailed	= ">> ACHIEVEMENT FAILED: %s has %d stacks of Inoculated <<"
})

L = DBM:GetModLocalization("Rotface")

L:SetGeneralLocalization({
	name = "Rotface"
})

L:SetWarningLocalization({
	WarnOozeSpawn				= "Little Ooze spawning",
	SpecWarnLittleOoze			= "Little Ooze attacking you - Run Away"
})

L:SetOptionLocalization({
	WarnOozeSpawn				= "Show warning for Little Ooze spawning",
	SpecWarnLittleOoze			= "Show special warning when you are attacked by Little Ooze",
	TankArrow					= "Show DBM arrow for Big Ooze kiter (Experimental)"
})

L:SetMiscLocalization({
	YellSlimePipes1	= "Good news, everyone! I've fixed the poison slime pipes!",
	YellSlimePipes2	= "Great news, everyone! The slime is flowing again!"
})

L = DBM:GetModLocalization("Putricide")

L:SetGeneralLocalization({
	name = "Professor Putricide"
})

L:SetMiscLocalization({
	EmoteMalleable = "Malleable Goo"
})

L = DBM:GetModLocalization("BPCouncil")

L:SetGeneralLocalization({
	name = "Blood Prince Council"
})

L:SetWarningLocalization({
	WarnTargetSwitch		= "Switch target to: %s",
	WarnTargetSwitchSoon	= "Target switch soon"
})

L:SetTimerLocalization({
	TimerTargetSwitch		= "Target switch"
})

L:SetOptionLocalization({
	ShadowPrisonMetronome = "Play a tick every second while affected by $spell:72999",
	WarnTargetSwitch		= "Show warning to switch targets",
	WarnTargetSwitchSoon	= "Show pre-warning to switch targets",
	TimerTargetSwitch		= "Show timer for target switch cooldown",
	ActivePrinceIcon		= "Set icon on the empowered Prince (skull)"
})

L:SetMiscLocalization({
	Keleseth			= "Prince Keleseth",
	Taldaram			= "Prince Taldaram",
	Valanar				= "Prince Valanar",
	FirstPull			= "Foolish mortals. You thought us defeated so easily? The San'layn are the Lich King's immortal soldiers! Now you shall face their might combined!",
	EmpoweredFlames		= "Empowered Flames speed toward (%S+)!"
})

L = DBM:GetModLocalization("Lanathel")

L:SetGeneralLocalization({
	name = "Blood-Queen Lana'thel"
})

L:SetMiscLocalization({
	SwarmingShadows			= "Shadows amass and swarm around (%S+)!",
	YellFrenzy				= "I'm hungry!"
})

L = DBM:GetModLocalization("Valithria")

L:SetGeneralLocalization({
	name = "Valithria Dreamwalker"
})

L:SetWarningLocalization({
	WarnPortalOpen	= "Portals open"
})

L:SetTimerLocalization({
	TimerPortalsOpen			= "Portals open",
	TimerPortalsClose			= "Portals close",
	TimerBlazingSkeleton		= "Next Blazing Skeleton",
	TimerAbom					= "Next Abomination (%s)"
})

L:SetOptionLocalization({
	WarnPortalOpen				= "Show warning when Nightmare Portals are opened up",
	TimerPortalsOpen			= "Show timer when Nightmare Portals are opened up",
	TimerPortalsClose			= "Show timer when Nightmare Portals are closed",
	TimerBlazingSkeleton		= "Show timer for next Blazing Skeleton spawn"
})

L:SetMiscLocalization({
	YellPull		= "Intruders have breached the inner sanctum. Hasten the destruction of the green dragon! Leave only bones and sinew for the reanimation!",
	YellPortals		= "I have opened a portal into the Dream. Your salvation lies within, heroes..."
})

L = DBM:GetModLocalization("Sindragosa")

L:SetGeneralLocalization({
	name = "Sindragosa"
})

L:SetWarningLocalization({
	WarnAirphase			= "Air phase",
	WarnGroundphaseSoon		= "Sindragosa landing soon"
})

L:SetTimerLocalization({
	TimerNextAirphase		= "Next air phase",
	TimerNextGroundphase	= "Next ground phase",
	AchievementMystic		= "Time to clear Mystic stacks"
})

L:SetOptionLocalization({
	WarnAirphase				= "Announce air phase",
	WarnGroundphaseSoon			= "Show pre-warning for ground phase",
	TimerNextAirphase			= "Show timer for next air phase",
	TimerNextGroundphase		= "Show timer for next ground phase",
	AnnounceFrostBeaconIcons	= "Announce icons for $spell:70126 targets to raid chat<br/>(requires raid leader)",
	ClearIconsOnAirphase		= "Clear all icons before air phase",
	AssignWarnDirectionsCount	= "Assign directions to $spell:70126 targets and count on phase 2",
	AchievementCheck			= "Announce 'All You Can Eat' achievement warnings to raid<br/>(requires promoted status)",
	RangeFrame					= "Show dynamic range frame (10/20) based on last used boss ability and player debuffs"
})

L:SetMiscLocalization({
	YellAirphase		= "Your incursion ends here! None shall survive!",
	YellPhase2			= "Now, feel my master's limitless power and despair!",
	YellAirphaseDem		= "Rikk zilthuras rikk zila Aman adare tiriosh ",
	YellPhase2Dem		= "Zar kiel xi romathIs zilthuras revos ruk toralar ",
	BeaconIconSet		= "Frost Beacon icon {rt%d} set on %s",
	AchievementWarning	= "Warning: %s has 5 stacks of Mystic Buffet",
	AchievementFailed	= ">> ACHIEVEMENT FAILED: %s has %d stacks of Mystic Buffet <<"
})

L = DBM:GetModLocalization("LichKing")

L:SetGeneralLocalization({
	name = "The Lich King"
})

L:SetWarningLocalization({
	ValkyrWarning			= ">%s< has been grabbed!",
	SpecWarnYouAreValkd		= "You have been grabbed",
	WarnNecroticPlagueJump	= "Necrotic Plague jumped to >%s<",
	SpecWarnValkyrLow		= "Valkyr below 55%"
})

L:SetTimerLocalization({
	TimerRoleplay				= "Roleplay",
	PhaseTransition				= "Phase transition",
	TimerNecroticPlagueCleanse	= "Cleanse Necrotic Plague"
})

L:SetOptionLocalization({
	DefileArrow = "Show an arrow for $spell:72762",
	TimerRoleplay				= "Show timer for roleplay event",
	WarnNecroticPlagueJump		= "Announce $spell:73912 jump targets",
	TimerNecroticPlagueCleanse	= "Show timer to cleanse Necrotic Plague before\nthe first tick",
	PhaseTransition				= "Show time for phase transitions",
	ValkyrWarning				= "Announce who has been grabbed by Val'kyr Shadowguards",
	SpecWarnYouAreValkd			= "Show special warning when you have been grabbed by a Val'kyr Shadowguard",
	AnnounceValkGrabs			= "Announce Val'kyr Shadowguard grab targets to raid chat\n(requires announce to be enabled and promoted status)",
	SpecWarnValkyrLow			= "Show special warning when Valkyr is below 55% HP",
	AnnouncePlagueStack			= "Announce $spell:73912 stacks to raid (10 stacks, every 5 after 10)\n(requires promoted status)",
	ShowFrame					= "Show Val'Kyr Targets frame",
	FrameClassColor				= "Use Class Colors in Val'Kyr Targets frame",
	FrameUpwards				= "Expand Val'Kyr target frame upwards",
	FrameLocked					= "Lock Val'Kyr Targets frame",
	RemoveImmunes				= "Remove immunity spells before exiting Frostmourne room"
})

L:SetMiscLocalization({
	LKPull					= "So the Light's vaunted justice has finally arrived? Shall I lay down Frostmourne and throw myself at your mercy, Fordring?",
	LKRoleplay				= "Is it truly righteousness that drives you? I wonder...",
	ValkGrabbedIcon			= "Valkyr Shadowguard {rt%d} grabbed %s",
	ValkGrabbed				= "Valkyr Shadowguard grabbed %s",
	PlagueStackWarning		= "Warning: %s has %d stacks of Necrotic Plague",
	AchievementCompleted	= ">> ACHIEVEMENT COMPLETE: %s has %d stacks of Necrotic Plague <<",
	FrameTitle				= "Valkyr targets",
	FrameLock				= "Frame Lock",
	FrameClassColor			= "Use Class Colors",
	FrameOrientation		= "Expand upwards",
	FrameHide				= "Hide Frame",
	FrameClose				= "Close",
	FrameGUIDesc			= "Val'Kyr Frame",
	FrameGUIMoveMe			= "Move Val'Kyr Frame"
})

L = DBM:GetModLocalization("ICCTrash")

L:SetGeneralLocalization({
	name = "Icecrown Trash"
})

L:SetWarningLocalization({
	SpecWarnTrapL		= "Trap Activated! - Deathbound Ward released",
	SpecWarnTrapP		= "Trap Activated! - Vengeful Fleshreapers incoming",
	SpecWarnGosaEvent	= "Sindragosa gauntlet started!"
})

L:SetOptionLocalization({
	SpecWarnTrapL		= "Show special warning for Deathbound Ward trap activation",
	SpecWarnTrapP		= "Show special warning for Vengeful Fleshreapers trap activation",
	SpecWarnGosaEvent	= "Show special warning for Sindragosa gauntlet event"
})

L:SetMiscLocalization({
	WarderTrap1			= "Who... goes there...?",
	WarderTrap2			= "I... awaken!",
	WarderTrap3			= "The master's sanctum has been disturbed!",
	FleshreaperTrap1	= "Quickly! We'll ambush them from behind!",
	FleshreaperTrap2	= "You... cannot escape us!",
	FleshreaperTrap3	= "The living... here?!",
	SindragosaEvent		= "You must not approach the Frost Queen. Quickly, stop them!"
})

L = DBM:GetModLocalization("Jaina")

L:SetGeneralLocalization({
	name = "Lady Jaina Proudmoore"
})

L:SetWarningLocalization({
	WarnNextPhase = "Stage %s",
	SpecWarnIceWrath = "Dome – move to the edge",
	SpecWarnWildFlameNear = "Wild Flame nearby – move away"
})

L:SetTimerLocalization({
	TimerCombatStart = "Combat starts",
	TimerFreezing = "Marks freeze"
})

L:SetOptionLocalization({
	TimerCombatStart = "Show time until combat begins",
	TimerFreezing = "Show time until $spell:306523 freezes",
	WarnNextPhase = "Announce stage changes",
	SpecWarnIceWrath = "Warn when the dome appears",
	SpecWarnWildFlameNear = "Warn when $spell:306502 is nearby",
	AnnounceExplosive = "Announce $spell:306487 targets in raid chat",
	RangeFrame = "Show the range frame"
})

L:SetMiscLocalization({
	YellStart = "Jaina? What are you doing? Leave him alone, that's not the Arthas you knew!",
	YellPull = "Jaina... Why...",
	blackIce = "Black Ice",
	ExplosiveIcon = "Flame {rt%d} on %s"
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

L = DBM:GetModLocalization("LordMarrowgar")

L:SetGeneralLocalization({
	name = "Лорд Ребрад"
})

L = DBM:GetModLocalization("Deathwhisper")

L:SetGeneralLocalization({
	name = "Леди Смертный Шепот"
})

L:SetTimerLocalization({
	TimerAdds	= "Призыв помощников"
})

L:SetWarningLocalization({
	WarnReanimating				= "Помощник воскрешается",
	WarnAddsSoon				= "Скоро призыв помощников",
	WarnVengefulShade           = "Мстительный дух на %s",
	SpecWarnVengefulShade		= "Мстительный дух атакует вас - бегите"
})

L:SetOptionLocalization({
	WarnAddsSoon					= "Предупреждать заранее о призыве помощников",
	WarnReanimating					= "Предупреждение при воскрешении помощников",
	TimerAdds						= "Отсчет времени до призыва помощников",
	SpecWarnVengefulShade			= "Спец-предупреждение, когда вас атакует Мстительный дух",
	ShieldHealthFrame				= "Показывать здоровье босса с индикатором здоровья для \n$spell:70842",
	SoundWarnCountingMC				= "Проигрывать звуковой отсчет 5...1 до контроля разума",
	AnnounceVengefulShadeTargets    = "Анонсировать цели духов (неточно)"
})

L:SetMiscLocalization({
	YellPull				= "Как вы смеете ступать в эти священные покои? Это место станет вашей могилой!",
	YellReanimatedFanatic	= "Восстань и обрети истинную форму!",
	ShieldPercent			= "Барьер маны",
	Fanatic1				= "Фанатик культа",
	Fanatic2				= "Кособокий фанатик",
	Fanatic3				= "Воскрешенный фанатик"
})

L = DBM:GetModLocalization("GunshipBattle")

L:SetGeneralLocalization({
	name = "Бой на кораблях"
})

L:SetWarningLocalization({
	WarnAddsSoon	= "Скоро новые помощники"
})

L:SetOptionLocalization({
	WarnAddsSoon		= "Предупреждать заранее о призыве помощников",
	TimerAdds			= "Отсчет времени до новых помощников"
})

L:SetTimerLocalization({
	TimerAdds			= "Призыв помощников"
})

L:SetMiscLocalization({
	PullAlliance	= "Запускайте двигатели! Летим навстречу судьбе.",
	PullHorde		= "Воспряньте, сыны и дочери Орды! Сегодня мы будем биться со смертельным врагом! ЛОК'ТАР ОГАР!",

	AddsAlliance	= "Разрушители, сержанты, в бой!",
	AddsHorde		= "Пехота, сержанты, в бой!",
	MageAlliance	= "Корабль под обстрелом! Боевого мага сюда, пусть заткнет эти пушки!",
	MageHorde		= "Корабль под обстрелом! Заклинателя сюда, пусть заткнет эти пушки!",
	KillAlliance	= "Ну не говорите потом, что я не предупреждал. В атаку, братья и сестры!",
	KillHorde		= "Альянс повержен. Вперед, к Королю-личу!"
})

L = DBM:GetModLocalization("Deathbringer")

L:SetGeneralLocalization({
	name = "Саурфанг Смертоносный"
})

L:SetOptionLocalization({
	RunePowerFrame		= "Показывать здоровье босса + индикатор для $spell:72371",
	RemoveDI			= "Удалите $spell:19752, если используется для предотвращения $spell:72293 (Введите: /rw !rdi off для отключения настройки всему рейду)",
	RemoveHOP			= "Удалите $spell:10278, если используется для предотвращения $spell:72385"
})

L:SetMiscLocalization({
	RemoveDIOff = "Снятие вмешательства отключено по команде %s",
	RunePower			= "Сила крови",
	PullAlliance		= "Все павшие воины Орды, все дохлые псы Альянса – все пополнят армию Короля-лича. Даже сейчас валь'киры воскрешают ваших покойников, чтобы те стали частью Плети!",
	PullHorde			= "Кор'крон, выдвигайтесь! Герои, будьте начеку. Плеть только что..."
})

L = DBM:GetModLocalization("Festergut")

L:SetGeneralLocalization({
	name = "Тухлопуз"
})

L:SetOptionLocalization({
	AnnounceSporeIcons	= "Объявлять метки целей заклинания $spell:69279 в рейд-чат<br/>(требуются права помощника)",
	AchievementCheck	= "Объявлять о провале достижения 'Масок нет!' в рейд-чат<br/>(требуются права помощника)"
})

L:SetMiscLocalization({
	SporeSet			= "Метка Газообразных спор {rt%d} установлена на: %s",
	AchievementFailed	= ">> ДОСТИЖЕНИЕ ПРОВАЛЕНО: %s получил %d стаков Невосприимчивости к гнили <<"
})

L = DBM:GetModLocalization("Rotface")

L:SetGeneralLocalization({
	name = "Гниломорд"
})

L:SetWarningLocalization({
	WarnOozeSpawn				= "Малый слизнюк",
	SpecWarnLittleOoze			= "Малый слизнюк атакует вас - бегите"
})

L:SetOptionLocalization({
	WarnOozeSpawn				= "Предупреждение при появлении Малого слизнюка",
	SpecWarnLittleOoze			= "Спец-предупреждение, когда вас атакует Малый слизнюк",
	TankArrow					= "Показывать стрелку для кайтера Большого слизнюка (экспериментально)"
})

L:SetMiscLocalization({
	YellSlimePipes1	= "Отличные новости, народ! Я починил трубы для подачи ядовитой слизи!",
	YellSlimePipes2	= "Отличные новости, народ! Слизь снова потекла!"
})

L = DBM:GetModLocalization("Putricide")

L:SetGeneralLocalization({
	name = "Профессор Мерзоцид"
})
L:SetMiscLocalization{
	EmoteMalleable	= "|TInterface\\Icons\\inv_misc_herb_evergreenmoss.blp:16|t %s разливает |cFF00FF00вязкую жижу!|r",
	YellPull		= "Отличные новости, народ! Я усовершенствовал штамм чумы, которая уничтожит весь Азерот!",
	YellMalleable	= "Вязкая гадость на мне!",
	YellUnbound		= "Безудержная чума на мне!"
}
L:SetOptionLocalization({
	RemoveDI			= "Удалите $spell:19752, если используется для предотвращения $spell:72451"
})

L = DBM:GetModLocalization("BPCouncil")

L:SetGeneralLocalization({
	name = "Кровавый Совет"
})

L:SetWarningLocalization({
	WarnTargetSwitch		= "Смените цель на: %s",
	WarnTargetSwitchSoon	= "Скоро смена цели"
})

L:SetTimerLocalization({
	TimerTargetSwitch		= "Смена цели"
})

L:SetOptionLocalization({
	WarnTargetSwitch		= "Предупреждение о смене цели",
	WarnTargetSwitchSoon	= "Предупреждать заранее о смене цели",
	TimerTargetSwitch		= "Отсчет времени до смены цели",
	ActivePrinceIcon		= "Устанавливать метку на наполненного силой Принца (череп)",
	ShadowPrisonMetronome	= "Воспроизведите повторяющийся 1-секундный звук щелчка, чтобы избежать $spell:72999"
})

L:SetMiscLocalization({
	Keleseth			= "Принц Келесет",
	Taldaram			= "Принц Талдарам",
	Valanar				= "Принц Валанар",
	FirstPull			= "Глупые смертные. Думали, что одолели нас? Сан'лейн – непобедимые воины Короля-лича. Теперь наши силы едины!",
	EmpoweredFlames		= "Жаркое пламя тянется к (%S+)!"
})

L = DBM:GetModLocalization("Lanathel")

L:SetGeneralLocalization({
	name = "Королева Лана'тель"
})

L:SetMiscLocalization({
	SwarmingShadows			= "Тени собираются и окружают (%S+)!",
	YellFrenzy				= "Я голоден!"
})

L = DBM:GetModLocalization("Valithria")

L:SetGeneralLocalization({
	name = "Валитрия Сноходица"
})

L:SetWarningLocalization({
	WarnPortalOpen	= "Открытие порталов"
})

L:SetTimerLocalization({
	TimerPortalsOpen		= "Открытие порталов",
	TimerPortalsClose		= "закрытие порталов",
	TimerBlazingSkeleton	= "Исторгающий пламя скелет",
	TimerAbom				= "След. поганище (%s)"
})

L:SetOptionLocalization({
	WarnPortalOpen				= "Предупреждение об открытии порталов",
	TimerPortalsOpen			= "Отсчет времени для открытия порталов",
	TimerPortalsClose			= "Обратный отсчет до закрытия порталов",
	TimerBlazingSkeleton		= "Отсчет времени до Исторгающего пламя скелета"
})

L:SetMiscLocalization({
	YellPull		= "Чужаки ворвались во внутренние покои. Уничтожьте зеленого дракона! Пусть останутся лишь кости и прах для воскрешения!",
	YellPortals		= "Я открыла портал в Изумрудный Сон. Там вы найдете спасение, герои..."
})

L = DBM:GetModLocalization("Sindragosa")

L:SetGeneralLocalization({
	name = "Синдрагоса"
})

L:SetWarningLocalization({
	WarnAirphase			= "Воздушная фаза",
	WarnGroundphaseSoon		= "Синдрагоса скоро приземлится"
})

L:SetTimerLocalization({
	TimerNextAirphase		= "След. воздушная фаза",
	TimerNextGroundphase	= "След. наземная фаза",
	AchievementMystic		= "Время для устранения Таинственной энергии"
})

L:SetOptionLocalization({
	WarnAirphase			= "Объявлять воздушную фазу",
	WarnGroundphaseSoon		= "Предупреждать заранее о наземной фазе",
	TimerNextAirphase		= "Отсчет времени до следующей воздушной фазы",
	TimerNextGroundphase	= "Отсчет времени до следующей наземной фазы",
	AnnounceFrostBeaconIcons= "Объявлять метки целей заклинания $spell:70126 в рейд-чат<br/>(требуются права помощника)",
	ClearIconsOnAirphase	= "Снимать все метки перед воздушной фазой",
	AssignWarnDirectionsCount	= "Назначьте направления для целей $spell:70126 и рассчитывайте на фазе 2",
	AchievementCheck		= "Объявлять предупреждения для достижения 'Таинственная дама'<br/>в рейд-чат (требуются права помощника)",
	RangeFrame				= "Показывать игроков с метками в окне проверки дистанции (10 норм., 20 гер.)"
})

L:SetMiscLocalization({
	YellAirphase		= "Здесь ваше вторжение и окончится! Никто не уцелеет.",
	YellPhase2			= "А теперь почувствуйте всю мощь господина и погрузитесь в отчаяние!",
	YellAirphaseDem		= "Rikk zilthuras rikk zila Aman adare tiriosh ",
	YellPhase2Dem		= "Zar kiel xi romathIs zilthuras revos ruk toralar ",
	BeaconIconSet		= "Ледяная метка {rt%d} установлена на: %s",
	AchievementWarning	= "Предупреждение: %s получил 5 стаков Таинственной энергии",
	AchievementFailed	= ">> ДОСТИЖЕНИЕ ПРОВАЛЕНО: %s получил %d стаков Таинственной энергии <<"
})

L = DBM:GetModLocalization("LichKing")

L:SetGeneralLocalization({
	name = "Король-лич"
})

L:SetWarningLocalization({
	ValkyrWarning			= "|3-3(>%s<) схватили!",
	SpecWarnYouAreValkd		= "Вас схватили",
	WarnNecroticPlagueJump	= "Мертвящая чума перепрыгнула на |3-3(>%s<)",
	SpecWarnValkyrLow		= "У Валь'киры меньше 55%"
})

L:SetTimerLocalization({
	TimerRoleplay				= "Представление",
	PhaseTransition				= "Переходная фаза",
	TimerNecroticPlagueCleanse	= "Очищение Мертвящей чумы"
})

L:SetOptionLocalization({
	TimerRoleplay				= "Отсчет времени для представления",
	WarnNecroticPlagueJump		= "Объявлять цели прыжков $spell:73912",
	TimerNecroticPlagueCleanse	= "Отсчет времени для очищения Мертвящей чумы до первого тика",
	PhaseTransition				= "Отсчет времени для переходной фазы",
	ValkyrWarning				= "Объявлять, кого схватили Валь'киры",
	SpecWarnYouAreValkd			= "Спец-предупреждение, когда вас схватила Валь'кира",
	AnnounceValkGrabs			= "Объявлять игроков, схваченных Валь'кирами, в рейд-чат\n(требуются права помощника)",
	SpecWarnValkyrLow			= "Спец-предупреждение, когда у Валь'киры меньше 55% HP",
	AnnouncePlagueStack			= "Объявлять стаки заклинания $spell:73912 в рейд-чат (10\nстаков, далее каждые 5) (требуются права помощника)",
	ShowFrame					= "Показать окно целей Валь'Кир",
	FrameClassColor				= "Использовать цвета классов в окне целей Валь'Кир",
	FrameUpwards				= "Рост окна целей Валь'Кир вверх",
	FrameLocked					= "Зафиксировать окно целей Валь'Кир",
	RemoveImmunes				= "Снимать заклинания иммунитета перед выходом из комнаты Ледяной Скорби",
	DefileArrow					= "Показывать стрелку, когда $spell:72762 около вас"
})

L:SetMiscLocalization({
	LKPull					= "Неужели прибыли наконец хваленые силы Света? Мне бросить Ледяную Скорбь и сдаться на твою милость, Фордринг?",
	LKRoleplay				= "Что движет вами?.. Праведность? Не знаю...",
	ValkGrabbedIcon			= "Валь'кира {rt%d} схватила %s",
	ValkGrabbed				= "Валь'кира схватила %s",
	PlagueStackWarning		= "Предупреждение: %s получил %d стаков Мертвящей чумы",
	AchievementCompleted	= ">> ДОСТИЖЕНИЕ ВЫПОЛНЕНО: %s получил %d стаков Мертвящей чумы <<",
	FrameTitle				= "Цели Валь'Кир",
	FrameLock				= "Закрепить окно",
	FrameClassColor			= "Использовать цвета классов",
	FrameOrientation		= "Рост вверх",
	FrameHide				= "Скрыть окно",
	FrameClose				= "Закрыть",
	FrameGUIDesc			= "Рамка Вал'Кира",
	FrameGUIMoveMe			= "Переместить каркас Вал'Кира"
})

L = DBM:GetModLocalization("Jaina")

L:SetGeneralLocalization({
	name = "Леди Джайна Праудмур"
})

L:SetWarningLocalization({
	WarnNextPhase			= "Фаза %s",
	SpecWarnIceWrath		= "Купол - бегите на край.",
	SpecWarnWildFlameNear	= "Дикое пламя рядом - отойдите."
})

L:SetTimerLocalization({
	TimerCombatStart	= "Начало боя",
	TimerFreezing	= "Заморозка меток"
})

L:SetOptionLocalization({
	TimerCombatStart			= "Отсчет времени до начала боя",
	WarnNextPhase				= "Предупреждать о переходе на следующую фазу",
	SpecWarnIceWrath			= "Спец-предупреждение о фазе купола",
	SpecWarnWildFlameNear		= "Спец-предупреждение, когда $spell:306502 около вас",
	TimerFreezing				= "Отсчет времени до заморозки $spell:306523",
	SetIconOnExplosiveTargets	= DBML.AUTO_ICONS_OPTION_TARGETS:format(306487),
	RangeFrame					= "Показывать игроков в окне проверки дистанции",

	AnnounceExplosive			= "Объявлять цели $spell:306487 в рейде"
})

L:SetMiscLocalization({
	infect		= "заразил",
	blackIce	= "Черный лед",
	YellPull	= "Джайна... Зачем...",
	YellStart	= "Джайна? Что ты делаешь? Оставь его, это не тот Артас, которого ты знала!",

	ExplosiveIcon	= "Пламень {rt%d} установлен на %s"
})

L = DBM:GetModLocalization("ICCTrash")

L:SetGeneralLocalization({
	name = "Icecrown Trash"
})

L:SetWarningLocalization({
	SpecWarnTrapL		= "Ловушка активирована! - Заклятый страж освобожден",
	SpecWarnTrapP		= "Ловушка активирована! - приближаются Мстительные свежеватели",
	SpecWarnGosaEvent	= "Приближаются защитники Синдрагосы!"
})

L:SetOptionLocalization({
	SpecWarnTrapL		= "Спец-предупреждение для активации ловушки",
	SpecWarnTrapP		= "Спец-предупреждение для активации ловушки",
	SpecWarnGosaEvent	= "Спец-предупреждение для активации защитников Синдрагосы"
})

L:SetMiscLocalization({
	WarderTrap1			= "Кто... идет?",
	WarderTrap2			= "Я пробудился...",
	WarderTrap3			= "В покои господина проникли!",
	FleshreaperTrap1	= "Скорей, нападем на них сзади!",
	FleshreaperTrap2	= "Вам не уйти от нас.",
	FleshreaperTrap3	= "Живые? Здесь?!",
	SindragosaEvent		= "Они не должны прорваться к Синдрагосе! Скорее, остановите их!"
})
end
loadModule(pack.modId, pack.private)
end

-- Trash.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("ICCTrash", addon, 6)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetModelID(37007)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)
mod.isTrashMod = true

mod:RegisterEvents(
	"SPELL_AURA_APPLIED 69483 71443 72865 71127 70451 70432 70645 71785 71298 70475",
	"SPELL_AURA_APPLIED_DOSE 69483 71443 72865 71127 70451 70432 70645 71785 71298 70475",
	"SPELL_AURA_REMOVED 70451 70432 70645 71785 71298",
	"SPELL_CAST_START 71022 71088 71123",
	"SPELL_SUMMON",
	"SPELL_DAMAGE",
	"SPELL_MISSED",
	"UNIT_DIED",
	"CHAT_MSG_MONSTER_YELL"
)

local warnDisruptingShout     = mod:NewSpellAnnounce(71022, 2)
local warnDarkReckoning       = mod:NewTargetNoFilterAnnounce(69483, 3)
local warnDeathPlague         = mod:NewTargetNoFilterAnnounce(72865, 4)

local warnZombies             = mod:NewSpellAnnounce(71159, 2)
local warnMortalWound         = mod:NewStackAnnounce(71127, 2, nil, "Tank|Healer")
local warnDecimateSoon        = mod:NewSoonAnnounce(71123, 3)

local warnBloodMirror         = mod:NewTargetNoFilterAnnounce(70451, 3, nil, "Healer|Tank")
local warnBloodSap            = mod:NewTargetNoFilterAnnounce(70432, 4, nil, "Healer|Tank")
local warnChainsofShadow      = mod:NewTargetNoFilterAnnounce(70645, 3, nil, false)

local warnConflag             = mod:NewTargetNoFilterAnnounce(71785, 4, nil, false)
local warnBanish              = mod:NewTargetNoFilterAnnounce(71298, 3, nil, false)

local specWarnDisruptingShout = mod:NewSpecialWarningCast(71022)
local specWarnDarkReckoning   = mod:NewSpecialWarningMoveAway(69483)
local specWarnDeathPlague     = mod:NewSpecialWarningYou(72865)
local specWarnTrapL           = mod:NewSpecialWarning("SpecWarnTrapL")

local specWarnDecimate        = mod:NewSpecialWarningSpell(71123)
local specWarnMortalWound     = mod:NewSpecialWarningStack(71127, "Tank|Healer", 6)
local specWarnTrapP           = mod:NewSpecialWarning("SpecWarnTrapP")
local specWarnBlightBomb      = mod:NewSpecialWarningSpell(71088)

local specWarnGosaEvent       = mod:NewSpecialWarning("SpecWarnGosaEvent")
local specWarnBlade           = mod:NewSpecialWarningMove(70305)

local timerDisruptingShout    = mod:NewCastTimer(3, 71022, nil, nil, nil, 2)
local timerDarkReckoning      = mod:NewTargetTimer(8, 69483, nil, nil, nil, 5)
local timerDeathPlague        = mod:NewTargetTimer(15, 72865, nil, nil, nil, 3)

local timerZombies            = mod:NewNextTimer(20, 71159, nil, nil, nil, 1)
local timerMortalWound        = mod:NewTargetTimer(15, 71127, nil, nil, nil, 5)
local timerDecimate           = mod:NewNextTimer(33, 71123, nil, nil, nil, 2)
local timerBlightBomb         = mod:NewCastTimer(5, 71088, nil, nil, nil, 3)
local timerProfessorEvent     = mod:NewRPTimer(59, 70475, nil, nil, nil, 2)

local timerBloodMirror        = mod:NewTargetTimer(30, 70451, nil, "Healer|Tank", nil, 5)
local timerBloodSap           = mod:NewTargetTimer(8, 70432, nil, "Healer|Tank", nil, 5)
local timerChainsofShadow     = mod:NewTargetTimer(10, 70645, nil, false, nil, 3)

local timerConflag            = mod:NewTargetTimer(10, 71785, nil, false, nil, 3)
local timerBanish             = mod:NewTargetTimer(6, 71298, nil, false, nil, 3)

mod:RemoveOption("HealthFrame")

mod:AddSetIconOption("SetIconOnDarkReckoning", 69483, true, 0, { 8 })
mod:AddSetIconOption("SetIconOnDeathPlague", 72865, true, 7, { 1, 2, 3, 4, 5, 6, 7, 8 })

mod:AddSetIconOption("BloodMirrorIcon", 70451, false, 0, { 2 })

mod:AddSetIconOption("SetIconOnSpear", 71443, true, 0, { 7 })

local eventProfessorStarted = false

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 69483 then
		warnDarkReckoning:Show(args.destName)
		timerDarkReckoning:Start(args.destName)
		if args:IsPlayer() then
			specWarnDarkReckoning:Show()
		end
		if self.Options.SetIconOnDarkReckoning then
			self:SetIcon(args.destName, 8, 8)
		end
	elseif args.spellId == 71443 then
		if self.Options.SetIconOnSpear then
			self:SetIcon(args.destName, 7)
		end
	elseif spellId == 72865 then
		warnDeathPlague:CombinedShow(0.3, args.destName)
		timerDeathPlague:Start(args.destName)
		if args:IsPlayer() then
			specWarnDeathPlague:Show()
		end
		if self.Options.SetIconOnDeathPlague then
			self:SetSortedIcon("roster", 0.3, args.destName, 1, 8, false)
		end
	elseif spellId == 71127 then
		local amount = args.amount or 1
		timerMortalWound:Start(args.destName)
		if amount % 2 == 0 then
			warnMortalWound:Show(args.destName, amount)
			if args:IsPlayer() and amount > 5 then
				specWarnMortalWound:Show(amount)
			end
		end
	elseif spellId == 70451 and args:IsDestTypePlayer() then
		warnBloodMirror:CombinedShow(0.3, args.destName)
		timerBloodMirror:Start(args.destName)
		if self.Options.BloodMirrorIcon then
			self:SetSortedIcon("roster", 0.3, args.destName, 2, 2, true)
		end
	elseif spellId == 70432 then
		warnBloodSap:Show(args.destName)
		timerBloodSap:Start(args.destName)
	elseif spellId == 70645 and args:IsDestTypePlayer() then
		warnChainsofShadow:Show(args.destName)
		timerChainsofShadow:Start(args.destName)
	elseif spellId == 71785 then
		warnConflag:Show(args.destName)
		timerConflag:Start(args.destName)
	elseif spellId == 71298 then
		warnBanish:Show(args.destName)
		timerBanish:Start(args.destName)
	elseif spellId == 70475 and not eventProfessorStarted then
		eventProfessorStarted = true
		timerProfessorEvent:Start()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 70451 then
		timerBloodMirror:Cancel(args.destName)
		self:SetIcon(args.destName, 0)
	elseif spellId == 70432 then
		timerBloodSap:Cancel(args.destName)
	elseif spellId == 70645 then
		timerChainsofShadow:Cancel(args.destName)
	elseif spellId == 71785 then
		timerConflag:Cancel(args.destName)
	elseif spellId == 71298 then
		timerBanish:Cancel(args.destName)
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 71022 then
		warnDisruptingShout:Show()
		specWarnDisruptingShout:Show()
		timerDisruptingShout:Start()
	elseif spellId == 71088 then
		specWarnBlightBomb:Show()
		timerBlightBomb:Start()
	elseif spellId == 71123 then
		specWarnDecimate:Show()
		warnDecimateSoon:Cancel()
		warnDecimateSoon:Schedule(28)
		timerDecimate:Start()
	end
end

function mod:SPELL_SUMMON(args)
	if args.spellId == 71159 and self:AntiSpam(5) then
		warnZombies:Show()
		timerZombies:Start()
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if spellId == 70305 and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnBlade:Show()
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 37025 then
		warnDecimateSoon:Cancel()
		timerDecimate:Cancel()
	elseif cid == 37217 then
		timerZombies:Cancel()
		warnDecimateSoon:Cancel()
		timerDecimate:Cancel()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if (msg == L.WarderTrap1 or msg == L.WarderTrap2 or msg == L.WarderTrap3) and self:LatencyCheck() then
		self:SendSync("WarderTrap")
	elseif (msg == L.FleshreaperTrap1 or msg == L.FleshreaperTrap2 or msg == L.FleshreaperTrap3) and self:LatencyCheck() then
		self:SendSync("FleshTrap")
	elseif msg == L.SindragosaEvent and self:LatencyCheck() then
		self:SendSync("GauntletStart")
	end
end

function mod:OnSync(msg)
	if msg == "WarderTrap" then
		specWarnTrapL:Show()
	elseif msg == "FleshTrap" then
		specWarnTrapP:Show()
	elseif msg == "GauntletStart" then
		specWarnGosaEvent:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheLowerSpire/LordMarrowgar.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("LordMarrowgar", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36612)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 69076",
	"SPELL_AURA_REMOVED 69065 69076",
	"SPELL_CAST_START 69057 70826 72088 72089 69076",
	"SPELL_PERIODIC_DAMAGE",
	"SPELL_PERIODIC_MISSED",
	"SPELL_SUMMON 69062 72669 72670"
)

local preWarnWhirlwind		= mod:NewSoonAnnounce(69076, 3)
local warnBoneSpike			= mod:NewCastAnnounce(69057, 2)
local warnImpale			= mod:NewTargetAnnounce(72669, 3)

local specWarnColdflame		= mod:NewSpecialWarningMove(69146, nil, nil, nil, 1, 2)
local specWarnWhirlwind		= mod:NewSpecialWarningRun(69076, nil, nil, nil, 4, 2)

local timerBoneSpike		= mod:NewCDTimer(18, 69057, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerWhirlwindCD		= mod:NewCDTimer(90, 69076, nil, nil, nil, 2, nil, DBM_COMMON_L.MYTHIC_ICON)
local timerWhirlwind		= mod:NewBuffActiveTimer(20, 69076, nil, nil, nil, 6)

local timerBoneSpikeUp		= mod:NewCastTimer(69057)
local timerWhirlwindStart	= mod:NewCastTimer(3, 69076)

local soundBoneSpike		= mod:NewSound(69057)
local soundBoneStorm		= mod:NewSound(69076)

local berserkTimer			= mod:NewBerserkTimer(600)

mod:AddSetIconOption("SetIconOnImpale", 72669, true, false, {1, 2, 3, 4, 5, 6, 7, 8})

mod.vb.impaleIcon	= 8

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36612, "Lord Marrowgar")
	preWarnWhirlwind:Schedule(40-delay)
	timerWhirlwindCD:Start(45-delay)
	timerBoneSpike:Start(15-delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 36612, "Lord Marrowgar",wipe)
	DBM.BossHealth:Clear()
end
function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 69076 then
		timerWhirlwindStart:Stop()
		specWarnWhirlwind:Show()
		specWarnWhirlwind:Play("justrun")
		timerWhirlwindCD:Start()
		preWarnWhirlwind:Schedule(85)
		if mod:IsDifficulty("heroic10", "heroic25") then
            timerWhirlwind:Start(30)
        elseif mod:IsDifficulty("normal25") then
            timerWhirlwind:Start(30)
            timerBoneSpike:Cancel()
        else
            timerWhirlwind:Start()
            timerBoneSpike:Cancel()
        end

	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 69065 then
		if self.Options.SetIconOnImpale then
			self:RemoveIcon(args.destName)
		end
	elseif spellId == 69076 then
		timerWhirlwind:Cancel()

		if self:IsNormal() then
			timerBoneSpike:Start(15)
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(69057, 70826, 72088, 72089) then
		warnBoneSpike:Show()
		timerBoneSpike:Start()
		timerBoneSpikeUp:Start()
		soundBoneSpike:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\Bone_Spike_cast.mp3")
	elseif args.spellId == 69076 then
		timerWhirlwindCD:Stop()
		local unit = self:GetUnitIdFromGUID(args.sourceGUID)
		local remaining
		if unit then
			local name, _, _, _, _, endTime = UnitCastingInfo(unit)
			if name == args.spellName and endTime then
				remaining = endTime / 1000 - GetTime()
			end
		end
		if not remaining or remaining > 0 then timerWhirlwindStart:Start(remaining) end
		soundBoneStorm:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\Bone_Storm_cast.mp3")
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 69146 or spellId == 70823 or spellId == 70824 or spellId == 70825) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnColdflame:Show()
		specWarnColdflame:Play("runaway")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(69062, 72669, 72670) then
		warnImpale:CombinedShow(0.3, args.sourceName)

		if self.Options.SetIconOnImpale then
			self:SetIcon(args.sourceName, self.vb.impaleIcon)
		end
		if self.vb.impaleIcon < 1 then
			self.vb.impaleIcon = 8
		end
		self.vb.impaleIcon = self.vb.impaleIcon - 1
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheLowerSpire/Deathwhisper.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Deathwhisper", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36855)
mod:SetUsedIcons(4, 5, 6, 7, 8)
mod:RegisterCombat("combat_yell", L.YellPull)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 71289 71001 72108 72109 72110 71237 70674 71204 72906 72908 72905 72907",
	"SPELL_AURA_APPLIED_DOSE 71204",
	"SPELL_AURA_REMOVED 70842",
	"SPELL_CAST_START 71420 72007 72501 72502 70900 70901 72499 72500 72497 72496",
	"SPELL_CAST_SUCCESS 71289",
	"SPELL_INTERRUPT 71420 72007 72501 72502",
	"SPELL_SUMMON 71426",

	"CHAT_MSG_MONSTER_YELL",
	"UNIT_TARGET"
)

local berserkTimer					= mod:NewBerserkTimer(600)

mod:RemoveOption("HealthFrame")
mod:AddBoolOption("ShieldHealthFrame", false, "misc")

mod:AddTimerLine(DBM_COMMON_L.ADDS)
local warnAddsSoon					= mod:NewAnnounce("WarnAddsSoon", 2)
local warnReanimating				= mod:NewAnnounce("WarnReanimating", 3)
local warnDeathDecay				= mod:NewSpellAnnounce(72108, 2)
local warnDarkTransformation		= mod:NewSpellAnnounce(70900, 4)
local warnDarkEmpowerment			= mod:NewSpellAnnounce(70901, 4)

local specWarnVampricMight			= mod:NewSpecialWarningDispel(70674, "MagicDispeller", nil, nil, 1, 2)
local specWarnDarkMartyrdom			= mod:NewSpecialWarningRun(71236, "Melee", nil, nil, 4, 2)

local timerAdds						= mod:NewTimer(60, "TimerAdds", 61131, nil, nil, 1, DBM_COMMON_L.TANK_ICON)

mod:AddTimerLine(L.name)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local warnDominateMind				= mod:NewTargetAnnounce(71289, 3)

local specWarnDeathDecay			= mod:NewSpecialWarningGTFO(71001, nil, nil, nil, 1, 8)

local timerDominateMind				= mod:NewBuffActiveTimer(12, 71289)
local timerDominateMindCD			= mod:NewCDTimer(40, 71289, nil, nil, nil, 3)

mod:AddInfoFrameOption(70842, false)
mod:AddSetIconOption("SetIconOnDeformedFanatic", 70900, true, true, {8})
mod:AddSetIconOption("SetIconOnEmpoweredAdherent", 70901, true, true, {7})
DBM.MindControl:Register(mod, 71289)
mod:AddBoolOption("EqUneqTimer", false, nil, nil, nil, nil, 71289)
mod:AddSetIconOption("SetIconOnDominateMind", 71289, true, false, {4, 5, 6})

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local warnSummonSpirit				= mod:NewSpellAnnounce(71426, 2)
local warnPhase2					= mod:NewPhaseAnnounce(2, 1, nil, nil, nil, nil, nil, 2)
local warnTouchInsignificance		= mod:NewStackAnnounce(71204, 2, nil, "Tank|Healer")

local specWarnCurseTorpor			= mod:NewSpecialWarningYou(71237, nil, nil, nil, 1, 2)
local specWarnTouchInsignificance	= mod:NewSpecialWarningStack(71204, nil, 3, nil, nil, 1, 6)
local specWarnFrostbolt				= mod:NewSpecialWarningInterrupt(72007, "HasInterrupt", nil, 2, 1, 2)
local specWarnVengefulShade			= mod:NewSpecialWarning("SpecWarnVengefulShade", true, nil, nil, nil, 1, 2, nil, 71426, 71426)
local warnVengefulShade             = mod:NewTargetAnnounce(71426, 3)
local timerSummonSpiritCD			= mod:NewCDTimer(10, 71426, nil, true, 2)
local timerFrostboltCast			= mod:NewCastTimer(2, 72007, nil, "HasInterrupt")
local timerTouchInsignificance		= mod:NewTargetTimer(30, 71204, nil, "Tank|Healer", nil, 5)
local yellVengefulShade             = mod:NewYell(71426)
local soundWarnSpirit				= mod:NewSound(71426)
local timerZalpStrel				= mod:NewCDTimer(20, 72906, nil, nil, nil, 2)

local dominateMindTargets = {}
mod.vb.dominateMindIcon = 6
local deformedFanatic
local empoweredAdherent
local shieldName = DBM:GetSpellInfo(70842)
local lastDD = 0
local bband = bit.band
mod:AddBoolOption("AnnounceVengefulShadeTargets", true)

local function showDominateMindWarning(self)
	warnDominateMind:Show(table.concat(dominateMindTargets, "<, >"))
	timerDominateMind:Start()
	table.wipe(dominateMindTargets)
	self.vb.dominateMindIcon = 6
end

local function addsTimer(self)
	timerAdds:Cancel()
	warnAddsSoon:Cancel()
	if self:IsHeroic() then
		warnAddsSoon:Schedule(40)
		self:Schedule(45, addsTimer, self)
		timerAdds:Start(45)
	else
		warnAddsSoon:Schedule(55)
		self:Schedule(60, addsTimer, self)
		timerAdds:Start()
	end
end

local function TrySetTarget(self)
	if DBM:GetRaidRank() >= 1 then
		for i = 1, GetNumRaidMembers() do
			local uId = "raid"..i
			if UnitGUID(uId.."target") == deformedFanatic and self.Options.SetIconOnDeformedFanatic then
				deformedFanatic = nil
				self:SetIcon(uId.."target", 8)
			elseif UnitGUID(uId.."target") == empoweredAdherent and self.Options.SetIconOnEmpoweredAdherent then
				empoweredAdherent = nil
				self:SetIcon(uId.."target", 7)
			end
			if not (deformedFanatic or empoweredAdherent) then
				break
			end
		end
	end
end

function mod:OnCombatStart(delay)
	self:SetStage(1)
	DBM:FireCustomEvent("DBM_EncounterStart", 36855, "Lady Deathwhisper")
	if self.Options.ShieldHealthFrame then
		DBM.BossHealth:Show(L.name)
		DBM.BossHealth:AddBoss(36855, L.name)
		self:ScheduleMethod(0.5, "CreateShildHPFrame")
	end
	berserkTimer:Start(-delay)
	timerAdds:Start(5.5)
	warnAddsSoon:Schedule(2.5)
	self:Schedule(5.5, addsTimer, self)
	if not self:IsDifficulty("normal10") and delay < 27.5 then
		timerDominateMindCD:Start(27.5 - delay)
		DBM.MindControl:Prepare(self, 26.5 - delay)
	end
	table.wipe(dominateMindTargets)
	self.vb.dominateMindIcon = 6
	deformedFanatic = nil
	empoweredAdherent = nil
	if self.Options.InfoFrame then
		DBM.InfoFrame:SetHeader(shieldName)
		DBM.InfoFrame:Show(1, "enemypower", 2)
	end
	self:RegisterShortTermEvents(

		"SWING_DAMAGE"

	)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 36855, "Lady Deathwhisper",wipe)
	DBM.BossHealth:Clear()
	self:UnregisterShortTermEvents()
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

do
	local last = 100
	local function getShieldPercent()

		local unitId = "boss1"
		local guid = UnitGUID(unitId)
		if mod:GetCIDFromGUID(guid) == 36855 then
			last = math.floor(UnitMana(unitId)/UnitManaMax(unitId) * 100)
			return last
		end

		unitId = "boss1"
		guid = UnitGUID(unitId)
		if mod:GetCIDFromGUID(guid) == 36855 then
			last = math.floor(UnitMana(unitId)/UnitManaMax(unitId) * 100)
			return last
		end

		for i = 0, GetNumRaidMembers(), 1 do
			unitId = ((i == 0) and "target") or ("raid"..i.."target")
			guid = UnitGUID(unitId)
			if mod:GetCIDFromGUID(guid) == 36855 then
				last = math.floor(UnitMana(unitId)/UnitManaMax(unitId) * 100)
				return last
			end
		end

		return last
	end
	function mod:CreateShildHPFrame()
		DBM.BossHealth:AddBoss(getShieldPercent, L.ShieldPercent)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId

	if spellId == 71289 then
		self:SPELL_CAST_SUCCESS(args)
	elseif args:IsSpellID(71001, 72108, 72109, 72110) then
		if args:IsPlayer() then
			specWarnDeathDecay:Show()
			specWarnDeathDecay:Play("watchfeet")
		end
		if (GetTime() - lastDD > 5) then
			warnDeathDecay:Show()
			lastDD = GetTime()
		end
	elseif spellId == 71237 and args:IsPlayer() then
		specWarnCurseTorpor:Show()
		specWarnCurseTorpor:Play("targetyou")
	elseif spellId == 70674 and not args:IsDestTypePlayer() and (UnitName("target") == L.Fanatic1 or UnitName("target") == L.Fanatic2 or UnitName("target") == L.Fanatic3) then
		specWarnVampricMight:Show(args.destName)
		specWarnVampricMight:Play("helpdispel")
	elseif spellId == 71204 then
		timerTouchInsignificance:Start(args.destName)
		local amount = args.amount or 1
		if args:IsPlayer() and amount >= 3 then
			specWarnTouchInsignificance:Show(amount)
			specWarnTouchInsignificance:Play("stackhigh")
		else
			warnTouchInsignificance:Show(args.destName, amount)
		end
	elseif args:IsSpellID(72906, 72908, 72905, 72907) then
		timerZalpStrel:Start()
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 70842 then
		self:SetStage(2)
		warnPhase2:Show()
		warnPhase2:Play("ptwo")
		timerSummonSpiritCD:Start(12)
		timerAdds:Cancel()
		warnAddsSoon:Cancel()
		self:Unschedule(addsTimer)
		if self:IsHeroic() then
			timerAdds:Start(45)
			warnAddsSoon:Schedule(40)
			self:Schedule(45, addsTimer, self)
		end
		if self.Options.InfoFrame then
			DBM.InfoFrame:Hide()
		end
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if args:IsSpellID(71420, 72007, 72501, 72502) then
		specWarnFrostbolt:Show(args.sourceName)
		specWarnFrostbolt:Play("kickcast")
		timerFrostboltCast:Start()
	elseif spellId == 70900 then
		warnDarkTransformation:Show()
		if self.Options.SetIconOnDeformedFanatic then
			deformedFanatic = args.sourceGUID
			TrySetTarget(self)
		end
	elseif spellId == 70901 then
		warnDarkEmpowerment:Show()
		if self.Options.SetIconOnEmpoweredAdherent then
			empoweredAdherent = args.sourceGUID
			TrySetTarget(self)
		end
	elseif args:IsSpellID(72499, 72500, 72497, 72496) then
		specWarnDarkMartyrdom:Show()
		specWarnDarkMartyrdom:Play("justrun")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId ~= 71289 then return end
	if self:AntiSpam(2, 71289) then
		timerDominateMindCD:Start()
		DBM.MindControl:Prepare(self, 39)
	end
	if not args.destName or tContains(dominateMindTargets, args.destName) then return end
	if #dominateMindTargets == 0 then self:Schedule(0.3, showDominateMindWarning, self) end
	dominateMindTargets[#dominateMindTargets + 1] = args.destName
	if self.Options.SetIconOnDominateMind then
		self:SetIcon(args.destName, self.vb.dominateMindIcon, 12)
	end
	self.vb.dominateMindIcon = self.vb.dominateMindIcon - 1
end

local extraSpellIds = {
	[71420]= true,
	[72007]= true,
	[72501]= true,
	[72502]= true
}
function mod:SPELL_INTERRUPT(args)
	if type(args.extraSpellId) == "number" and extraSpellIds[args.extraSpellId] then
		timerFrostboltCast:Cancel()
	end
end
local excludeTargets = {}

function mod:ShadeTargets()
    local shadeTargets = {}
    for i = 1, GetNumRaidMembers() do
        if UnitThreatSituation("raid" .. i) and UnitThreatSituation("raid" .. i) >= 2 and not excludeTargets[UnitName("raid" .. i) or ""] then
            shadeTargets[#shadeTargets + 1] = UnitName("raid" .. i)
            if UnitIsUnit("player", "raid" .. i) then

                specWarnVengefulShade:Show()
                yellVengefulShade:Yell()
            end
        end
    end
    if #shadeTargets > 0 then
        warnVengefulShade:Show(table.concat(shadeTargets, "<, >"))
    end
    table.wipe(shadeTargets)
    table.wipe(excludeTargets)
end
function mod:SPELL_SUMMON(args)
	if args.spellId == 71426 and self:AntiSpam(5, 1) then
		warnSummonSpirit:Show()
		timerSummonSpiritCD:Start()
		soundWarnSpirit:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\spirits.mp3")
		if self.Options.AnnounceVengefulShadeTargets then
            for i = 1, GetNumRaidMembers() do
                if UnitThreatSituation("raid" .. i) and UnitThreatSituation("raid" .. i) >= 2 then
                    excludeTargets[UnitName("raid" .. i)] = true
                end
            end
            self:ScheduleMethod(0.2, "ShadeTargets")
        end
	end
end

function mod:SWING_DAMAGE(sourceGUID, _, _, _, _,destFlags)
	if bband(destFlags, COMBATLOG_OBJECT_AFFILIATION_MINE) ~= 0 and
	bband(destFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 and
	self:GetCIDFromGUID(sourceGUID) == 38222 then
		specWarnVengefulShade:Show()
		specWarnVengefulShade:Play("targetyou")
	end
end

function mod:UNIT_TARGET()
	if empoweredAdherent or deformedFanatic then
		TrySetTarget(self)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellReanimatedFanatic or msg:find(L.YellReanimatedFanatic) then
		warnReanimating:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheLowerSpire/GunshipBattle.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("GunshipBattle", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
local addsIcon
local bossID
mod:RegisterCombat("combat")
local creationId
if UnitFactionGroup("player") == "Alliance" then

	mod:RegisterKill("yell", L.KillAlliance)
	creationId = 37215
	mod:SetCreatureID(36939, 37215)
	addsIcon = 23334
	bossID = 36939
else

	mod:RegisterKill("yell", L.KillHorde)
	creationId = 37540
	mod:SetCreatureID(36948, 37540)
	addsIcon = 23336
	bossID = 36948
end

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 71195 71193 71188 69652 69651 72306 69638 69705",
	"SPELL_AURA_APPLIED_DOSE 72306 69638",
	"SPELL_AURA_REMOVED 69705",
	"SPELL_CAST_START 69705",
	"UNIT_SPELLCAST_SUCCEEDED boss1 boss2"
)

local warnBelowZero			= mod:NewSpellAnnounce(69705, 4)
local warnExperienced		= mod:NewTargetAnnounce(71188, 1, nil, false)
local warnVeteran			= mod:NewTargetAnnounce(71193, 2, nil, false)
local warnElite				= mod:NewTargetAnnounce(71195, 3, nil, false)
local warnBattleFury		= mod:NewStackAnnounce(69638, 2, nil, "Tank|Healer", 2)
local warnBladestorm		= mod:NewSpellAnnounce(69652, 3, nil, "Melee")
local warnWoundingStrike	= mod:NewTargetAnnounce(69651, 2)
local warnAddsSoon			= mod:NewAnnounce("WarnAddsSoon", 2, addsIcon)

local timerCombatStart		= mod:NewCombatTimer(47.5)
local timerBelowZeroCD		= mod:NewNextTimer(35, 69705, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON, nil, 1)
local timerBattleFuryActive	= mod:NewBuffActiveTimer(17, 69638, nil, "Tank|Healer", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerAdds				= mod:NewTimer(60, "TimerAdds", addsIcon, nil, nil, 1)

local soundFreeze			= mod:NewSound(69705)

mod:RemoveOption("HealthFrame")

mod.vb.firstMage = false

local function Adds(self)
	timerAdds:Stop()
	timerAdds:Start()
	warnAddsSoon:Cancel()
	warnAddsSoon:Schedule(55)
	self:Unschedule(Adds)
	self:Schedule(60, Adds, self)
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", creationId, "Icecrown Gunship Battle")
	DBM.BossHealth:Clear()
	timerAdds:Start(15-delay)
	warnAddsSoon:Schedule(10)
	self:Schedule(15, Adds, self)
	self.vb.firstMage = false
	if UnitFactionGroup("player") == "Alliance" then
		timerBelowZeroCD:Start(39-delay)
	else
		timerBelowZeroCD:Start(37-delay)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 71195 then
		warnElite:Show(args.destName)
	elseif spellId == 71193 then
		warnVeteran:Show(args.destName)
	elseif spellId == 71188 then
		warnExperienced:Show(args.destName)
	elseif spellId == 69652 then
		warnBladestorm:Show()
	elseif spellId == 69651 then
		warnWoundingStrike:Show(args.destName)
	elseif args:IsSpellID(72306, 69638) and self:GetCIDFromGUID(args.destGUID) == bossID then
		timerBattleFuryActive:Start()
	elseif spellId == 69705 and self:AntiSpam(1, 1) then
		soundFreeze:Play("Interface\\AddOns\\DBM-Core\\sounds\\Alert.mp3")
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(72306, 69638) and self:GetCIDFromGUID(args.destGUID) == bossID then
		if args.amount % 5 == 0 then
			warnBattleFury:Show(args.destName, args.amount or 1)
		end
		timerBattleFuryActive:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 69705 then
		timerBelowZeroCD:Start()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 69705 then
		warnBelowZero:Show()
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(uId, spellName)
	if spellName == GetSpellInfo(72340) then
		DBM:EndCombat(self)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.PullAlliance) then
		timerCombatStart:Start()
	elseif msg:find(L.PullHorde) then
		timerCombatStart:Start(45)
	elseif (msg:find(L.AddsAlliance) or msg:find(L.AddsHorde)) and self:IsInCombat() then
		self:Unschedule(Adds)
		Adds(self)
	elseif (msg:find(L.MageAlliance) or msg == L.MageAlliance) and self:IsInCombat() then
		if not self.vb.firstMage then
			timerBelowZeroCD:Update(34, 39)
			self.vb.firstMage = true
		else
			timerBelowZeroCD:Update(30, 35)
		end
	elseif (msg:find(L.MageHorde) or msg == L.MageHorde) and self:IsInCombat() then
		if not self.vb.firstMage then
			timerBelowZeroCD:Update(34.5, 37)
			self.vb.firstMage = true
		else
			timerBelowZeroCD:Update(32.5, 35)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheLowerSpire/Deathbringer.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Deathbringer", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(37813)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 73058 72378 72293",
	"SPELL_CAST_SUCCESS 72410",
	"SPELL_SUMMON 72172 72173 72356 72357 72358",
	"SPELL_AURA_APPLIED 72293 72385 72441 72442 72443 72737 19753 10278",
	"SPELL_AURA_REMOVED 72385 72441 72442 72443",
	"UNIT_HEALTH boss1"
)

local canShadowmeld = select(2, UnitRace("player")) == "NightElf"
local canVanish = select(2, UnitClass("player")) == "ROGUE"

local timerCombatStart		= mod:NewCombatTimer(42.3)
local enrageTimer			= mod:NewBerserkTimer(480)

mod:RemoveOption("HealthFrame")
mod:AddBoolOption("RunePowerFrame", false, "misc")
mod:AddBoolOption("RemoveDI", false, "misc")
mod:AddBoolOption("RemoveHOP", false, "misc")

mod:AddTimerLine(BOSS)
local warnFrenzySoon		= mod:NewSoonAnnounce(72737, 2, nil, "Tank|Healer")
local warnFrenzy			= mod:NewSpellAnnounce(72737, 2, nil, "Tank|Healer")
local warnBloodNova			= mod:NewSpellAnnounce(72378, 2)
local warnMark 				= mod:NewTargetCountAnnounce(72293, 4, 72293)
local warnBoilingBlood		= mod:NewTargetAnnounce(72385, 2, nil, "Healer")
local warnRuneofBlood		= mod:NewTargetAnnounce(72410, 3, nil, "Tank|Healer")

local specwarnMark			= mod:NewSpecialWarningTarget(72444, nil, false, nil, 1, 2)
local specwarnRuneofBlood	= mod:NewSpecialWarningTaunt(72410, nil, nil, nil, 1, 2)
local specwarnRuneofBloodYou= mod:NewSpecialWarningYou(72410, "Tank")

local timerRuneofBlood		= mod:NewNextTimer(20, 72410, nil, "Tank|Healer", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerBoilingBlood		= mod:NewNextTimer(15.5, 72385, nil, "Healer", nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerBloodNova		= mod:NewNextTimer(20, 72378, nil, nil, nil, 2)

local soundSpecWarnMark		= mod:NewSound(72293, nil, canShadowmeld or canVanish)

mod:AddRangeFrameOption(12, 72378, "Ranged")
mod:AddInfoFrameOption(72370, false)
mod:AddSetIconOption("BoilingBloodIcons", 72385, false, false, {1, 2, 3})

mod:AddTimerLine(DBM_COMMON_L.ADDS)
local warnAddsSoon			= mod:NewPreWarnAnnounce(72173, 10, 3)
local warnAdds				= mod:NewSpellAnnounce(72173, 4)

local timerCallBloodBeast	= mod:NewNextTimer(40, 72173, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON, nil, 3)

mod:AddSetIconOption("BeastIcons", 72173, true, true, {4, 5, 6, 7, 8})

mod.vb.warned_preFrenzy = false
mod.vb.boilingBloodIcon 	= 1
mod.vb.Mark = 0
local boilingBloodTargets = {}
local spellName = DBM:GetSpellInfo(72370)
local UnitGUID = UnitGUID

local function warnBoilingBloodTargets(self)
	warnBoilingBlood:Show(table.concat(boilingBloodTargets, "<, >"))
	table.wipe(boilingBloodTargets)
	self.vb.boilingBloodIcon = 1
	timerBoilingBlood:Start()
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 37813, "Deathbringer Saurfang")
	if self.Options.RunePowerFrame then
		DBM.BossHealth:Show(L.name)
		DBM.BossHealth:AddBoss(37813, L.name)
		self:ScheduleMethod(0.5, "CreateBossRPFrame")
	end
	if self:IsNormal() then
		enrageTimer:Start(-delay)
	else
		enrageTimer:Start(360-delay)
	end
	timerCallBloodBeast:Start(40-delay)
	warnAddsSoon:Schedule(30-delay)
	timerBloodNova:Start(-delay)
	timerRuneofBlood:Start(19.5-delay)
	timerBoilingBlood:Start(19-delay)
	table.wipe(boilingBloodTargets)
	self.vb.warned_preFrenzy = false
	self.vb.boilingBloodIcon = 8
	self.vb.Mark = 0
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(12)
	end
	if self.Options.InfoFrame then
		DBM.InfoFrame:SetHeader(spellName)
		DBM.InfoFrame:Show(1, "enemypower", 2)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 37813, "Deathbringer Saurfang",wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
	DBM.BossHealth:Clear()
end

do
	local last = 0
	local function getRunePowerPercent()
		local guid = UnitGUID("focus")
		if mod:GetCIDFromGUID(guid) == 37813 then
			last = math.floor(UnitPower("focus")/UnitPowerMax("focus") * 100)
			return last
		end
		for i = 0, GetNumRaidMembers(), 1 do
			local unitId = ((i == 0) and "target") or ("raid"..i.."target")
			guid = UnitGUID(unitId)
			if mod:GetCIDFromGUID(guid) == 37813 then
				last = math.floor(UnitPower(unitId)/UnitPowerMax(unitId) * 100)
				return last
			end
		end
		return last
	end
	function mod:CreateBossRPFrame()
		DBM.BossHealth:AddBoss(getRunePowerPercent, L.RunePower)
	end
end

function mod:FallenMarkTarget(targetname)
    if not targetname then return end
    if targetname == UnitName("player") then
		if canShadowmeld then
			soundSpecWarnMark:Play("Interface\\AddOns\\DBM-Core\\sounds\\PlayerAbilities\\Shadowmeld.ogg")
		elseif canVanish then
			soundSpecWarnMark:Play("Interface\\AddOns\\DBM-Core\\sounds\\PlayerAbilities\\Vanish.ogg")
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(73058, 72378) then
		warnBloodNova:Show()
		timerBloodNova:Start()
	elseif args.spellId == 72293 then
        self:BossTargetScanner(37813, "FallenMarkTarget", 0.01, 10)
    end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 72410 then
		warnRuneofBlood:Show(args.destName)
		if not args:IsPlayer() then
			specwarnRuneofBlood:Show(args.destName)
			specwarnRuneofBlood:Play("tauntboss")
		else
			specwarnRuneofBloodYou:Show()
		end
		timerRuneofBlood:Start()
	end
end

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(72172, 72173) or args:IsSpellID(72356, 72357, 72358) then
		if self:AntiSpam(5) then
			warnAdds:Show()
			warnAddsSoon:Schedule(30)
			timerCallBloodBeast:Start()
		end
		if self.Options.BeastIcons then
			if self:IsDifficulty("normal25", "heroic25") then
				self:ScanForMobs(args.destGUID, 0, 8, 5, 0.1, 20, "BeastIcons")
			else
				self:ScanForMobs(args.destGUID, 0, 8, 2, 0.1, 20, "BeastIcons")
			end
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 72293 then
		self.vb.Mark = self.vb.Mark + 1
		warnMark:Show(self.vb.Mark, args.destName)
		specwarnMark:Show(args.destName)
	elseif args:IsSpellID(72385, 72441, 72442, 72443) then
		boilingBloodTargets[#boilingBloodTargets + 1] = args.destName
		if self.Options.BoilingBloodIcons then
			self:SetIcon(args.destName, self.vb.boilingBloodIcon, 15)
		end
		self.vb.boilingBloodIcon = self.vb.boilingBloodIcon + 1
		self:Unschedule(warnBoilingBloodTargets)
		if self:IsDifficulty("normal10", "heroic10") or (self:IsDifficulty("normal25", "heroic25") and #boilingBloodTargets >= 3) then
			warnBoilingBloodTargets(self)
		else
			self:Schedule(0.5, warnBoilingBloodTargets, self)
		end
	elseif spellId == 72737 then
		warnFrenzy:Show()
	elseif spellId == 19753 and args:IsPlayer() and self:IsInCombat() and self.Options.RemoveDI then
		CancelUnitBuff("player", GetSpellInfo(19753))
	elseif spellId == 10278 and args:IsPlayer() and self:IsInCombat() and self.Options.RemoveHOP then
		CancelUnitBuff("player", GetSpellInfo(10278))
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(72385, 72441, 72442, 72443) and self.Options.BoilingBloodIcons then
		self:RemoveIcon(args.destName)
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warned_preFrenzy and self:GetUnitCreatureId(uId) == 37813 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.33 then
		self.vb.warned_preFrenzy = true
		warnFrenzySoon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.PullAlliance, 1, true) then
		timerCombatStart:Start()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(12)
		end
	elseif msg:find(L.PullHorde, 1, true) then
		timerCombatStart:Start(79.5)
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(12)
		end
	end
end

local rdiCtrlFrame = CreateFrame("Frame")
rdiCtrlFrame:RegisterEvent("CHAT_MSG_RAID_WARNING")
rdiCtrlFrame:SetScript("OnEvent", function(_, _, msg)
    if not msg then return end
    msg = msg:lower()
    if (IsRaidLeader() or IsRaidOfficer()) then
        if msg:find("^!rdi%s*off") or msg:find("^!removedi%s*off") or msg:find("^!rdi%s*0") then
            if mod.SendSync then mod:SendSync("RDI", "off")
			end
		end
    end
end)

function mod:OnSync(msg, arg, sender)
    if msg ~= "RDI" or not arg then
		return
	end
    if arg == "off" then
        if self.Options.RemoveDI then
            self.Options.RemoveDI = false
            DBM:AddMsg(L.RemoveDIOff:format(sender or "RL"))
        end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ThePlagueworks/Festergut.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Festergut", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36626)
mod:RegisterCombat("combat")
mod:SetUsedIcons(6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 69195 71219 73031 73032",
	"SPELL_AURA_APPLIED 69279 69166 71912 72219 72551 72552 72553 69240 71218 73019 73020 69291 72101 72102 72103",
	"SPELL_AURA_APPLIED_DOSE 69166 71912 72219 72551 72552 72553 69291 72101 72102 72103",
	"SPELL_AURA_REMOVED 69279",
	"UNIT_SPELLCAST_SUCCEEDED boss1"
)

local warnInhaledBlight		= mod:NewStackAnnounce(69166, 3)
local warnGastricBloat		= mod:NewStackAnnounce(72219, 2, nil, "Tank|Healer")
local warnGasSpore			= mod:NewTargetAnnounce(69279, 4)
local warnVileGas			= mod:NewTargetAnnounce(69240, 3)

local specWarnPungentBlight	= mod:NewSpecialWarningSpell(69195, nil, nil, nil, 2, 2)
local specWarnGasSpore		= mod:NewSpecialWarningYou(69279, nil, nil, nil, 1, 2)
local yellGasSpore			= mod:NewYellMe(69279)
local specWarnVileGas		= mod:NewSpecialWarningYou(69240, nil, nil, nil, 1, 2)
local yellVileGas			= mod:NewYellMe(69240)
local specWarnGastricBloat	= mod:NewSpecialWarningStack(72219, nil, 9, nil, nil, 1, 6)
local specWarnInhaled3		= mod:NewSpecialWarningStack(69166, "Tank", 3, nil, nil, 1, 2)
local specWarnGoo			= mod:NewSpecialWarningDodge(72297, true, nil, nil, 1, 2)

local timerGasSpore			= mod:NewBuffFadesTimer(12, 69279, nil, nil, nil, 3)
local timerVileGas			= mod:NewBuffFadesTimer(6, 69240, nil, "Ranged", nil, 3)
local timerGasSporeCD		= mod:NewNextTimer(40, 69279, nil, nil, nil, 3)
local timerPungentBlight	= mod:NewNextTimer(34, 69195, nil, nil, nil, 2)
local timerInhaledBlight	= mod:NewNextTimer(34, 69166, nil, nil, nil, 6)
local timerGastricBloat		= mod:NewTargetTimer(100, 72219, nil, "Tank|Healer", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerGastricBloatCD	= mod:NewCDTimer(12, 72219, nil, "Tank|Healer", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerGooCD			= mod:NewCDTimer(10, 72297, nil, nil, nil, 3)

local berserkTimer			= mod:NewBerserkTimer(300)

mod:AddRangeFrameOption(8, 69240, "Ranged")
mod:AddSetIconOption("SetIconOnGasSpore", 69279, true, false, {6, 7, 8})
mod:AddBoolOption("AnnounceSporeIcons", false, "announce", nil, nil, nil, 69279)
mod:AddBoolOption("AchievementCheck", false, "announce", nil, nil, nil, 4615, "achievement")

local gasSporeTargets	= {}
local gasSporeIconTargets	= {}
local vileGasTargets	= {}
mod.vb.gasSporeCast 	= 0
mod.vb.warnedfailed = false

local function ClearSporeTargets()
	table.wipe(gasSporeIconTargets)
end

do

	function mod:SetSporeIcons()
		table.sort(gasSporeIconTargets, function(v1,v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		local gasSporeIcon = 8
		for _, v in ipairs(gasSporeIconTargets) do
			if self.Options.AnnounceSporeIcons and DBM:GetRaidRank() > 0 then
				SendChatMessage(L.SporeSet:format(gasSporeIcon, DBM:GetUnitFullName(v)), "RAID")
			end
			self:SetIcon(v, gasSporeIcon)
			gasSporeIcon = gasSporeIcon - 1
		end
		self:Schedule(5, ClearSporeTargets)
	end
end

local function warnGasSporeTargets()
	warnGasSpore:Show(table.concat(gasSporeTargets, "<, >"))
	timerGasSpore:Start()
	table.wipe(gasSporeTargets)
end

local function warnVileGasTargets()
	warnVileGas:Show(table.concat(vileGasTargets, "<, >"))
	table.wipe(vileGasTargets)
	timerVileGas:Start()
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36626, "Festergut")
	berserkTimer:Start(-delay)
	timerInhaledBlight:Start(-delay)
	timerGasSporeCD:Start(20-delay)
	table.wipe(gasSporeTargets)
	table.wipe(vileGasTargets)
	table.wipe(gasSporeIconTargets)
	self.vb.gasSporeCast = 0
	self.vb.warnedfailed = false
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(8)
	end
	if self:IsHeroic() then
		timerGooCD:Start(13-delay)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 36626, "Festergut",wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(69195, 71219, 73031, 73032) then
		specWarnPungentBlight:Show()
		specWarnPungentBlight:Play("aesoon")
		timerInhaledBlight:Start(38)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 69279 then
		gasSporeTargets[#gasSporeTargets + 1] = args.destName
		self.vb.gasSporeCast = self.vb.gasSporeCast + 1
		if (self.vb.gasSporeCast < 9 and self:IsDifficulty("normal25", "heroic25")) or (self.vb.gasSporeCast < 6 and self:IsDifficulty("normal10", "heroic10")) then
			timerGasSporeCD:Start()
		elseif (self.vb.gasSporeCast >= 9 and self:IsDifficulty("normal25", "heroic25")) or (self.vb.gasSporeCast >= 6 and self:IsDifficulty("normal10", "heroic10")) then
			timerGasSporeCD:Start(50)
			self.vb.gasSporeCast = 0
		end
		if args:IsPlayer() then
			specWarnGasSpore:Show()
			specWarnGasSpore:Play("targetyou")
			yellGasSpore:Yell()
		end
		if self.Options.SetIconOnGasSpore then
			table.insert(gasSporeIconTargets, DBM:GetRaidUnitId(args.destName))
			self:UnscheduleMethod("SetSporeIcons")
			if (self:IsDifficulty("normal25", "heroic25") and #gasSporeIconTargets >= 3) or (self:IsDifficulty("normal10", "heroic10") and #gasSporeIconTargets >= 2) then
				self:SetSporeIcons()
			else
				if self:LatencyCheck() then
					self:ScheduleMethod(0.3, "SetSporeIcons")
				end
			end
		end
		self:Unschedule(warnGasSporeTargets)
		if #gasSporeTargets >= 3 then
			warnGasSporeTargets()
		else
			self:Schedule(0.3, warnGasSporeTargets)
		end
	elseif args:IsSpellID(69166, 71912) then
		local amount = args.amount or 1
		warnInhaledBlight:Show(args.destName, amount)
		if amount >= 3 then
			specWarnInhaled3:Show(amount)
			specWarnInhaled3:Play("defensive")
			timerPungentBlight:Start()
		else
			timerInhaledBlight:Start()
		end
	elseif args:IsSpellID(72219, 72551, 72552, 72553) then
		local amount = args.amount or 1
		warnGastricBloat:Show(args.destName, amount)
		timerGastricBloat:Start(args.destName)
		timerGastricBloatCD:Start()
		if args:IsPlayer() and amount >= 9 then
			specWarnGastricBloat:Show(amount)
			specWarnGastricBloat:Play("stackhigh")
		end
	elseif args:IsSpellID(69240, 71218, 73019, 73020) and args:IsDestTypePlayer() then
		vileGasTargets[#vileGasTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnVileGas:Show()
			specWarnVileGas:Play("scatter")
			yellVileGas:Yell()
		end
		self:Unschedule(warnVileGasTargets)
		self:Schedule(0.8, warnVileGasTargets)
	elseif args:IsSpellID(69291, 72101, 72102, 72103) and args:IsDestTypePlayer() then
		local amount = args.amount or 1
		if self.Options.AchievementCheck and DBM:GetRaidRank() > 0 and not self.vb.warnedfailed and self:AntiSpam(3, 1) then
			if amount == 3 then
				self.vb.warnedfailed = true
				SendChatMessage(L.AchievementFailed:format(args.destName, amount), "RAID_WARNING")
			end
		end
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 69279 then
		if self.Options.SetIconOnGasSpore then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(uId, spellName)
	if spellName == GetSpellInfo(72299) then
		specWarnGoo:Show()
		specWarnGoo:Play("watchstep")
		if self:IsDifficulty("heroic25") then
			timerGooCD:Start()
		else
			timerGooCD:Start(15)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ThePlagueworks/Rotface.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Rotface", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36627)
mod:SetUsedIcons(7, 8)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 69508 69774 69839",
	"SPELL_AURA_APPLIED 71208 69760 69558 69674 71224 73022 73023 72272 72273",
	"SPELL_AURA_APPLIED_DOSE 69558",
	"SPELL_CAST_SUCCESS 72272 72273",
	"SPELL_AURA_REMOVED 69674 71224 73022 73023",
	"CHAT_MSG_MONSTER_YELL"
)

local warnSlimeSpray			= mod:NewSpellAnnounce(69508, 2)
local warnMutatedInfection		= mod:NewTargetAnnounce(69674, 4)
local warnRadiatingOoze			= mod:NewSpellAnnounce(69760, 3)
local warnOozeSpawn				= mod:NewAnnounce("WarnOozeSpawn", 1)
local warnStickyOoze			= mod:NewSpellAnnounce(69774, 1)
local warnUnstableOoze			= mod:NewStackAnnounce(69558, 2)
local warnVileGas				= mod:NewTargetAnnounce(72272, 3)

local specWarnMutatedInfection	= mod:NewSpecialWarningYou(69674, nil, nil, nil, 1, 2)
local specWarnStickyOoze		= mod:NewSpecialWarningMove(69774, nil, nil, nil, 1, 2)
local specWarnOozeExplosion		= mod:NewSpecialWarningDodge(69839, nil, nil, nil, 1, 2)
local specWarnSlimeSpray		= mod:NewSpecialWarningSpell(69508, false, nil, nil, 1, 2)
local specWarnRadiatingOoze		= mod:NewSpecialWarningSpell(69760, "-Tank", nil, nil, 1, 2)
local specWarnLittleOoze		= mod:NewSpecialWarning("SpecWarnLittleOoze", false, nil, nil, 1, 2)
local specWarnVileGas			= mod:NewSpecialWarningYou(72272, nil, nil, nil, 1, 2)

local timerStickyOoze			= mod:NewNextTimer(16, 69774, nil, "Tank", nil, 5)
local timerWallSlime			= mod:NewNextTimer(25, 69789)
local timerSlimeSpray			= mod:NewNextTimer(21, 69508, nil, nil, nil, 3)
local timerMutatedInfection		= mod:NewTargetTimer(12, 69674, nil, nil, nil, 3)
local timerOozeExplosion		= mod:NewCastTimer(4, 69839, nil, nil, nil, 2, nil, DBM_COMMON_L.MYTHIC_ICON, nil, 3)
local timerVileGasCD			= mod:NewNextTimer(30, 72272, nil, nil, nil, 3)

mod:AddRangeFrameOption(10, 72272, "Ranged")
mod:AddSetIconOption("InfectionIcon", 69674, true, false, {7, 8})
mod:AddBoolOption("TankArrow", true, nil, nil, nil, nil, 69674)

local RFVileGasTargets	= {}
local spamOoze = 0
mod.vb.InfectionIcon = 8

local function warnRFVileGasTargets()
	warnVileGas:Show(table.concat(RFVileGasTargets, "<, >"))
	table.wipe(RFVileGasTargets)
	timerVileGasCD:Start()
end

local function WallSlime(self)
	self:Unschedule(WallSlime)
	if self:IsInCombat() then
		timerWallSlime:Start()
		self:Schedule(20, WallSlime, self)
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36627, "Rotface")
	timerWallSlime:Start(9-delay)
	timerSlimeSpray:Start(20-delay)
	timerVileGasCD:Start(29-delay)
	self:Schedule(25-delay, WallSlime, self)
	self.vb.InfectionIcon = 8
	spamOoze = 0
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(10)
	end
	self:RegisterShortTermEvents(
		"SPELL_DAMAGE",
		"SPELL_MISSED",
		"SWING_DAMAGE",
		"SWING_MISSED"
	)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 36627, "Rotface", wipe)
	self:UnregisterShortTermEvents()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 69508 then
		timerSlimeSpray:Start()
		specWarnSlimeSpray:Show()
		warnSlimeSpray:Show()
	elseif spellId == 69774 then
		timerStickyOoze:Start()
		warnStickyOoze:Show()
	elseif spellId == 69839 then
		if GetTime() - spamOoze < 4 then
			specWarnOozeExplosion:Cancel()
			specWarnOozeExplosion:CancelVoice()
		end
		if GetTime() - spamOoze < 4 or GetTime() - spamOoze > 5 then
			timerOozeExplosion:Start()
			specWarnOozeExplosion:Schedule(4)
			specWarnOozeExplosion:ScheduleVoice(4, "watchstep")
		end
		spamOoze = GetTime()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 71208 and args:IsPlayer() then
		specWarnStickyOoze:Show()
		specWarnStickyOoze:Play("runaway")
	elseif spellId == 69760 then
		warnRadiatingOoze:Show()
	elseif spellId == 69558 then
		warnUnstableOoze:Show(args.destName, args.amount or 1)
	elseif args:IsSpellID(69674, 71224, 73022, 73023) then
		timerMutatedInfection:Start(args.destName)
		if args:IsPlayer() then
			specWarnMutatedInfection:Show()
			specWarnMutatedInfection:Play("movetotank")
		else
			warnMutatedInfection:Show(args.destName)
		end
		if self.Options.InfectionIcon then
			self:SetIcon(args.destName, self.vb.InfectionIcon, 12)
		end
		if self.vb.InfectionIcon == 8 then
			self.vb.InfectionIcon = 7
		else
			self.vb.InfectionIcon = 8
		end
	elseif args:IsSpellID(72272, 72273) and args:IsDestTypePlayer() then
		RFVileGasTargets[#RFVileGasTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnVileGas:Show()
			specWarnVileGas:Play("scatter")
		end
		self:Unschedule(warnRFVileGasTargets)
		self:Schedule(2.5, warnRFVileGasTargets)
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(72272, 72273) then
		timerVileGasCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(69674, 71224, 73022, 73023) then
		timerMutatedInfection:Cancel(args.destName)
		warnOozeSpawn:Show()
		if self.Options.InfectionIcon then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:SPELL_DAMAGE(sourceGUID, sourceName, sourceFlags, destGUID, _, _, spellId)
	if (spellId == 69761 or spellId == 71212 or spellId == 73026 or spellId == 73027) and destGUID == UnitGUID("player") and self:AntiSpam(3, 1) then
		specWarnRadiatingOoze:Show()
		specWarnRadiatingOoze:Play("runaway")
	elseif (spellId ~= 53189 or spellId ~= 53190 or spellId ~= 53194 or spellId ~= 53195) and self:GetCIDFromGUID(destGUID) == 36899 and bit.band(sourceFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 and self:IsInCombat() then
		if sourceGUID ~= UnitGUID("player") then
			if self.Options.TankArrow then
				DBM.Arrow:ShowRunTo(sourceName, 0, 0)
			end
		end
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:SWING_DAMAGE(sourceGUID, sourceName, sourceFlags, destGUID)
	if self:GetCIDFromGUID(sourceGUID) == 36897 and destGUID == UnitGUID("player") and self:AntiSpam(3, 2) then
		specWarnLittleOoze:Show()
		specWarnLittleOoze:Play("keepmove")
	elseif self:GetCIDFromGUID(destGUID) == 36899 and bit.band(sourceFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 and self:IsInCombat() then
		if sourceGUID ~= UnitGUID("player") then
			if self.Options.TankArrow then
				DBM.Arrow:ShowRunTo(sourceName, 0, 0)
			end
		end
	end
end
mod.SWING_MISSED = mod.SWING_DAMAGE

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if (msg == L.YellSlimePipes1 or msg:find(L.YellSlimePipes1)) or (msg == L.YellSlimePipes2 or msg:find(L.YellSlimePipes2)) then
		WallSlime(self)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ThePlagueworks/Putricide.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Putricide", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36678)
mod:SetUsedIcons(5, 6, 7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 70351 71966 71967 71968 71617 72842 72843 72851 72852 71621 72850 70672 72455 72832 72833 73121 73122 73120 71893",
	"SPELL_CAST_SUCCESS 70341 71255 72855 72856 70911 72615 72295 74280 74281 70852",
	"SPELL_AURA_APPLIED 70447 72836 72837 72838 70672 72455 72832 72833 72451 72463 72671 72672 70542 70539 72457 72875 72876 70352 74118 70353 74119 72855 72856 70911",
	"SPELL_AURA_APPLIED_DOSE 72451 72463 72671 72672 70542",
	"SPELL_AURA_REFRESH 70539 72457 72875 72876 70542",
	"SPELL_AURA_REMOVED 70447 72836 72837 72838 70672 72455 72832 72833 72855 72856 70911 71615 70539 72457 72875 72876 70542",
	"UNIT_HEALTH boss1",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local berserkTimer					= mod:NewBerserkTimer(600)

local timerMutatedSlash				= mod:NewTargetTimer(20, 70542, nil, false, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerRegurgitatedOoze			= mod:NewTargetTimer(20, 70539, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local warnSlimePuddle				= mod:NewSpellAnnounce(70341, 2)
local warnUnstableExperimentSoon	= mod:NewSoonAnnounce(70351, 3)
local warnUnstableExperiment		= mod:NewSpellAnnounce(70351, 4)
local warnVolatileOozeAdhesive		= mod:NewTargetAnnounce(70447, 3)
local warnGaseousBloat				= mod:NewTargetAnnounce(70672, 3)
local warnUnboundPlague				= mod:NewTargetAnnounce(70911, 3, nil, false, nil, nil, nil, true)

local specWarnVolatileOozeAdhesive	= mod:NewSpecialWarningYou(70447, nil, nil, nil, 1, 2)
local specWarnVolatileOozeAdhesiveT	= mod:NewSpecialWarningMoveTo(70447, nil, nil, nil, 1, 2)
local specWarnGaseousBloat			= mod:NewSpecialWarningRun(70672, nil, nil, nil, 4, 2)
local specWarnGaseousBloatCast		= mod:NewSpecialWarningMove(72833, nil, nil, nil, 1, 2)
local specWarnUnboundPlague			= mod:NewSpecialWarningYou(70911, nil, nil, nil, 1, 2, 3)
local yellUnboundPlague				= mod:NewYellMe(70911, false)

local timerGaseousBloat				= mod:NewTargetTimer(20, 70672, nil, nil, nil, 3)
local timerGaseousBloatCast			= mod:NewCastTimer(3, 70672, nil, nil, nil, 3)
local timerSlimePuddleCD			= mod:NewCDTimer(35, 70341, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerUnstableExperimentCD		= mod:NewNextTimer(38, 70351, nil, nil, nil, 1, nil, DBM_COMMON_L.DEADLY_ICON)
local timerUnboundPlagueCD			= mod:NewNextTimer(90, 70911, nil, nil, nil, 3, nil, DBM_COMMON_L.HEROIC_ICON)
local timerUnboundPlague			= mod:NewBuffActiveTimer(12, 70911, nil, nil, nil, 3)

local soundSlimePuddle 				= mod:NewSound(70341)

mod:AddSetIconOption("OozeAdhesiveIcon", 70447, true, false, {8})
mod:AddSetIconOption("GaseousBloatIcon", 70672, true, false, {7})
mod:AddSetIconOption("UnboundPlagueIcon", 70911, true, false, {5})

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local warnPhase2					= mod:NewPhaseAnnounce(2, 2, nil, nil, nil, nil, nil, 2)
local warnChokingGasBombSoon		= mod:NewPreWarnAnnounce(71255, 5, 3, nil, "Melee")
local warnChokingGasBomb			= mod:NewSpellAnnounce(71255, 3, nil, "Melee")

local specWarnChokingGasBomb		= mod:NewSpecialWarningMove(71255, "Melee", nil, nil, 1, 2)
local specWarnMalleableGooCast		= mod:NewSpecialWarningSpell(72295, "Ranged", nil, nil, 2, 2)

local timerChokingGasBombCD			= mod:NewNextTimer(35.5, 71255, nil, nil, nil, 3)
local timerMalleableGooCD			= mod:NewCDTimer(20, 72295, nil, nil, nil, 3)

local soundSpecWarnMalleableGoo		= mod:NewSound(72295, nil, "Ranged")
local soundMalleableGooSoon 		= mod:NewSoundSoon(72295, nil, "Ranged")
local soundSpecWarnChokingGasBomb	= mod:NewSound(71255, nil, "Melee")
local soundChokingGasSoon 			= mod:NewSoundSoon(71255, nil, "Melee")

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3))
local warnPhase3					= mod:NewPhaseAnnounce(3, 2, nil, nil, nil, nil, nil, 2)
local warnMutatedPlague				= mod:NewStackAnnounce(72451, 3, nil, "Tank|Healer|RemoveEnrage")

local timerMutatedPlagueCD			= mod:NewCDTimer(10, 72451, nil, "Tank|Healer|RemoveEnrage", nil, 5, nil, DBM_COMMON_L.TANK_ICON)

mod:AddTimerLine(DBM_COMMON_L.INTERMISSION)
local warnPhase2Soon				= mod:NewPrePhaseAnnounce(2)
local warnPhase3Soon				= mod:NewPrePhaseAnnounce(3)
local warnTearGas					= mod:NewSpellAnnounce(71617, 2)
local warnVolatileExperiment		= mod:NewSpellAnnounce(72843, 4)

local specWarnOozeVariable			= mod:NewSpecialWarningYou(70352, nil, nil, nil, nil, nil, 3)
local specWarnGasVariable			= mod:NewSpecialWarningYou(70353, nil, nil, nil, nil, nil, 3)

local timerNextPhase				= mod:NewPhaseTimer(30)

local redOozeGUIDsCasts = {}
local PuddleTime = 0
local GooTime = 0
local ChokingTime = 0
local UnboundTime = 0
mod.vb.warned_preP2 = false
mod.vb.warned_preP3 = false

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36678, "Professor Putricide")
	self:SetStage(1)
	berserkTimer:Start(-delay)
	timerSlimePuddleCD:Start(10-delay)
	timerUnstableExperimentCD:Start(30-delay)
	warnUnstableExperimentSoon:Schedule(25-delay)
	table.wipe(redOozeGUIDsCasts)
	PuddleTime = 0
	GooTime = 0
	ChokingTime = 0
	UnboundTime = 0
	self.vb.warned_preP2 = false
	self.vb.warned_preP3 = false
	if self:IsHeroic() then
		timerUnboundPlagueCD:Start(20-delay)
	end
end
function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 36678, "Professor Putricide",wipe)
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if args:IsSpellID(70351, 71966, 71967, 71968) then
		warnUnstableExperimentSoon:Cancel()
		warnUnstableExperiment:Show()
		timerUnstableExperimentCD:Start()
		warnUnstableExperimentSoon:Schedule(33)
	elseif spellId == 71617 then
		warnTearGas:Show()
	elseif args:IsSpellID(72842, 72843) then
		warnVolatileExperiment:Show()
		warnUnstableExperimentSoon:Cancel()
		warnChokingGasBombSoon:Cancel()
		timerUnstableExperimentCD:Cancel()
		timerMalleableGooCD:Cancel()
		timerSlimePuddleCD:Cancel()
		timerChokingGasBombCD:Cancel()
		timerUnboundPlagueCD:Cancel()
	elseif args:IsSpellID(72851, 72852, 71621, 72850) then
		warnUnstableExperimentSoon:Cancel()
		timerUnstableExperimentCD:Cancel()
		timerSlimePuddleCD:Cancel()
		timerUnboundPlagueCD:Cancel()
		timerSlimePuddleCD:Start(65-(GetTime()-PuddleTime))
		if (GetTime()-PuddleTime) > 35 then
			timerUnstableExperimentCD:Start(90-(GetTime()-PuddleTime))
		else
			timerUnstableExperimentCD:Start(55-(GetTime()-PuddleTime))
		end
		if self:IsHeroic() then
			self:ScheduleMethod(35, "NextPhase")
			timerNextPhase:Start(35)
			timerMalleableGooCD:Start(45.5)
			soundMalleableGooSoon:Schedule(45.5-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\malleable_soon.mp3")
			timerChokingGasBombCD:Start(57)
			soundChokingGasSoon:Schedule(57-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\choking_soon.mp3")
			warnChokingGasBombSoon:Schedule(57-5)
			timerUnboundPlagueCD:Start(120-(GetTime()-UnboundTime))
		else
			timerNextPhase:Start(9.5)
			timerMalleableGooCD:Start(19)
			soundMalleableGooSoon:Schedule(19-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\malleable_soon.mp3")
			timerChokingGasBombCD:Start(30.5)
			soundChokingGasSoon:Schedule(30.5-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\choking_soon.mp3")
			warnChokingGasBombSoon:Schedule(30.5-5)
		end
	elseif args:IsSpellID(70672, 72455, 72832, 72833) then
		timerGaseousBloatCast:Start()
		if not redOozeGUIDsCasts[args.sourceGUID] then
			redOozeGUIDsCasts[args.sourceGUID] = 1
		else
			redOozeGUIDsCasts[args.sourceGUID] = redOozeGUIDsCasts[args.sourceGUID] + 1
		end
		if redOozeGUIDsCasts[args.sourceGUID] > 1 then
			specWarnGaseousBloatCast:Show()
			specWarnGaseousBloatCast:Play("targetchange")
		end
	elseif args:IsSpellID(73121, 73122, 73120, 71893) then
		timerUnstableExperimentCD:Cancel()
		timerMalleableGooCD:Cancel()
		timerSlimePuddleCD:Cancel()
		timerChokingGasBombCD:Cancel()
		timerUnboundPlagueCD:Cancel()
		timerSlimePuddleCD:Start(65-(GetTime()-PuddleTime))
		timerMalleableGooCD:Start(50-(GetTime()-GooTime))
		soundMalleableGooSoon:Schedule((50-(GetTime()-GooTime))-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\malleable_soon.mp3")
		timerChokingGasBombCD:Start(66-(GetTime()-ChokingTime))
		soundChokingGasSoon:Schedule((66-(GetTime()-ChokingTime))-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\choking_soon.mp3")
		warnChokingGasBombSoon:Schedule((66-(GetTime()-ChokingTime))-5)
		if self:IsDifficulty("heroic10") then
			self:ScheduleMethod(38, "NextPhase")
			timerNextPhase:Start(38)
			timerUnboundPlagueCD:Start(120-(GetTime()-UnboundTime))
		elseif mod:IsDifficulty("heroic25") then
			self:ScheduleMethod(28, "NextPhase")
			timerNextPhase:Start(28)
			timerUnboundPlagueCD:Start(120-(GetTime()-UnboundTime))
		else
			timerNextPhase:Start(12.5)
		end
	end
end

function mod:NextPhase()
	self:NextStage()
	if self.vb.phase == 2 then
		warnPhase2:Show()
		warnPhase2:Play("ptwo")
	elseif self.vb.phase == 3 then
		warnPhase3:Show()
		warnPhase3:Play("pthree")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 70341 and self:AntiSpam(5, 1) then
		warnSlimePuddle:Show()
		soundSlimePuddle:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\puddle_cast.mp3")
		timerSlimePuddleCD:Start()
		PuddleTime = GetTime()
	elseif spellId == 71255 then
		warnChokingGasBomb:Show()
		specWarnChokingGasBomb:Show()
		soundSpecWarnChokingGasBomb:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\choking.mp3")
		soundChokingGasSoon:Cancel()
		soundChokingGasSoon:Schedule(35.5-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\choking_soon.mp3")
		timerChokingGasBombCD:Start()
		warnChokingGasBombSoon:Schedule(30.5)
		ChokingTime = GetTime()
	elseif args:IsSpellID(72855, 72856, 70911) then
		timerUnboundPlagueCD:Start()
		UnboundTime = GetTime()
	elseif args:IsSpellID(70852, 72615, 72295, 74280, 74281) and self:AntiSpam(3, "goo") then

		specWarnMalleableGooCast:Show()

		timerMalleableGooCD:Start()
		soundSpecWarnMalleableGoo:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\malleable.mp3")
		soundMalleableGooSoon:Cancel()
		soundMalleableGooSoon:Schedule(20-3, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\malleable_soon.mp3")
		GooTime = GetTime()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(70447, 72836, 72837, 72838) then
		if args:IsPlayer() then
			specWarnVolatileOozeAdhesive:Show()
		elseif not self:IsTank() then
			specWarnVolatileOozeAdhesiveT:Show(args.destName)
			specWarnVolatileOozeAdhesiveT:Play("helpsoak")
		else
			warnVolatileOozeAdhesive:Show(args.destName)
		end
		if self.Options.OozeAdhesiveIcon then
			self:SetIcon(args.destName, 8, 8)
		end
	elseif args:IsSpellID(70672, 72455, 72832, 72833) then
		timerGaseousBloat:Start(args.destName)
		if args:IsPlayer() then
			specWarnGaseousBloat:Show()
			specWarnGaseousBloat:Play("justrun")
			specWarnGaseousBloat:ScheduleVoice(1.5, "keepmove")
		else
			warnGaseousBloat:Show(args.destName)
		end
		if self.Options.GaseousBloatIcon then
			self:SetIcon(args.destName, 7, 20)
		end

	elseif args:IsSpellID(72451, 72463, 72671, 72672) then
		warnMutatedPlague:Show(args.destName, args.amount or 1)
		timerMutatedPlagueCD:Start()
	elseif spellId == 70542 then
		timerMutatedSlash:Show(args.destName)
	elseif args:IsSpellID(70539, 72457, 72875, 72876) then
		timerRegurgitatedOoze:Show(args.destName)
	elseif args:IsSpellID(70352, 74118) then
		if args:IsPlayer() then
			specWarnOozeVariable:Show()
		end
	elseif args:IsSpellID(70353, 74119) then
		if args:IsPlayer() then
			specWarnGasVariable:Show()
		end
	elseif args:IsSpellID(72855, 72856, 70911) then
		if self.Options.UnboundPlagueIcon then
			self:SetIcon(args.destName, 5, 20)
		end
		if args:IsPlayer() then
			specWarnUnboundPlague:Show()
			specWarnUnboundPlague:Play("targetyou")
			timerUnboundPlague:Start()
			yellUnboundPlague:Yell()
		else
			warnUnboundPlague:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(72451, 72463, 72671, 72672) then
		warnMutatedPlague:Show(args.destName, args.amount or 1)
		timerMutatedPlagueCD:Start()
	elseif args.spellId == 70542 then
		timerMutatedSlash:Show(args.destName)
	end
end

function mod:SPELL_AURA_REFRESH(args)
	if args:IsSpellID(70539, 72457, 72875, 72876) then
		timerRegurgitatedOoze:Show(args.destName)
	elseif args.spellId == 70542 then
		timerMutatedSlash:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if args:IsSpellID(70447, 72836, 72837, 72838) then
		if self.Options.OozeAdhesiveIcon then
			self:RemoveIcon(args.destName)
		end
	elseif args:IsSpellID(70672, 72455, 72832, 72833) then
		timerGaseousBloat:Cancel(args.destName)
		if self.Options.GaseousBloatIcon then
			self:RemoveIcon(args.destName)
		end
	elseif args:IsSpellID(72855, 72856, 70911) then
		timerUnboundPlague:Stop(args.destName)
		if self.Options.UnboundPlagueIcon then
			self:RemoveIcon(args.destName)
		end
	elseif spellId == 71615 and self:AntiSpam(5, 2) then
		self:NextPhase()
	elseif args:IsSpellID(70539, 72457, 72875, 72876) then
		timerRegurgitatedOoze:Cancel(args.destName)
	elseif spellId == 70542 then
		timerMutatedSlash:Cancel(args.destName)
	end
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) == 36678 then
		if self:GetStage() == 1 and not self.vb.warned_preP2  and DBM:GetBossHPByUnitID(uId) <= 83 then
			self.vb.warned_preP2 = true
			warnPhase2Soon:Show()
			warnPhase2Soon:Play("nextphasesoon")
		elseif self:GetStage() == 2 and not self.vb.warned_preP3  and  DBM:GetBossHPByUnitID(uId) <= 38 then
			self.vb.warned_preP3 = true
			warnPhase3Soon:Show()
			warnPhase3Soon:Play("nextphasesoon")
		elseif DBM:GetBossHPByUnitID(uId) == 0.35 then
			warnUnstableExperimentSoon:Cancel()
			warnChokingGasBombSoon:Cancel()
			soundMalleableGooSoon:Cancel()
			soundChokingGasSoon:Cancel()
		end
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.EmoteMalleable then
		specWarnMalleableGooCast:Show()

		timerMalleableGooCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheCrimsonHall/BPCouncil.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("BPCouncil", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(37970, 37972, 37973)
mod:SetUsedIcons(1, 5, 6, 7, 8)
mod:SetBossHPInfoToHighest()
mod:SetMinSyncRevision(20220630221430)

mod:SetBossHealthInfo(
	37972, L.Keleseth,
	37970, L.Valanar,
	37973, L.Taldaram
)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 72999",
	"SPELL_CAST_START 72037 72039 73037 73038 73039 71718 72040",
	"SPELL_AURA_APPLIED 70952 70981 70982 72999 71807 72796 72797 72798",
	"SPELL_AURA_APPLIED_DOSE 72999",
	"SPELL_SUMMON 71943",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_TARGET_UNFILTERED",
	"UNIT_SPELLCAST_SUCCEEDED boss1 boss2 boss3"
)

local warnTargetSwitch			= mod:NewAnnounce("WarnTargetSwitch", 3, 70952)
local warnTargetSwitchSoon		= mod:NewAnnounce("WarnTargetSwitchSoon", 2, 70952)

local timerCombatStart			= mod:NewCombatTimer(22)
local timerTargetSwitch			= mod:NewTimer(47, "TimerTargetSwitch", 70952)
local berserkTimer				= mod:NewBerserkTimer(600)

mod:AddRangeFrameOption("12")
mod:AddBoolOption("ActivePrinceIcon", false)

local specWarnShadowPrison		= mod:NewSpecialWarningStack(72999, nil, 6, nil, nil, 1, 6, 3)

local timerShadowPrison			= mod:NewBuffFadesTimer(10, 72999, nil, nil, nil, 5)

mod:AddBoolOption("ShadowPrisonMetronome", false, "misc", nil, nil, nil, 72999)

local warnKineticBomb			= mod:NewSpellAnnounce(72053, 3, nil, "Ranged")

local timerKineticBombCD		= mod:NewCDTimer(18, 72053, nil, "Ranged", nil, 1)

local soundKineticBomb			= mod:NewSound(72053, nil, "Ranged")

mod:AddSetIconOption("SetIconOnKineticBomb", 72053, true, true, {5, 6, 7})

mod:AddTimerLine(L.Valanar)
local warnShockVortex			= mod:NewTargetAnnounce(72037, 3)

local specWarnVortex			= mod:NewSpecialWarningYou(72037, nil, nil, nil, 1, 2)
local yellVortex				= mod:NewYellMe(72037)
local specWarnVortexNear		= mod:NewSpecialWarningClose(72037, nil, nil, nil, 1, 2)
local specWarnEmpoweredShockV	= mod:NewSpecialWarningMoveAway(72039, nil, nil, nil, 1, 2)

local timerShockVortex			= mod:NewCDTimer(20, 72037, nil, nil, nil, 3, nil, nil, true)
local timerEmpoweredShockVortex	= mod:NewCDTimer(30, 72039, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, true)

local soundSpecWarnVortexNear	= mod:NewSoundClose(72037)
local soundEmpoweredShockV		= mod:NewSound(72039)

mod:AddArrowOption("VortexArrow", 72037, true)

mod:AddTimerLine(L.Taldaram)
local warnConjureFlames			= mod:NewCastAnnounce(71718, 2)
local warnEmpoweredFlamesCast	= mod:NewCastAnnounce(72040, 3)
local warnEmpoweredFlames		= mod:NewTargetAnnounce(72040, 4)
local warnGliteringSparks		= mod:NewTargetAnnounce(71807, 2, nil, false)

local specWarnEmpoweredFlames	= mod:NewSpecialWarningRun(72040, nil, nil, nil, 4, 2)
local yellEmpoweredFlames		= mod:NewYellMe(72040)

local timerConjureFlamesCD		= mod:NewCDTimer(20, 71718, nil, nil, nil, 3)
local timerGlitteringSparksCD	= mod:NewCDTimer(20, 71807, nil, nil, nil, 2)

local soundEmpoweredFlames		= mod:NewSound(72040)

mod:AddSetIconOption("EmpoweredFlameIcon", 72040, true, false, {1})

mod:AddTimerLine(L.Keleseth)
local warnDarkNucleus			= mod:NewSpellAnnounce(71943, 1, nil, false)

local timerDarkNucleusCD		= mod:NewCDTimer(10, 71943, nil, false, nil, 5)

mod.vb.kineticIcon = 7
local activePrince
local glitteringSparksTargets	= {}

local function warnGlitteringSparksTargets()
	warnGliteringSparks:Show(table.concat(glitteringSparksTargets, "<, >"))
	table.wipe(glitteringSparksTargets)
	timerGlitteringSparksCD:Start()
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 37970, "Blood Prince Council")
	self.vb.kineticIcon = 7
	berserkTimer:Start(-delay)
	warnTargetSwitchSoon:Schedule(42-delay)
	warnTargetSwitchSoon:ScheduleVoice(42, "swapsoon")
	timerTargetSwitch:Start(-delay)
	timerEmpoweredShockVortex:Start(15-delay)
	timerKineticBombCD:Start(20-delay)
	activePrince = nil
	table.wipe(glitteringSparksTargets)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(12)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 37970, "Blood Prince Council", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.VortexArrow then
		DBM.Arrow:Hide()
	end
end

function mod:ShockVortexTarget(targetname, uId)
	if not targetname then return end
	if targetname == UnitName("player") then
		specWarnVortex:Show()
		specWarnVortex:Play("watchstep")
		yellVortex:Yell()
	else
		if uId then
			local inRange = CheckInteractDistance(uId, 2)
			if inRange then
				specWarnVortexNear:Show(targetname)
				specWarnVortexNear:Play("watchstep")
				soundSpecWarnVortexNear:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\vortexNear.mp3")
				if self.Options.VortexArrow then
					local x, y = GetPlayerMapPosition(uId)
					if x == 0 and y == 0 then
						SetMapToCurrentZone()
						x, y = GetPlayerMapPosition(uId)
					end
					DBM.Arrow:ShowRunAway(x, y, 10, 5)
				end
			else
				warnShockVortex:Show(targetname)
			end
		end
	end
end

function mod:HideRange()
	DBM.RangeCheck:Hide()
end

function mod:TrySetTarget()
	if DBM:GetRaidRank() >= 1 then
		for uId in DBM:GetGroupMembers() do
			if UnitGUID(uId.."target") == activePrince then
				activePrince = nil
				self:SetIcon(uId.."target", 8)
			end
			if not (activePrince) then
				break
			end
		end
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 72037 then
		timerShockVortex:Start()
		self:BossTargetScanner(37970, "ShockVortexTarget", 0.05, 6)
	elseif args:IsSpellID(72039, 73037, 73038, 73039) then
		specWarnEmpoweredShockV:Show()
		if not self.Options.Sound72039 then
			specWarnEmpoweredShockV:Play("scatter")
		end
		timerEmpoweredShockVortex:Start()
		soundEmpoweredShockV:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\EmpoweredVortex.mp3")
	elseif spellId == 71718 then
		warnConjureFlames:Show()
		timerConjureFlamesCD:Start()
	elseif spellId == 72040 then
		warnEmpoweredFlamesCast:Show()
		timerConjureFlamesCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 70952 then
		activePrince = args.destGUID
		if self:IsInCombat() then
			warnTargetSwitch:Show(L.Valanar)
			warnTargetSwitchSoon:Schedule(42)
			warnTargetSwitchSoon:ScheduleVoice(42, "swapsoon")
			timerTargetSwitch:Start()
			if not timerEmpoweredShockVortex:IsStarted() then
				if timerShockVortex:IsStarted() then
					timerEmpoweredShockVortex:Start(timerShockVortex:GetRemaining())
				else
					timerEmpoweredShockVortex:Start(20)
				end
			end
			timerShockVortex:Cancel()
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(12)
			end
		end
	elseif spellId == 70981 and self:IsInCombat() then
		warnTargetSwitch:Show(L.Keleseth)
		warnTargetSwitchSoon:Schedule(42)
		warnTargetSwitchSoon:ScheduleVoice(42, "swapsoon")
		timerTargetSwitch:Start()
		if not timerShockVortex:IsStarted() then
			if timerEmpoweredShockVortex:IsStarted() then
				timerShockVortex:Start(timerEmpoweredShockVortex:GetRemaining())
				timerEmpoweredShockVortex:Cancel()
			else
				timerShockVortex:Start()
			end
		end
		activePrince = args.destGUID
		if self.Options.RangeFrame then
			self:ScheduleMethod(4.5, "HideRange")
		end
	elseif spellId == 70982 and self:IsInCombat() then
		warnTargetSwitch:Show(L.Taldaram)
		warnTargetSwitchSoon:Schedule(42)
		warnTargetSwitchSoon:ScheduleVoice(42, "swapsoon")
		timerTargetSwitch:Start()
		if not timerShockVortex:IsStarted() then
			if timerEmpoweredShockVortex:IsStarted() then
				timerShockVortex:Start(timerEmpoweredShockVortex:GetRemaining())
				timerEmpoweredShockVortex:Cancel()
			else
				timerShockVortex:Start()
			end
		end
		activePrince = args.destGUID
		if self.Options.RangeFrame then
			self:ScheduleMethod(4.5, "HideRange")
		end
	elseif spellId == 72999 then
		if args:IsPlayer() then
			timerShadowPrison:Start()
			if self.Options.ShadowPrisonMetronome and args.event == "SPELL_AURA_APPLIED" then
				self:UnscheduleMethod("PrisonTick")
				self:ScheduleMethod(1, "PrisonTick")
			end
			if (args.amount or 1) >= 10 then
				specWarnShadowPrison:Show(args.amount)
				specWarnShadowPrison:Play("stackhigh")
			end
		end
	elseif args:IsSpellID(71807, 72796, 72797, 72798) and args:IsDestTypePlayer() then
		glitteringSparksTargets[#glitteringSparksTargets + 1] = args.destName
		self:Unschedule(warnGlitteringSparksTargets)
		self:Schedule(1, warnGlitteringSparksTargets)
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_SUMMON(args)
	if args.spellId == 71943 then
		warnDarkNucleus:Show()
		timerDarkNucleusCD:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
	if msg:match(L.EmpoweredFlames) and target then
		target = DBM:GetUnitFullName(target)
		if target == UnitName("player") then
			specWarnEmpoweredFlames:Show()
			if not self.Options.Sound72040 then
				specWarnEmpoweredFlames:Play("justrun")
			end
			soundEmpoweredFlames:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\EmpoweredOrbOnYou.mp3")
			yellEmpoweredFlames:Yell()
		else
			warnEmpoweredFlames:Show(target)
		end
		if self.Options.EmpoweredFlameIcon then
			self:SetIcon(target, 1, 10)
		end
	end
end

function mod:UNIT_TARGET_UNFILTERED()
	if self.Options.ActivePrinceIcon and activePrince then
		self:TrySetTarget()
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(uId, spellName)
	if spellName == GetSpellInfo(72080) then
		warnKineticBomb:Show()
		soundKineticBomb:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\KineticSpawn.mp3")
		if self:IsDifficulty("normal10", "heroic10") then
			timerKineticBombCD:Start(27)
		else
			timerKineticBombCD:Start()
		end
		if self.Options.SetIconOnKineticBomb then
			self:ScanForMobs(38454, 2, self.vb.kineticIcon, 5, nil, 12, "SetIconOnKineticBomb", false, nil, true)
			self.vb.kineticIcon = self.vb.kineticIcon - 1
			if self.vb.kineticIcon < 5 then
				self.vb.kineticIcon = 7
			end
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.FirstPull or msg:find(L.FirstPull) then
		timerCombatStart:Start()
	end
end

function mod:PrisonTick()
	if not self:IsInCombat() or not self.Options.ShadowPrisonMetronome or not DBM:UnitDebuff("player", 72999) then return end
	DBM:PlaySound(856, true)
	self:ScheduleMethod(1, "PrisonTick")
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 72999 and args:IsPlayer() then
		self:UnscheduleMethod("PrisonTick")
		timerShadowPrison:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheCrimsonHall/Lanathel.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Lanathel", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(37955)
mod:SetUsedIcons(4, 5, 6, 7, 8)
mod:SetMinSyncRevision(20220630221430)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 71340 71510 70838 70877 71474 70867 70879 71473 71525 71530 71531 71532 71533 70923 71772",
	"SPELL_AURA_REMOVED 71340 71510 70838 70877 71474",
	"SPELL_CAST_SUCCESS 73070",
	"SPELL_DAMAGE 71726 71727 71728 71729 71277 72638 72639 72640 72637",
	"SPELL_MISSED 71726 71727 71728 71729 71277 72638 72639 72640 72637",

	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnPactDarkfallen			= mod:NewTargetAnnounce(71340, 4)
local warnPactDarkfallenSoon		= mod:NewSoonAnnounce(71340, 4, nil, nil, nil, nil, nil, 2)
local warnBloodMirror				= mod:NewTargetAnnounce(71510, 3, nil, "Tank|Healer")
local warnSwarmingShadows			= mod:NewTargetAnnounce(71266, 4)
local warnSwarmingShadowsSoon		= mod:NewSoonAnnounce(71266, 4, nil, nil, nil, nil, nil, 2)
local warnInciteTerror				= mod:NewSpellAnnounce(73070, 3, nil, nil, nil, nil, nil, 2)
local warnInciteTerrorSoon			= mod:NewSoonAnnounce(73070, 3, nil, nil, nil, nil, nil, 2)
local warnVampiricBite				= mod:NewTargetAnnounce(70946, 2)
local warnBloodthirstSoon			= mod:NewSoonAnnounce(70877, 2)
local warnBloodthirst				= mod:NewTargetAnnounce(70877, 3, nil, false)
local warnEssenceoftheBloodQueen	= mod:NewTargetAnnounce(70867, 3, nil, false)

local specWarnBloodBolt				= mod:NewSpecialWarningSpell(71772, nil, nil, nil, 2, 2)
local specWarnPactDarkfallen		= mod:NewSpecialWarningYou(71340, nil, nil, nil, 1, 2)
local specWarnEssenceoftheBloodQueen= mod:NewSpecialWarningYou(70867, nil, nil, nil, 1, 2)
local specWarnBloodthirst			= mod:NewSpecialWarningYou(70877, nil, nil, nil, 3, 2)
local yellBloodthirst				= mod:NewYellMe(70877, L.YellFrenzy)
local specWarnSwarmingShadows		= mod:NewSpecialWarningMove(71266, nil, nil, nil, 4, 2)
local specWarnMindConrolled			= mod:NewSpecialWarningTarget(70923, "-Healer", nil, nil, 1, 2)

local timerNextInciteTerror			= mod:NewNextTimer(100, 73070, nil, nil, nil, 6)
local timerFirstBite				= mod:NewNextTimer(15, 70946, nil, "Dps", nil, 5)
local timerNextPactDarkfallen		= mod:NewNextTimer(30, 71340, nil, nil, nil, 3)
local timerNextSwarmingShadows		= mod:NewNextTimer(30.5, 71266, nil, nil, nil, 3)
local timerInciteTerror				= mod:NewBuffActiveTimer(4, 73070)
local timerBloodBolt				= mod:NewBuffActiveTimer(6, 71772, nil, nil, nil, 2)
local timerBloodThirst				= mod:NewBuffFadesTimer(10, 70877, nil, nil, nil, 5)
local timerEssenceoftheBloodQueen	= mod:NewBuffFadesTimer(60, 70867, nil, nil, nil, 5)

local berserkTimer					= mod:NewBerserkTimer(330)

mod:AddRangeFrameOption("8")
mod:AddInfoFrameOption(70867, true)
DBM.MindControl:Register(mod, 70923)
mod:AddSetIconOption("BloodMirrorIcon", 71510, false, false, {7})
mod:AddSetIconOption("SwarmingShadowsIcon", 71266, true, false, {8})
mod:AddSetIconOption("SetIconOnDarkFallen", 71340, true, false, {4, 5, 6})

local essence = DBM:GetSpellInfoNew(70867)
local pactTargets = {}
mod.vb.pactIcons = 6

local function warnPactTargets(self)
	warnPactDarkfallen:Show(table.concat(pactTargets, "<, >"))
	table.wipe(pactTargets)
	timerNextPactDarkfallen:Start(30)
	warnPactDarkfallenSoon:Schedule(25)
	warnPactDarkfallenSoon:ScheduleVoice(25, "linesoon")
	self.vb.pactIcons = 6
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 37955, "Blood-Queen Lana'thel")
	berserkTimer:Start(-delay)
	timerFirstBite:Start(-delay)
	timerNextPactDarkfallen:Start(15-delay)
	warnPactDarkfallenSoon:Schedule(10-delay)
	warnPactDarkfallenSoon:ScheduleVoice(10-delay, "linesoon")
	timerNextSwarmingShadows:Start(-delay)
	warnSwarmingShadowsSoon:Schedule(25.5-delay)
	warnSwarmingShadowsSoon:ScheduleVoice(25.5-delay, "flamessoon")
	table.wipe(pactTargets)
	self.vb.pactIcons = 6
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(8)
	end
	if self:IsDifficulty("normal10", "heroic10") then
		timerNextInciteTerror:Start(124-delay)
		warnInciteTerrorSoon:Schedule(119)
		warnInciteTerrorSoon:ScheduleVoice(119, "fearsoon")
	else
		timerNextInciteTerror:Start(127-delay)
		warnInciteTerrorSoon:Schedule(122)
		warnInciteTerrorSoon:ScheduleVoice(122, "fearsoon")
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 37955, "Blood-Queen Lana'thel",wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 71340 then
		pactTargets[#pactTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnPactDarkfallen:Show()
			specWarnPactDarkfallen:Play("linegather")
		end
		if self.Options.SetIconOnDarkFallen then
			self:SetIcon(args.destName, self.vb.pactIcons, 28)
		end
		self.vb.pactIcons = self.vb.pactIcons - 1
		self:Unschedule(warnPactTargets)
		if #pactTargets >= 3 then
			warnPactTargets(self)
		else
			self:Schedule(0.3, warnPactTargets, self)
		end
	elseif args:IsSpellID(71510, 70838) then
		warnBloodMirror:Show(args.destName)
		if self.Options.BloodMirrorIcon then
			self:SetIcon(args.destName, 7)
		end
	elseif args:IsSpellID(70877, 71474) then
		warnBloodthirst:Show(args.destName)
		if args:IsPlayer() then
			specWarnBloodthirst:Show()
			specWarnBloodthirst:Play("frenzy")
			yellBloodthirst:Yell()
			if self:IsDifficulty("normal10", "heroic10") then
				timerBloodThirst:Start(15)
			else
				timerBloodThirst:Start()
			end
		end
	elseif args:IsSpellID(70867, 70879, 71473, 71525) or args:IsSpellID(71530, 71531, 71532, 71533) then
		warnEssenceoftheBloodQueen:Show(args.destName)
		if self.Options.InfoFrame then
			DBM.InfoFrame:SetHeader(essence)
			DBM.InfoFrame:Show(16, "playerdebuffremaining", essence, 3)
		end
		if args:IsPlayer() then
			specWarnEssenceoftheBloodQueen:Show()
			specWarnEssenceoftheBloodQueen:Play("targetyou")
			if self:IsDifficulty("normal10", "heroic10") then
				timerEssenceoftheBloodQueen:Start(75)
				warnBloodthirstSoon:Schedule(70)
			else
				timerEssenceoftheBloodQueen:Start()
				warnBloodthirstSoon:Schedule(55)
			end
		end
	elseif spellId == 70923 then
		specWarnMindConrolled:Show(args.destName)
		specWarnMindConrolled:Play("findmc")
	elseif spellId == 71772 then
		specWarnBloodBolt:Show()
		specWarnBloodBolt:Play("scatter")
		timerBloodBolt:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 71340 then
		if self.Options.SetIconOnDarkFallen then
			self:RemoveIcon(args.destName)
		end
	elseif args:IsSpellID(71510, 70838) then
		if self.Options.BloodMirrorIcon then
			self:RemoveIcon(args.destName)
		end
	elseif args:IsSpellID(70877, 71474) then
		if args:IsPlayer() then
			timerBloodThirst:Cancel()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 73070 then
		warnInciteTerror:Show()
		timerInciteTerror:Start()
		timerNextSwarmingShadows:Start()
		warnSwarmingShadowsSoon:Schedule(25.5)
		warnSwarmingShadowsSoon:ScheduleVoice(25.5, "flamessoon")
		timerNextPactDarkfallen:Start(25)
		warnPactDarkfallenSoon:Schedule(20)
		warnPactDarkfallenSoon:ScheduleVoice(20, "linesoon")
		if self:IsDifficulty("normal10", "heroic10") then
			timerNextInciteTerror:Start(120)
			warnInciteTerrorSoon:Schedule(115)
			warnInciteTerrorSoon:ScheduleVoice(115, "fearsoon")
		else
			timerNextInciteTerror:Start()
			warnInciteTerrorSoon:Schedule(95)
			warnInciteTerrorSoon:ScheduleVoice(95, "fearsoon")
		end
	end
end

function mod:SPELL_DAMAGE(sourceGUID, _, _, destGUID, destName, _, spellId, spellName)
	if (spellId == 71726 or spellId == 71727 or spellId == 71728 or spellId == 71729) and self:GetCIDFromGUID(sourceGUID) == 37955 then
		warnVampiricBite:Show(destName)
	elseif (spellId == 71277 or spellId == 72638 or spellId == 72639 or spellId == 72640 or spellId == 72637) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnSwarmingShadows:Show()
		specWarnSwarmingShadows:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
	if msg:match(L.SwarmingShadows) and target then
		target = DBM:GetUnitFullName(target)
		timerNextSwarmingShadows:Start()
		warnSwarmingShadowsSoon:Schedule(25.5)
		warnSwarmingShadowsSoon:ScheduleVoice(25.5, "flamessoon")
		if target == UnitName("player") then
			specWarnSwarmingShadows:Show()
			specWarnSwarmingShadows:Play("runout")
			specWarnSwarmingShadows:ScheduleVoice(1.5, "keepmove")
		else
			warnSwarmingShadows:Show(target)
		end
		if self.Options.SwarmingShadowsIcon then
			self:SetIcon(target, 8, 6)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- FrostwingHalls/Valithria.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Valithria", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36789)
mod:SetUsedIcons(8)
mod.onlyHighest = true

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_PERIODIC_DAMAGE 71086 71743 72029 72030",
	"SPELL_CAST_START 70754 71748 72023 72024 71189",
	"SPELL_CAST_SUCCESS 71179 70588 71741",
	"SPELL_AURA_APPLIED 70633 71283 72025 72026 70751 71738 72022 72023 69325 71730 70873 71941",
	"SPELL_AURA_APPLIED_DOSE 70751 71738 72022 72023 70873 71941",
	"SPELL_AURA_REMOVED 70633 71283 72025 72026 69325 71730 70873 71941",
	"SPELL_DAMAGE 71086 71743 72029 72030",
	"SPELL_MISSED 71086 71743 72029 72030",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_TARGET_UNFILTERED"
)

local warnCorrosion			= mod:NewStackAnnounce(70751, 2, nil, false)
local warnGutSpray			= mod:NewTargetAnnounce(70633, 3, nil, "Tank|Healer")
local warnManaVoid			= mod:NewSpellAnnounce(71179, 2, nil, "ManaUser")
local warnSupression		= mod:NewSpellAnnounce(70588, 3)
local warnPortalSoon		= mod:NewSoonAnnounce(72483, 2, nil)
local warnPortal			= mod:NewSpellAnnounce(72483, 3, nil)
local warnPortalOpen		= mod:NewAnnounce("WarnPortalOpen", 4, 72483, nil, nil, nil, 72483)

local specWarnGutSpray		= mod:NewSpecialWarningDefensive(70633, nil, nil, nil, 1, 2)
local specWarnLayWaste		= mod:NewSpecialWarningSpell(69325, nil, nil, nil, 2, 2)
local specWarnManaVoid		= mod:NewSpecialWarningMove(71179, nil, nil, nil, 1, 2)

local specWarnSuppressers	= mod:NewSpecialWarningSpell(70935)

local timerLayWaste			= mod:NewBuffActiveTimer(12, 69325, nil, nil, nil, 2)
local timerNextPortal		= mod:NewCDCountTimer(46.5, 72483, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerPortalsOpen		= mod:NewTimer(15, "TimerPortalsOpen", 72483, nil, nil, 6, nil, nil, nil, nil, nil, nil, nil, 72483)
local timerPortalsClose		= mod:NewTimer(10, "TimerPortalsClose", 72483, nil, nil, 6, nil, nil, nil, nil, nil, nil, nil, 72483)
local timerHealerBuff		= mod:NewBuffFadesTimer(40, 70873, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerGutSpray			= mod:NewTargetTimer(12, 70633, nil, "Tank|Healer", nil, 5)
local timerCorrosion		= mod:NewTargetTimer(6, 70751, nil, false, nil, 3)
local timerBlazingSkeleton	= mod:NewNextTimer(50, 70933, "TimerBlazingSkeleton", nil, nil, 1, 17204)
local timerAbom				= mod:NewNextCountTimer(50, 70922, "TimerAbom", nil, nil, 1)
local timerSuppressers		= mod:NewNextCountTimer(60, 70935, nil, nil, nil, 1)

local soundSpecWarnSuppressers	= mod:NewSound(70935)

local berserkTimer			= mod:NewBerserkTimer(420)

mod:AddSetIconOption("SetIconOnBlazingSkeleton", 70933, true, true, {8})

mod.vb.BlazingSkeletonTimer = 60
mod.vb.AbomSpawn = 0
mod.vb.AbomTimer = 60
mod.vb.blazingSkeleton = nil
mod.vb.SuppressersWave = 0
mod.vb.portalCount = 0

local function Suppressers(self)
	self.vb.SuppressersWave = self.vb.SuppressersWave + 1
	if self.vb.SuppressersWave == 2 then
		timerSuppressers:Stop()
		timerSuppressers:Start(58, self.vb.SuppressersWave)
		specWarnSuppressers:Cancel()
		specWarnSuppressers:Schedule(58)
		soundSpecWarnSuppressers:Schedule(58, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\suppressersSpawned.mp3")
		self:Unschedule(Suppressers)
		self:Schedule(58, Suppressers, self)
	elseif self.vb.SuppressersWave == 3 then
		timerSuppressers:Stop()
		timerSuppressers:Start(62, self.vb.SuppressersWave)
		specWarnSuppressers:Cancel()
		specWarnSuppressers:Schedule(62)
		soundSpecWarnSuppressers:Schedule(62, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\suppressersSpawned.mp3")
		self:Unschedule(Suppressers)
		self:Schedule(62, Suppressers, self)
	elseif self.vb.SuppressersWave == 4 then
		timerSuppressers:Stop()
		timerSuppressers:Start(50, self.vb.SuppressersWave)
		specWarnSuppressers:Cancel()
		specWarnSuppressers:Schedule(50)
		soundSpecWarnSuppressers:Schedule(50, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\suppressersSpawned.mp3")
		self:Unschedule(Suppressers)
		self:Schedule(50, Suppressers, self)
	elseif self.vb.SuppressersWave > 4 then
		timerSuppressers:Stop()
		timerSuppressers:Start(50, self.vb.SuppressersWave)
		specWarnSuppressers:Cancel()
		specWarnSuppressers:Schedule(50)
		soundSpecWarnSuppressers:Schedule(50, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\suppressersSpawned.mp3")
		self:Unschedule(Suppressers)
		self:Schedule(50, Suppressers, self)
	end
end

function mod:StartBlazingSkeletonTimer()
	timerBlazingSkeleton:Start(self.vb.BlazingSkeletonTimer)
	self:ScheduleMethod(self.vb.BlazingSkeletonTimer, "StartBlazingSkeletonTimer")
	if self.vb.BlazingSkeletonTimer >= 10 then
		self.vb.BlazingSkeletonTimer = self.vb.BlazingSkeletonTimer - 5
	end
end

function mod:StartAbomTimer()
	self.vb.AbomSpawn = self.vb.AbomSpawn + 1
	if self.vb.AbomSpawn == 1 then
		timerAbom:Start(self.vb.AbomTimer, self.vb.AbomSpawn + 1)
		self:ScheduleMethod(self.vb.AbomTimer, "StartAbomTimer")
		self.vb.AbomTimer = self.vb.AbomTimer - 5
	elseif self.vb.AbomSpawn == 2 or self.vb.AbomSpawn == 3 then
		timerAbom:Start(self.vb.AbomTimer, self.vb.AbomSpawn + 1)
		self:ScheduleMethod(self.vb.AbomTimer, "StartAbomTimer")
	elseif self.vb.AbomSpawn >= 4 then
		timerAbom:Start(self.vb.AbomTimer, self.vb.AbomSpawn + 1)
		self:ScheduleMethod(self.vb.AbomTimer, "StartAbomTimer")
		if self.vb.AbomTimer >= 10 then
			self.vb.AbomTimer = self.vb.AbomTimer - 5
		end
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36789, "Valithria Dreamwalker")
	if self:IsHeroic() then
		berserkTimer:Start(-delay)
	end
	self.vb.portalCount = 0
	timerNextPortal:Start(nil, self.vb.portalCount + 1)
	warnPortalSoon:Schedule(41)
	self:ScheduleMethod(46.5, "Portals")
	self.vb.BlazingSkeletonTimer = 60
	self.vb.AbomTimer = 60
	self.vb.AbomSpawn = 0
	self:ScheduleMethod(30-delay, "StartBlazingSkeletonTimer")
	self:ScheduleMethod(5-delay, "StartAbomTimer")
	timerBlazingSkeleton:Start(30-delay)
	timerAbom:Start(5-delay, self.vb.AbomSpawn + 1)
	self.vb.blazingSkeleton = nil
	self.vb.SuppressersWave = 1
	timerSuppressers:Start(30-delay, self.vb.SuppressersWave)
	specWarnSuppressers:Schedule(30)
	soundSpecWarnSuppressers:Schedule(30, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\suppressersSpawned.mp3")
	self:Schedule(30, Suppressers, self)
end

function mod:Portals()
	warnPortal:Show()
	warnPortalOpen:Cancel()
	timerPortalsOpen:Cancel()
	warnPortalSoon:Cancel()
	warnPortalOpen:Schedule(15)
	timerPortalsOpen:Start()
	timerPortalsClose:Schedule(15)
	warnPortalSoon:Schedule(41)
	self.vb.portalCount = self.vb.portalCount + 1
	timerNextPortal:Start(nil, self.vb.portalCount)
	self:UnscheduleMethod("Portals")
	self:ScheduleMethod(46.5, "Portals")
end

function mod:TrySetTarget()
	if DBM:GetRaidRank() >= 1 then
		for uId in DBM:GetGroupMembers() do
			if UnitGUID(uId.."target") == self.vb.blazingSkeleton then
				self.vb.blazingSkeleton = nil
				self:SetIcon(uId.."target", 8)
			end
			if not self.vb.blazingSkeleton then
				break
			end
		end
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if args:IsSpellID(70754, 71748, 72023, 72024) then
		if self.Options.SetIconOnBlazingSkeleton then
			self.vb.blazingSkeleton = args.sourceGUID
			self:TrySetTarget()
		end
	elseif spellId == 71189 then
		DBM:EndCombat(self)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if args:IsSpellID(71179, 71741) and self:AntiSpam(2, "manaVoid") then
		warnManaVoid:Show()
	elseif spellId == 70588 and self:AntiSpam(5, 1) then
		warnSupression:Show(args.destName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(70633, 71283, 72025, 72026) and args:IsDestTypePlayer() then
		timerGutSpray:Start(args.destName)
		warnGutSpray:CombinedShow(0.3, args.destName)
		if self:IsTank() then
			specWarnGutSpray:Show()
			specWarnGutSpray:Play("defensive")
		end
	elseif args:IsSpellID(70751, 71738, 72022, 72023) and args:IsDestTypePlayer() then
		warnCorrosion:Show(args.destName, args.amount or 1)
		timerCorrosion:Start(args.destName)
	elseif args:IsSpellID(69325, 71730) then
		specWarnLayWaste:Show()
		specWarnLayWaste:Play("aesoon")
		timerLayWaste:Start()
	elseif args:IsSpellID(70873, 71941) and args:IsPlayer() then
		timerHealerBuff:Stop()
		timerHealerBuff:Start()
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(70633, 71283, 72025, 72026) then
		timerGutSpray:Cancel(args.destName)
	elseif args:IsSpellID(69325, 71730) then
		timerLayWaste:Cancel()
	elseif args:IsSpellID(70873, 71941) and args:IsPlayer() then
		timerHealerBuff:Stop()
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 71086 or spellId == 71743 or spellId == 72029 or spellId == 72030) and destGUID == UnitGUID("player") and self:AntiSpam(2, 2) then
		specWarnManaVoid:Show()
		specWarnManaVoid:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE
mod.SPELL_PERIODIC_DAMAGE = mod.SPELL_DAMAGE

function mod:UNIT_TARGET_UNFILTERED()
	if self.vb.blazingSkeleton then
		self:TrySetTarget()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if (msg == L.YellPortals or msg:find(L.YellPortals)) and self:LatencyCheck() then
		self:SendSync("NightmarePortal")
	end
end

function mod:OnSync(msg, arg)
	if msg == "NightmarePortal" and self:IsInCombat() then
		self:UnscheduleMethod("Portals")
		self:Portals()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- FrostwingHalls/Sindragosa.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Sindragosa", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36853)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 69649 71056 71057 71058 73061 73062 73063 73064 71077",
	"SPELL_AURA_APPLIED 70126 69762 70106 69766 70127 72528 72529 72530",
	"SPELL_AURA_APPLIED_DOSE 70106 69766 70127 72528 72529 72530",
	"SPELL_AURA_REMOVED 69762 70157 70126 70106 69766 70127 72528 72529 72530",
	"SPELL_CAST_SUCCESS 70117",
	"UNIT_HEALTH boss1",
	"CHAT_MSG_MONSTER_YELL"
)

local strupper = strupper

local berserkTimer				= mod:NewBerserkTimer(600)

mod:AddBoolOption("RangeFrame", true)
mod:AddBoolOption("ClearIconsOnAirphase", true)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local warnAirphase				= mod:NewAnnounce("WarnAirphase", 2, 43810)
local warnGroundphaseSoon		= mod:NewAnnounce("WarnGroundphaseSoon", 2, 43810)
local warnPhase2soon			= mod:NewPrePhaseAnnounce(2)
local warnInstability			= mod:NewCountAnnounce(69766, 2, nil, false)
local warnChilledtotheBone		= mod:NewCountAnnounce(70106, 2, nil, false)
local warnFrostBeacon			= mod:NewTargetAnnounce(70126, 4)
local warnFrostBreath			= mod:NewSpellAnnounce(69649, 2, nil, "Tank|Healer")
local warnUnchainedMagic		= mod:NewTargetAnnounce(69762, 2, nil, "SpellCaster", 2)

local specWarnUnchainedMagic	= mod:NewSpecialWarningYou(69762, nil, nil, nil, 1, 2)
local specWarnFrostBeacon		= mod:NewSpecialWarningMoveAway(70126, nil, nil, nil, 3, 2)
local specWarnFrostBeaconSide	= mod:NewSpecialWarningMoveTo(70126, nil, nil, nil, 3, 2)
local specWarnInstability		= mod:NewSpecialWarningStack(69766, nil, mod:IsHeroic() and 4 or 8, nil, nil, 1, 6)
local specWarnChilledtotheBone	= mod:NewSpecialWarningStack(70106, nil, mod:IsHeroic() and 4 or 8, nil, nil, 1, 6)
local specWarnBlisteringCold	= mod:NewSpecialWarningRun(70123, nil, nil, nil, 4, 2)

local timerNextAirphase			= mod:NewTimer(110, "TimerNextAirphase", 43810, nil, nil, 6)
local timerNextGroundphase		= mod:NewTimer(45, "TimerNextGroundphase", 43810, nil, nil, 6)
local timerNextFrostBreath		= mod:NewNextTimer(22, 69649, nil, "Tank|Healer", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerNextBlisteringCold	= mod:NewCDTimer(67, 70123, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON, true, 2)
local timerNextBeacon			= mod:NewNextCountTimer(16, 70126, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local timerBlisteringCold		= mod:NewCastTimer(6, 70123, nil, nil, nil, 2)
local timerUnchainedMagic		= mod:NewCDTimer(30, 69762, nil, nil, nil, 3)
local timerInstability			= mod:NewBuffFadesTimer(5, 69766, nil, nil, nil, 5)
local timerChilledtotheBone		= mod:NewBuffFadesTimer(8, 70106, nil, nil, nil, 5)
local timerTailSmash			= mod:NewCDTimer(30, 71077, nil, nil, nil, 2)

local soundUnchainedMagic		= mod:NewSoundYou(69762, nil, "SpellCaster")

mod:AddSetIconOption("SetIconOnFrostBeacon", 70126, true, false, {3, 4, 5, 6, 7, 8})
mod:AddSetIconOption("SetIconOnUnchainedMagic", 69762, true, false, {2, 3, 4, 5, 6, 7})
mod:AddBoolOption("AnnounceFrostBeaconIcons", false, "announce", nil, nil, nil, 70126)
mod:AddBoolOption("AssignWarnDirectionsCount", true, nil, nil, nil, nil, 70126)
mod:AddNamePlateOption("FrostBeacon", 70126, true)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local warnPhase2				= mod:NewPhaseAnnounce(2, 2, nil, nil, nil, nil, nil, 2)
local warnMysticBuffet			= mod:NewCountAnnounce(70128, 2, nil, false)

local specWarnMysticBuffet		= mod:NewSpecialWarningStack(70128, false, 5, nil, nil, 1, 6)

local timerMysticBuffet			= mod:NewBuffFadesTimer(8, 70128, nil, nil, nil, 5)
local timerNextMysticBuffet		= mod:NewNextTimer(6, 70128, nil, nil, nil, 2)

mod:AddBoolOption("AchievementCheck", false, "announce", nil, nil, nil, 4620, "achievement")

local beaconTargets		= {}
local beaconIconTargets	= {}
local unchainedTargets	= {}
mod.vb.warned_P2 = false
mod.vb.warnedfailed = false
mod.vb.unchainedIcons = 7
mod.vb.activeBeacons	= false
local p2_beacon_num = 1
local playerUnchained = false
local playerBeaconed = false
local beaconDebuff, unchainedDebuff = DBM:GetSpellInfo(70126), DBM:GetSpellInfo(69762)

local directionIndex
local DirectionAssignments		= {DBM_COMMON_L.LEFT, DBM_COMMON_L.MIDDLE, DBM_COMMON_L.RIGHT}
local DirectionVoiceAssignments	= {"left", "center", "right"}

local function ClearBeaconTargets(self)
	table.wipe(beaconIconTargets)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

do

	function mod:SetBeaconIcons()
		table.sort(beaconIconTargets, function(v1,v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		local beaconIcons = 8
		for _, v in ipairs(beaconIconTargets) do
			if self.Options.AnnounceFrostBeaconIcons and DBM:GetRaidRank() > 0 then
				SendChatMessage(L.BeaconIconSet:format(beaconIcons, DBM:GetUnitFullName(v)), "RAID")
			end
			self:SetIcon(v, beaconIcons)
			beaconIcons = beaconIcons - 1
		end
		self:Schedule(8, ClearBeaconTargets, self)
	end
end

local beaconDebuffFilter
do
	beaconDebuffFilter = function(uId)
		return DBM:UnitDebuff(uId, beaconDebuff)
	end
end

local function warnBeaconTargets(self)
	if self.Options.RangeFrame then
		if not playerBeaconed then
			DBM.RangeCheck:Show(10, beaconDebuffFilter)
		else
			DBM.RangeCheck:Show(10)
		end
	end
	if self.Options.AssignWarnDirectionsCount then
		if self.vb.phase == 1 then
			if self:IsDifficulty("normal25") then
				warnFrostBeacon:Show("\n<   >"..
				strupper(DBM_COMMON_L.LEFT)	..": <".."   >"..(beaconTargets[1] or DBM_COMMON_L.UNKNOWN).."<, >"..(beaconTargets[2] or DBM_COMMON_L.UNKNOWN).."<   >\n".."<   >"..
				strupper(DBM_COMMON_L.MIDDLE)	..": <".."   >"..(beaconTargets[3] or DBM_COMMON_L.UNKNOWN).."<   >\n".."<   >"..
				strupper(DBM_COMMON_L.RIGHT)	..": <".."   >"..(beaconTargets[4] or DBM_COMMON_L.UNKNOWN).."<, >"..(beaconTargets[5] or DBM_COMMON_L.UNKNOWN))
			elseif self:IsDifficulty("heroic25") then
				warnFrostBeacon:Show("\n<   >"..
				strupper(DBM_COMMON_L.LEFT)	..": <".."   >"..(beaconTargets[1] or DBM_COMMON_L.UNKNOWN).."<, >"..(beaconTargets[2] or DBM_COMMON_L.UNKNOWN).."<   >\n".."<   >"..
				strupper(DBM_COMMON_L.MIDDLE)	..": <".."   >"..(beaconTargets[3] or DBM_COMMON_L.UNKNOWN).."<, >"..(beaconTargets[4] or DBM_COMMON_L.UNKNOWN).."<   >\n".."<   >"..
				strupper(DBM_COMMON_L.RIGHT)	..": <".."   >"..(beaconTargets[5] or DBM_COMMON_L.UNKNOWN).."<, >"..(beaconTargets[6] or DBM_COMMON_L.UNKNOWN))
			elseif self:IsDifficulty("normal10", "heroic10") then
				warnFrostBeacon:Show("\n<   >"..
				strupper(DBM_COMMON_L.LEFT)	..": <".."   >"..(beaconTargets[1] or DBM_COMMON_L.UNKNOWN).."<   >\n".."<   >"..
				strupper(DBM_COMMON_L.RIGHT)	..": <".."   >"..(beaconTargets[2] or DBM_COMMON_L.UNKNOWN))
			end
		elseif self.vb.phase == 2 then
			warnFrostBeacon:Show(beaconTargets[1].."< = >"..p2_beacon_num-1)
		end
	else
		warnFrostBeacon:Show(table.concat(beaconTargets, "<, >"))
	end
	table.wipe(beaconTargets)
	playerBeaconed = false
end

local unchainedDebuffFilter
do
	unchainedDebuffFilter = function(uId)
		return DBM:UnitDebuff(uId, unchainedDebuff)
	end
end

local function warnUnchainedTargets(self)
	if self.Options.RangeFrame then
		if not playerUnchained then
			DBM.RangeCheck:Show(21, unchainedDebuffFilter)
		else
			DBM.RangeCheck:Show(21)
		end
	end
	warnUnchainedMagic:Show(table.concat(unchainedTargets, "<, >"))
	timerUnchainedMagic:Start()
	table.wipe(unchainedTargets)
	self.vb.unchainedIcons = 7
	playerUnchained = false
end

local function directionBeaconTargets(self, index)
	if index then
		if self:IsDifficulty("normal25") then
			if (index == 1 or index == 2) then directionIndex = 1
			elseif (index == 3) then directionIndex = 2
			else directionIndex = 3 end
		elseif self:IsDifficulty("heroic25") then
			if (index == 1 or index == 2) then directionIndex = 1
			elseif (index == 3 or index == 4) then directionIndex = 2
			else directionIndex = 3 end
		elseif self:IsDifficulty("normal10", "heroic10") then
			if index == 1 then directionIndex = 1
			else directionIndex = 3 end
		end
		specWarnFrostBeaconSide:Show(DirectionAssignments[directionIndex])
		specWarnFrostBeaconSide:Play(DirectionVoiceAssignments[directionIndex] or "scatter")
	end
end

local function ResetRange(self)
	if self.Options.RangeFrame then
		DBM.RangeCheck:DisableBossMode()
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36853, "Sindragosa")
	self:SetStage(1)
	berserkTimer:Start(-delay)
	timerNextAirphase:Start(50-delay)
	timerNextBlisteringCold:Start(33-delay)
	timerTailSmash:Start(20-delay)
	self.vb.warned_P2 = false
	self.vb.warnedfailed = false
	table.wipe(beaconTargets)
	table.wipe(beaconIconTargets)
	table.wipe(unchainedTargets)
	self.vb.unchainedIcons = 7
	p2_beacon_num = 1
	playerUnchained = false
	playerBeaconed = false
	self.vb.activeBeacons = false
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 36853, "Sindragosa",wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(69649, 71056, 71057, 71058) or args:IsSpellID(73061, 73062, 73063, 73064) then
		warnFrostBreath:Show()
		timerNextFrostBreath:Start()
	elseif args.spellId == 71077 then
	    timerTailSmash:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 70126 then
		beaconTargets[#beaconTargets + 1] = args.destName
		if self.Options.FrostBeacon then
			DBM.Nameplate:Show(args.destGUID, 70126)
		end
		if args:IsPlayer() then
			playerBeaconed = true

			if self.vb.phase == 1 and self.Options.SpecWarn70126moveto then
				for i = 1, #beaconTargets do
					local targetName = beaconTargets[i]
					if targetName == UnitName("player") then
						directionBeaconTargets(self, i)
					end
				end
			else
				specWarnFrostBeacon:Show()
				specWarnFrostBeacon:Play("scatter")
			end
		end
		if self.vb.phase == 1 and self.Options.SetIconOnFrostBeacon then
			table.insert(beaconIconTargets, DBM:GetRaidUnitId(args.destName))
			self:UnscheduleMethod("SetBeaconIcons")
			if (self:IsDifficulty("normal25") and #beaconIconTargets >= 5) or (self:IsDifficulty("heroic25") and #beaconIconTargets >= 6) or (self:IsDifficulty("normal10", "heroic10") and #beaconIconTargets >= 2) then
				self:SetBeaconIcons()
			else
				if self:LatencyCheck() then
					self:ScheduleMethod(0.3, "SetBeaconIcons")
				end
			end
		end
		if self.vb.phase == 2 then
			p2_beacon_num = p2_beacon_num + 1
			timerNextBeacon:Start(16, p2_beacon_num)
			if self.Options.SetIconOnFrostBeacon then
				self:SetIcon(args.destName, 8)
				if self.Options.AnnounceFrostBeaconIcons then
					SendChatMessage(L.BeaconIconSet:format(8, args.destName), "RAID")
				end
			end
		end
		self:Unschedule(warnBeaconTargets)
		if self.vb.phase == 2 or (self:IsDifficulty("normal25") and #beaconTargets >= 5) or (self:IsDifficulty("heroic25") and #beaconTargets >= 6) or (self:IsDifficulty("normal10", "heroic10") and #beaconTargets >= 2) then
			warnBeaconTargets(self)
		else
			self:Schedule(0.3, warnBeaconTargets, self)
		end
	elseif spellId == 69762 then
		unchainedTargets[#unchainedTargets + 1] = args.destName
		if args:IsPlayer() then
			playerUnchained = true
			specWarnUnchainedMagic:Show()
			specWarnUnchainedMagic:Play("targetyou")
			soundUnchainedMagic:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\unchained.mp3")
		end
		if self.Options.SetIconOnUnchainedMagic then
			self:SetIcon(args.destName, self.vb.unchainedIcons)
		end
		self.vb.unchainedIcons = self.vb.unchainedIcons - 1
		self:Unschedule(warnUnchainedTargets)
		if #unchainedTargets >= 6 then
			warnUnchainedTargets(self)
		else
			self:Schedule(0.3, warnUnchainedTargets, self)
		end
	elseif spellId == 70106 then
		if args:IsPlayer() then
			timerChilledtotheBone:Start()
			if (self:IsHeroic() and (args.amount or 1) >= 4) or (args.amount or 1) >= 8 then
				specWarnChilledtotheBone:Show(args.amount)
				specWarnChilledtotheBone:Play("stackhigh")
			else
				warnChilledtotheBone:Show(args.amount or 1)
			end
		end
	elseif spellId == 69766 then
		if args:IsPlayer() then
			timerInstability:Start()
			if (self:IsHeroic() and (args.amount or 1) >= 4) or (args.amount or 1) >= 8 then
				specWarnInstability:Show(args.amount)
				specWarnInstability:Play("stackhigh")
			else
				warnInstability:Show(args.amount or 1)
			end
		end
	elseif args:IsSpellID(70127, 72528, 72529, 72530) then
		if args:IsPlayer() then
			timerMysticBuffet:Start()
			timerNextMysticBuffet:Start()
			if (args.amount or 1) >= 5 then
				specWarnMysticBuffet:Show(args.amount)
				specWarnMysticBuffet:Play("stackhigh")
			else
				warnMysticBuffet:Show(args.amount or 1)
			end
			if self.Options.AchievementCheck and not self.vb.warnedfailed and (args.amount or 1) < 2 then

			end
		end
		if args:IsDestTypePlayer() then
			if self.Options.AchievementCheck and DBM:GetRaidRank() > 0 and not self.vb.warnedfailed and self:AntiSpam(3) then
				if (args.amount or 1) == 5 then
					SendChatMessage(L.AchievementWarning:format(args.destName), "RAID")
				elseif (args.amount or 1) > 5 then
					self.vb.warnedfailed = true
					SendChatMessage(L.AchievementFailed:format(args.destName, (args.amount or 1)), "RAID_WARNING")
				end
			end
		end
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 69762 then
		if self.Options.SetIconOnUnchainedMagic and not self.vb.activeBeacons then
			self:RemoveIcon(args.destName)
		end
	elseif spellId == 70157 then
		if self.Options.SetIconOnFrostBeacon then
			self:RemoveIcon(args.destName)
		end
	elseif spellId == 70126 then
		self.vb.activeBeacons = false
		if self.Options.FrostBeacon then
			DBM.Nameplate:Hide(args.destGUID, 70126)
		end
	elseif spellId == 70106 then
		if args:IsPlayer() then
			timerChilledtotheBone:Cancel()
		end
	elseif spellId == 69766 then
		if args:IsPlayer() then
			timerInstability:Cancel()
		end
	elseif args:IsSpellID(70127, 72528, 72529, 72530) then
		if args:IsPlayer() then

			timerMysticBuffet:Cancel()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 70117 then
		specWarnBlisteringCold:Show()
		specWarnBlisteringCold:Play("runout")
		timerBlisteringCold:Start()
		timerNextBlisteringCold:Start()

		if self.Options.RangeFrame then

		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warned_P2 and self:GetUnitCreatureId(uId) == 36853 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.38 then
		self.vb.warned_P2 = true
		warnPhase2soon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if (msg == L.YellAirphase or msg:find(L.YellAirphase)) or (msg == L.YellAirphaseDem or msg:find(L.YellAirphaseDem)) then
		if self.Options.ClearIconsOnAirphase then
			self:ClearIcons()
		end
		warnAirphase:Show()
		timerNextFrostBreath:Cancel()
		timerUnchainedMagic:Start(55)
		timerNextBlisteringCold:Start(80)
		timerNextAirphase:Start()
		timerNextGroundphase:Start()
		timerTailSmash:Start(68)
		warnGroundphaseSoon:Schedule(37.5)
		self.vb.activeBeacons = true
	elseif (msg == L.YellPhase2 or msg:find(L.YellPhase2)) or (msg == L.YellPhase2Dem or msg:find(L.YellPhase2Dem)) then
		self:SetStage(2)
		warnPhase2:Show()
		warnPhase2:Play("ptwo")
		p2_beacon_num = 1
		timerNextBeacon:Start(7, p2_beacon_num)
		timerNextAirphase:Cancel()
		timerNextGroundphase:Cancel()
		warnGroundphaseSoon:Cancel()
		timerNextBlisteringCold:Start(35)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheFrozenThrone/LichKing.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("LichKing", addon, 5)
local L = mod:GetLocalizedStrings()

local UnitGUID, UnitName, GetSpellInfo = UnitGUID, UnitName, GetSpellInfo

mod:SetRevision("20261219000000")
mod:SetCreatureID(36597)
mod:SetUsedIcons(2, 3, 4, 5, 6, 7, 8)
mod:SetMinSyncRevision(20220623000000)
mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68981 74270 74271 74272 72259 74273 74274 74275 72143 72146 72147 72148 72262 70372 70358 70498 70541 73779 73780 73781 72762 73539 73650 72350 69242 73800 73801 73802",
	"SPELL_CAST_SUCCESS 71844 70337 73912 73913 73914 69409 73797 73798 73799 69200 68980 74325 74326 74327 73654 74295 74296 74297",
	"SPELL_DISPEL",
	"SPELL_AURA_APPLIED 71844 72143 72146 72147 72148 28747 72754 73708 73709 73710 73650",
	"SPELL_AURA_APPLIED_DOSE 70338 73785 73786 73787",
	"SPELL_AURA_REMOVED 70337 73912 73913 73914 70338 73785 73786 73787",
	"SPELL_SUMMON 69037 70372",
	"SPELL_DAMAGE 68983 73791 73792 73793 73529",
	"SPELL_MISSED 68983 73791 73792 73793 73529",
	"UNIT_HEALTH target focus",
	"UNIT_AURA_UNFILTERED",
	"UNIT_EXITING_VEHICLE",
	"UNIT_DIED"

)

local timerCombatStart		= mod:NewCombatTimer(55)
local berserkTimer = mod:NewBerserkTimer(1020)

mod:AddBoolOption("RemoveImmunes", false)
mod:AddMiscLine(L.FrameGUIDesc)
mod:AddBoolOption("ShowFrame", true)
mod:AddBoolOption("FrameLocked", false)
mod:AddBoolOption("FrameClassColor", true, nil, function()
	mod:UpdateColors()
end)
mod:AddBoolOption("FrameUpwards", false, nil, function()
	mod:ChangeFrameOrientation()
end)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local warnShamblingSoon		= mod:NewSoonAnnounce(70372, 2)
local warnShamblingHorror	= mod:NewSpellAnnounce(70372, 3)
local warnDrudgeGhouls		= mod:NewSpellAnnounce(70358, 2)
local warnShamblingEnrage	= mod:NewTargetAnnounce(72143, 3, nil, "Tank|Healer|RemoveEnrage")
local warnNecroticPlague	= mod:NewTargetAnnounce(70337, 3)
local warnNecroticPlagueJump= mod:NewAnnounce("WarnNecroticPlagueJump", 4, 70337, nil, nil, nil, 70337)
local warnInfest			= mod:NewSpellAnnounce(70541, 3, nil, "Healer|RaidCooldown")
local warnTrapCast			= mod:NewTargetAnnounce(73539, 4)

local specWarnNecroticPlague= mod:NewSpecialWarningMoveAway(70337, nil, nil, nil, 1, 2)
local specWarnInfest		= mod:NewSpecialWarningSpell(70541, nil, nil, nil, 1)
local specWarnTrap			= mod:NewSpecialWarningYou(73539, nil, nil, nil, 3, 2, 3)
local specWarnTrapDodge		= mod:NewSpecialWarningDodge(73539, true, nil, nil, 3, 2)
local specWarnTrapDamage	= mod:NewSpecialWarningMove(73529, nil, nil, nil, 1, 2)
local yellTrap				= mod:NewYellMe(73539)
local specWarnTrapNear		= mod:NewSpecialWarningClose(73539, nil, nil, nil, 3, 2, 3)
local specWarnEnrage		= mod:NewSpecialWarningSpell(72143, "Tank")
local specWarnEnrageLow		= mod:NewSpecialWarningSpell(28747, false)

local timerInfestCD			= mod:NewNextTimer(22.5, 70541, nil, "Healer|RaidCooldown", nil, 5, nil, DBM_COMMON_L.HEALER_ICON, nil, nil, 4)
local timerNecroticPlagueCleanse = mod:NewTimer(5, "TimerNecroticPlagueCleanse", 70337, "Healer", nil, 5, DBM_COMMON_L.HEALER_ICON, nil, nil, nil, nil, nil, nil, 70337)
local timerNecroticPlagueCD	= mod:NewNextTimer(30, 70337, nil, nil, nil, 3)
local timerEnrageCD			= mod:NewCDTimer(20, 72143, nil, "Tank|RemoveEnrage", nil, 5, nil, DBM_COMMON_L.ENRAGE_ICON)
local timerShamblingHorror 	= mod:NewNextTimer(60, 70372, nil, nil, nil, 1)
local timerDrudgeGhouls 	= mod:NewNextTimer(30, 70358, nil, nil, nil, 1)
local timerTrapCD		 	= mod:NewNextTimer(15.5, 73539, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, nil, nil, 4)

local soundInfestSoon		= mod:NewSoundSoon(70541, nil, "Healer|RaidCooldown")
local soundNecroticOnYou	= mod:NewSoundYou(70337)

mod:AddSetIconOption("NecroticPlagueIcon", 70337, true, false, {5})
mod:AddSetIconOption("TrapIcon", 73539, true, false, {8})
mod:AddArrowOption("TrapArrow", 73539, true)
mod:AddBoolOption("AnnouncePlagueStack", false, "announce", nil, nil, nil, 70337)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local warnPhase2			= mod:NewPhaseAnnounce(2, 2, nil, nil, nil, nil, nil, 2)
local valkyrWarning			= mod:NewAnnounce("ValkyrWarning", 3, 71844, nil, nil, nil, 71844)
local warnDefileSoon		= mod:NewSoonAnnounce(72762, 3)
local warnSoulreaper		= mod:NewSpellAnnounce(69409, 4)
local warnDefileCast		= mod:NewTargetAnnounce(72762, 4)
local warnSummonValkyr		= mod:NewSpellAnnounce(69037, 3, 71844)

local specWarnYouAreValkd	= mod:NewSpecialWarning("SpecWarnYouAreValkd", nil, nil, nil, 1, 2, nil, 71844, 71844)
local specWarnDefileCast	= mod:NewSpecialWarningMoveAway(72762, nil, nil, nil, 3, 2)
local yellDefile			= mod:NewYellMe(72762)
local specWarnDefileNear	= mod:NewSpecialWarningClose(72762, nil, nil, nil, 1, 2)
local specWarnDefile		= mod:NewSpecialWarningMove(72762, nil, nil, nil, 1, 2)
local specWarnSoulreaper	= mod:NewSpecialWarningDefensive(69409, nil, nil, nil, 1, 2)
local specwarnSoulreaper	= mod:NewSpecialWarningTarget(69409, true)
local specWarnSoulreaperOtr	= mod:NewSpecialWarningTaunt(69409, false, nil, nil, 1, 2)
local specWarnValkyrLow		= mod:NewSpecialWarning("SpecWarnValkyrLow", nil, nil, nil, 1, 2, nil, 71844, 71844)

local timerSoulreaper	 	= mod:NewTargetTimer(5.1, 69409, nil, "Tank|Healer|TargetedCooldown")
local timerSoulreaperCD	 	= mod:NewNextTimer(30.5, 69409, nil, "Tank|Healer|TargetedCooldown", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerDefileCD			= mod:NewNextTimer(32.5, 72762, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, nil, 2, 4)
local timerSummonValkyr 	= mod:NewCDTimer(45, 71844, nil, nil, nil, 1)

local soundDefileOnYou		= mod:NewSoundYou(72762)
local soundSoulReaperSoon	= mod:NewSoundSoon(69409, nil, "Tank|Healer|TargetedCooldown")

mod:AddSetIconOption("DefileIcon", 72762, true, false, {8})
mod:AddSetIconOption("ValkyrIcon", 71844, true, true, {2, 3, 4})
mod:AddBoolOption("AnnounceValkGrabs", false, "announce", nil, nil, nil, 71844)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3))
local warnPhase3			= mod:NewPhaseAnnounce(3, 2, nil, nil, nil, nil, nil, 2)
local warnSummonVileSpirit	= mod:NewSpellAnnounce(70498, 2)
local warnHarvestSoul		= mod:NewTargetAnnounce(68980, 3)
local warnRestoreSoul		= mod:NewCastAnnounce(73650, 2)

local specWarnHarvestSoul	= mod:NewSpecialWarningYou(68980, nil, nil, nil, 1, 2)
local specWarnHarvestSouls	= mod:NewSpecialWarningSpell(73654, nil, nil, nil, 1, 2, 3)

local timerHarvestSoul	 	= mod:NewTargetTimer(6, 68980)
local timerHarvestSoulCD	= mod:NewNextTimer(75, 68980, nil, nil, nil, 6)
local timerVileSpirit 		= mod:NewNextTimer(30.5, 70498, nil, nil, nil, 1)
local timerRestoreSoul 		= mod:NewCastTimer(40, 73650, nil, nil, nil, 6)
local timerRoleplay			= mod:NewTimer(162, "TimerRoleplay", 72350, nil, nil, 6)

mod:AddSetIconOption("HarvestSoulIcon", 68980, false, false, {6})

mod:AddTimerLine(DBM_COMMON_L.INTERMISSION)
local warnRemorselessWinter = mod:NewSpellAnnounce(68981, 3)
local warnQuake				= mod:NewSpellAnnounce(72262, 4)
local warnRagingSpirit		= mod:NewTargetAnnounce(69200, 3)
local warnIceSpheresTarget	= mod:NewTargetAnnounce(69103, 3, 69712, nil, 69090)
local warnPhase2Soon		= mod:NewPrePhaseAnnounce(2)
local warnPhase3Soon		= mod:NewPrePhaseAnnounce(3)

local specWarnRagingSpirit	= mod:NewSpecialWarningYou(69200, nil, nil, nil, 1, 2)
local specWarnIceSpheresYou	= mod:NewSpecialWarningMoveAway(69103, nil, 69090, nil, 1, 2)
local specWarnWinter		= mod:NewSpecialWarningMove(68983, nil, nil, nil, 1, 2)

local timerPhaseTransition	= mod:NewTimer(62.5, "PhaseTransition", 72262, nil, nil, 6)
local timerRagingSpiritCD	= mod:NewNextCountTimer(20, 69200, nil, nil, nil, 1)
local timerSoulShriekCD		= mod:NewCDTimer(12, 69242, nil, nil, nil, 1)

mod:AddRangeFrameOption(8, 72133)
mod:AddSetIconOption("RagingSpiritIcon", 69200, false, true, {7})
mod:AddBoolOption("DefileArrow")
mod:AddNamePlateOption("Nameplate1", 70337, true)
mod:AddButton(L.FrameGUIMoveMe, function() mod:CreateFrame() end, nil, 130, 20)

local warnedAchievement = false
mod.vb.warned_preP2 = false
mod.vb.warned_preP3 = false
mod.vb.ragingSpiritCount = 0
local iceSpheresGUIDs = {}
local warnedValkyrGUIDs = {}
local valkyrTargets = {}
local valkyrSources = {}
local lastValk
local plagueExpires = {}
local lastPlague
local trapSpell = GetSpellInfo(73539)
local defileSpell = GetSpellInfo(72762)
local enrageCasts = {}
local phaseTwoStart
local transitionEnd

function mod:RemoveImmunes()
	if mod.Options.RemoveImmunes then
		CancelUnitBuff("player", (GetSpellInfo(10278)))
		CancelUnitBuff("player", (GetSpellInfo(642)))
		CancelUnitBuff("player", (GetSpellInfo(45438)))
		CancelUnitBuff("player", (GetSpellInfo(19752)))
	end
end

local function ShowRunAwayArrow(uId, distance)
	local x, y = GetPlayerMapPosition(uId)
	if x == 0 and y == 0 then
		SetMapToCurrentZone()
		x, y = GetPlayerMapPosition(uId)
	end
	if x and y and (x ~= 0 or y ~= 0) then
		DBM.Arrow:ShowRunAway(x, y, distance, 5)
	end
end

local function StartInfestTimer(seconds)
	soundInfestSoon:Cancel()
	timerInfestCD:Start(seconds)
	if seconds > 2 then
		soundInfestSoon:Schedule(seconds-2, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\infestSoon.mp3")
	end
end

local function SetPhaseTimer(timer, seconds, elapsed)
	if elapsed and timer:IsStarted() then
		timer:Update(elapsed, elapsed + seconds)
	else
		timer:Start(seconds)
	end
end

local function StartReaperTimer(seconds, elapsed)
	soundSoulReaperSoon:Cancel()
	SetPhaseTimer(timerSoulreaperCD, seconds, elapsed)
	soundSoulReaperSoon:Schedule(seconds-2.5, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\soulreaperSoon.mp3")
end

local function StartDefileTimer(seconds, lead, elapsed)
	warnDefileSoon:Cancel()
	warnDefileSoon:CancelVoice()
	SetPhaseTimer(timerDefileCD, seconds, elapsed)
	warnDefileSoon:Schedule(seconds-lead)
	warnDefileSoon:ScheduleVoice(seconds-lead, "scatter")
end

local function NextPhase(self, delay)
	self:NextStage()
	local heroic25 = self:IsDifficulty("heroic25")
	phaseTwoStart = heroic25 and self.vb.phase == 2 and GetTime() or nil
	if self.vb.phase == 1 then
		local heroic10 = self:IsDifficulty("heroic10")
		local duration = heroic10 and 900 or berserkTimer.timer
		local elapsed = (heroic10 or heroic25) and (delay or 0) or 0
		if elapsed < duration then berserkTimer:Start(duration - elapsed) end
		delay = heroic25 and elapsed or 0
		if delay < 15 then warnShamblingSoon:Schedule(15-delay) end
		if delay < 20 then timerShamblingHorror:Start(20-delay) end
		if delay < 10 then timerDrudgeGhouls:Start(10-delay) end
		if heroic25 and delay < 5 then StartInfestTimer(5-delay) end
		if self:IsHeroic() then
			if delay < 15.5 then timerTrapCD:Start(15.5-delay) end
			if delay < 30 then timerNecroticPlagueCD:Start(30-delay) end
		else
			timerNecroticPlagueCD:Start(27)
		end
	elseif self.vb.phase == 2 then
		warnPhase2:Show()
		warnPhase2:Play("ptwo")
		if self.Options.ShowFrame then
			self:CreateFrame()
		end
		timerSummonValkyr:Start(heroic25 and 23.5 or 18.5)
		StartReaperTimer(heroic25 and 32 or 40)
		StartDefileTimer(heroic25 and 39.5 or 37.5, 4.5)
		StartInfestTimer(heroic25 and 7.5 or 14)
	elseif self.vb.phase == 3 then
		warnPhase3:Show()
		warnPhase3:Play("pthree")
		timerVileSpirit:Start(17)
		StartReaperTimer(37.5)
		StartDefileTimer(33.5, 3.5)
		timerHarvestSoulCD:Start(14)
	end
end

local function RestoreWipeTime(self)
	self:SetWipeTime(5)
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36597, "The Lich King")
	timerCombatStart:Cancel()
	self:DestroyFrame()
	self.vb.phase = 0
	self.vb.warned_preP2 = false
	self.vb.warned_preP3 = false
	self.vb.ragingSpiritCount = 0
	lastPlague = nil
	transitionEnd = nil
	warnedAchievement = false
	NextPhase(self, delay)
	table.wipe(iceSpheresGUIDs)
	table.wipe(warnedValkyrGUIDs)
	table.wipe(valkyrTargets)
	table.wipe(valkyrSources)
	lastValk = nil
	table.wipe(plagueExpires)
	table.wipe(enrageCasts)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	RestoreWipeTime(self)
	lastValk = nil
	phaseTwoStart = nil
	transitionEnd = nil
	DBM:FireCustomEvent("DBM_EncounterEnd", 36597, "The Lich King", wipe)
	self:UnregisterShortTermEvents()
	self:DestroyFrame()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

local function DefileTarget(self, uId)
	local name = DBM:GetUnitFullName(uId)
	if not name then return end
	warnDefileCast:Show(name)
	if self.Options.DefileIcon then
		self:SetIcon(uId, 8, 10)
	end
	if UnitIsUnit(uId, "player") then
		specWarnDefileCast:Show()
		specWarnDefileCast:Play("runout")
		soundDefileOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\defileOnYou.mp3")
		yellDefile:Yell()
	elseif CheckInteractDistance(uId, 2) then
		specWarnDefileNear:Show(name)
		if self.Options.DefileArrow then
			ShowRunAwayArrow(uId, 15)
		end
	end
end

local function TrapTarget(self, uId)
	local name = DBM:GetUnitFullName(uId)
	if not name then return end
	warnTrapCast:Show(name)
	if self.Options.TrapIcon then
		self:SetIcon(uId, 8, 4)
	end
	if UnitIsUnit(uId, "player") then
		specWarnTrap:Show()
		specWarnTrap:Play("watchstep")
		yellTrap:Yell()
	elseif CheckInteractDistance(uId, 2) then
		specWarnTrapNear:Show(name)
		specWarnTrapNear:Play("watchstep")
	end
	if self.Options.TrapArrow then
		ShowRunAwayArrow(uId, 10)
	end
end

local function ScanCastTarget(self, sourceGUID, deadline, spellId, previousGUID)
	if not self.inCombat or self.vb.ragingSpiritCount > 0 then return end
	local trap = spellId == 73539
	if GetTime() >= deadline then
		if trap then
			specWarnTrapDodge:Show()
			specWarnTrapDodge:Play("watchstep")
		else
			warnDefileCast:Show(DBM_COMMON_L.UNKNOWN)
		end
		return
	end
	local _, target, boss = self:GetBossTarget(sourceGUID)
	local guid
	if target and boss and UnitGUID(boss) == sourceGUID and UnitIsPlayer(target)
			and UnitCastingInfo(boss) == (trap and trapSpell or defileSpell) and not self:IsTanking(target, boss) then
		guid = UnitGUID(target)
		if guid and guid == previousGUID then
			for uId in DBM:GetGroupMembers() do
				if UnitGUID(uId) == guid then
					if trap then return TrapTarget(self, uId) end
					return DefileTarget(self, uId)
				end
			end
		end
	end
	self:Schedule(0.06, ScanCastTarget, self, sourceGUID, deadline, spellId, guid)
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if args:IsSpellID(68981, 74270, 74271, 74272) or args:IsSpellID(72259, 74273, 74274, 74275) then
		phaseTwoStart = nil
		transitionEnd = GetTime() + timerPhaseTransition.timer
		lastValk = nil
		self.vb.ragingSpiritCount = 1
		warnRemorselessWinter:Show()
		timerPhaseTransition:Start()
		timerRagingSpiritCD:Start(6, self.vb.ragingSpiritCount)
		warnShamblingSoon:Cancel()
		timerShamblingHorror:Cancel()
		timerDrudgeGhouls:Cancel()
		timerSummonValkyr:Cancel()
		timerInfestCD:Cancel()
		soundInfestSoon:Cancel()
		timerNecroticPlagueCD:Cancel()
		timerTrapCD:Cancel()
		self:Unschedule(ScanCastTarget, self)
		timerDefileCD:Cancel()
		warnDefileSoon:Cancel()
		warnDefileSoon:CancelVoice()
		timerSoulreaperCD:Cancel()
		soundSoulReaperSoon:Cancel()
		self:RegisterShortTermEvents(
			"UPDATE_MOUSEOVER_UNIT",
			"UNIT_TARGET_UNFILTERED"
		)
		self:DestroyFrame()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(8)
		end
	elseif args:IsSpellID(72143, 72146, 72147, 72148) then
		enrageCasts[args.sourceGUID] = GetTime()
		timerEnrageCD:Cancel(args.sourceGUID)
		warnShamblingEnrage:Show(args.sourceName)
		specWarnEnrage:Show()
		timerEnrageCD:Start(args.sourceGUID)
	elseif spellId == 72262 then
		transitionEnd = nil
		self.vb.ragingSpiritCount = 0
		timerPhaseTransition:Cancel()
		warnQuake:Show()
		timerRagingSpiritCD:Cancel()
		NextPhase(self)
		self:UnregisterShortTermEvents()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	elseif spellId == 70372 then
		warnShamblingSoon:Cancel()
		warnShamblingHorror:Show()
		warnShamblingSoon:Schedule(55)
		timerShamblingHorror:Start()
	elseif spellId == 70358 then
		warnDrudgeGhouls:Show()
		timerDrudgeGhouls:Start()
	elseif spellId == 70498 then
		warnSummonVileSpirit:Show()
		timerVileSpirit:Start()
	elseif args:IsSpellID(70541, 73779, 73780, 73781) then
		warnInfest:Show()
		specWarnInfest:Show()
		if phaseTwoStart then
			local elapsed = GetTime() - phaseTwoStart
			phaseTwoStart = nil
			if elapsed < 15 then
				SetPhaseTimer(timerSummonValkyr, 15.5, elapsed)
				StartReaperTimer(24.5, elapsed)
				StartDefileTimer(32, 4.5, elapsed)
			end
		end
		StartInfestTimer(22.5)
	elseif spellId == 72762 then
		self:Unschedule(ScanCastTarget, self)
		self:Schedule(0.1, ScanCastTarget, self, args.sourceGUID, GetTime()+0.8, spellId)
		StartDefileTimer(self.vb.phase == 2 and self:IsDifficulty("heroic25") and 34.5 or 32.5, 5.5)
	elseif spellId == 73539 then
		self:Unschedule(ScanCastTarget, self)
		self:Schedule(0.08, ScanCastTarget, self, args.sourceGUID, GetTime()+0.42, spellId)
		timerTrapCD:Start()
	elseif spellId == 73650 then
		warnRestoreSoul:Show()
		timerRestoreSoul:Start()
		if mod.Options.RemoveImmunes then
			self:ScheduleMethod(39.99, "RemoveImmunes")
		end
	elseif spellId == 72350 then
		self:SetWipeTime(190)
		self:Stop()
		self:ClearIcons()
		if mod:IsDifficulty("heroic25") then
			timerRoleplay:Start(162)
		else
			timerRoleplay:Start()
		end
	elseif args:IsSpellID(69242, 73800, 73801, 73802) then
		timerSoulShriekCD:Start(args.sourceGUID)
	end
end

local function RecordValkyr(self, args)
	if lastValk and args.destGUID and self:GetCIDFromGUID(args.sourceGUID) == 36609 then
		valkyrSources[args.destGUID] = args.sourceGUID
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 71844 then
		RecordValkyr(self, args)
	elseif args:IsSpellID(70337, 73912, 73913, 73914) then
		lastPlague = args.destGUID
		warnNecroticPlague:Show(args.destName)
		timerNecroticPlagueCD:Start(self:IsDifficulty("heroic25") and 31 or 30)
		timerNecroticPlagueCleanse:Start()
		if args:IsPlayer() then
			specWarnNecroticPlague:Show()
			soundNecroticOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\necroticOnYou.mp3")
		end
		if self.Options.NecroticPlagueIcon then
			self:SetIcon(args.destName, 5, 5)
		end
		if self.Options.Nameplate1 and args.destGUID then
			DBM.Nameplate:Show(args.destGUID, 70337)
		end
	elseif args:IsSpellID(69409, 73797, 73798, 73799) then
		timerSoulreaperCD:Cancel()
		warnSoulreaper:Show(args.destName)
		specwarnSoulreaper:Show(args.destName)
		timerSoulreaper:Start(args.destName)
		StartReaperTimer(self.vb.phase == 2 and self:IsDifficulty("heroic25") and 33.5 or 30.5)
		if args:IsPlayer() then
			specWarnSoulreaper:Show()
			specWarnSoulreaper:Play("defensive")
		else
			specWarnSoulreaperOtr:Show(args.destName)
			specWarnSoulreaperOtr:Play("tauntboss")
		end
	elseif spellId == 69200 then
		self.vb.ragingSpiritCount = self.vb.ragingSpiritCount + 1
		if args.destName then timerSoulShriekCD:Start(self:IsDifficulty("heroic25") and 14 or 20, args.destName) end
		if args:IsPlayer() then
			specWarnRagingSpirit:Show()
			specWarnRagingSpirit:Play("targetyou")
		else
			warnRagingSpirit:Show(args.destName)
		end
		local firstHeroic = self.vb.phase == 1 and self:IsDifficulty("heroic25")
		local interval = self.vb.phase == 1 and (firstHeroic and 22.5 or 20) or 17
		if (firstHeroic and self.vb.ragingSpiritCount > 3) or (transitionEnd and GetTime() + interval >= transitionEnd) then
			timerRagingSpiritCD:Cancel()
		else
			timerRagingSpiritCD:Start(interval, self.vb.ragingSpiritCount)
		end
		if self.Options.RagingSpiritIcon then
			self:SetIcon(args.destName, 7, 5)
		end
	elseif args:IsSpellID(68980, 74325, 74326, 74327) then
		timerHarvestSoul:Start(args.destName)
		timerHarvestSoulCD:Start()
		if args:IsPlayer() then
			specWarnHarvestSoul:Show()
			specWarnHarvestSoul:Play("targetyou")
		else
			warnHarvestSoul:Show(args.destName)
		end
		if self.Options.HarvestSoulIcon then
			self:SetIcon(args.destName, 6, 5)
		end
	elseif args:IsSpellID(73654, 74295, 74296, 74297) then
		specWarnHarvestSouls:Show()

		timerHarvestSoulCD:Start(107)
		timerVileSpirit:Cancel()
		timerSoulreaperCD:Cancel()
		soundSoulReaperSoon:Cancel()
		timerDefileCD:Cancel()
		warnDefileSoon:Cancel()
		warnDefileSoon:CancelVoice()
		self:SetWipeTime(50)
		self:Schedule(50, RestoreWipeTime, self)
	end
end

local function ClearPlague(self, args)
	local guid = args.destGUID
	if not guid or (guid ~= lastPlague and not plagueExpires[guid]) then return end
	plagueExpires[guid] = nil
	if guid == lastPlague then lastPlague = nil end
	if self.Options.NecroticPlagueIcon and args.destName then
		self:RemoveIcon(args.destName)
	end
	if self.Options.Nameplate1 then
		DBM.Nameplate:Hide(guid, 70337)
	end
end

function mod:SPELL_DISPEL(args)
	local id = args.extraSpellId
	if id == 70337 or id == 73912 or id == 73913 or id == 73914 or id == 70338 or id == 73785 or id == 73786 or id == 73787 then
		ClearPlague(self, args)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(70337, 73912, 73913, 73914, 70338, 73785, 73786, 73787) then
		ClearPlague(self, args)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 71844 then
		RecordValkyr(self, args)
	elseif args:IsSpellID(72143, 72146, 72147, 72148) then
		if not enrageCasts[args.destGUID] or GetTime() - enrageCasts[args.destGUID] > 3 then
			warnShamblingEnrage:Show(args.destName)
			timerEnrageCD:Start(args.destGUID)
		end
	elseif spellId == 28747 then
		specWarnEnrageLow:Show()
	elseif args:IsSpellID(72754, 73708, 73709, 73710) and args:IsPlayer() and self:AntiSpam(2, 1) then
		specWarnDefile:Show()
		specWarnDefile:Play("runaway")
		soundDefileOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\defileOnYou.mp3")
	elseif spellId == 73650 and self:AntiSpam(3, 2) then
		timerHarvestSoulCD:Start(60)
		timerVileSpirit:Start(10)
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(70338, 73785, 73786, 73787) then
		if self.Options.AnnouncePlagueStack and DBM:GetRaidRank() > 0 then
			local amount = args.amount or 1
			if amount >= 30 and not warnedAchievement then
				SendChatMessage(L.AchievementCompleted:format(args.destName, amount), "RAID_WARNING")
				warnedAchievement = true
			elseif amount >= 10 and amount % 5 == 0 then
				SendChatMessage(L.PlagueStackWarning:format(args.destName, amount), "RAID")
			end
		end
	end
end

do
	local function scanValkyrTargets(self)
		if not lastValk or GetTime() - lastValk >= 10 then return end
		for uId, raidIndex in DBM:GetGroupMembers() do
			if UnitInVehicle(uId) then
				local guid = UnitGUID(uId)
				local name = UnitName(uId)
				if guid and name and not valkyrTargets[guid] then
					valkyrTargets[guid] = true
					valkyrWarning:Show(name)
					local source = self.Options.ValkyrIcon and valkyrSources[guid]
					local valkyr = source and DBM:GetUnitIdFromGUID(source)
					local icon = valkyr and GetRaidTargetIndex(valkyr)
					if self.Options.ShowFrame and raidIndex and raidIndex > 0 then
						local _, _, subgroup, _, _, fileName = GetRaidRosterInfo(raidIndex)
						self:AddEntry(name, subgroup or 0, fileName, icon)
					end
					if UnitIsUnit(uId, "player") then
						specWarnYouAreValkd:Show()
						specWarnYouAreValkd:Play("targetyou")
					end
					if self.Options.AnnounceValkGrabs and IsInRaid() and DBM:GetRaidRank() > 0 then
						if icon then
							SendChatMessage(L.ValkGrabbedIcon:format(icon, name), "RAID")
						else
							SendChatMessage(L.ValkGrabbed:format(name), "RAID")
						end
					end
				end
			end
		end
		self:Schedule(0.5, scanValkyrTargets, self)
	end

	function mod:SPELL_SUMMON(args)
		local spellId = args.spellId
		if spellId == 70372 and self:IsDifficulty("heroic25") then
			timerEnrageCD:Start(11.5, args.destGUID)
		elseif spellId == 69037 then
			if not lastValk or GetTime() - lastValk > 15 then
				table.wipe(valkyrTargets)
				table.wipe(valkyrSources)
				if self.Options.ShowFrame then
					self:CreateFrame()
				end
				warnSummonValkyr:Show()
				timerSummonValkyr:Start()
				lastValk = GetTime()
				scanValkyrTargets(self)
				if self.Options.ValkyrIcon then
					local cid = self:GetCIDFromGUID(args.destGUID)
					if self:IsDifficulty("normal25", "heroic25") then
						self:ScanForMobs(cid, 1, 2, 3, nil, 20, "ValkyrIcon")
					else
						self:ScanForMobs(cid, 1, 2, 1, nil, 20, "ValkyrIcon")
					end
				end
			end
		end
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if destGUID ~= UnitGUID("player") then return end
	if spellId == 73529 and self:AntiSpam(2, 4) then
		specWarnTrapDamage:Show()
		specWarnTrapDamage:Play("watchstep")
	elseif (spellId == 68983 or spellId == 73791 or spellId == 73792 or spellId == 73793) and self:AntiSpam(2, 3) then
		specWarnWinter:Show()
		specWarnWinter:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_HEALTH(uId)
	local cid = self:GetUnitCreatureId(uId)
	if cid ~= 36609 and cid ~= 36597 then return end
	local guid, maximum = UnitGUID(uId), UnitHealthMax(uId)
	if not guid or not maximum or maximum <= 0 then return end
	local health = UnitHealth(uId) / maximum
	if self:IsHeroic() and cid == 36609 and health <= 0.55 and not warnedValkyrGUIDs[guid] then
		warnedValkyrGUIDs[guid] = true
		specWarnValkyrLow:Show()
		specWarnValkyrLow:Play("stopattack")
	end
	if self.vb.phase == 1 and not self.vb.warned_preP2 and cid == 36597 and health <= 0.73 then
		self.vb.warned_preP2 = true
		warnPhase2Soon:Show()
	elseif self.vb.phase == 2 and not self.vb.warned_preP3 and cid == 36597 and health <= 0.43 then
		self.vb.warned_preP3 = true
		warnPhase3Soon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self.inCombat and msg:find(L.LKPull, 1, true) then
		self:SendSync("CombatStart")
		if self.Options.ShowFrame then
			self:CreateFrame()
		end
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 37698 then
		enrageCasts[args.destGUID] = nil
		timerEnrageCD:Cancel(args.destGUID)
	elseif cid == 36701 then
		timerSoulShriekCD:Cancel(args.destGUID)
	end
end

function mod:UNIT_AURA_UNFILTERED(uId)
	if not UnitIsPlayer(uId) then return end
	local guid = UnitGUID(uId)
	if not guid or guid == lastPlague then return end
	local _, _, _, _, _, _, expires = DBM:UnitDebuff(uId, 70338, 73785, 73786, 73787)
	if expires and expires > 0 and plagueExpires[guid] ~= expires then
		local name = DBM:GetUnitFullName(uId)
		if not name then return end
		plagueExpires[guid] = expires
		warnNecroticPlagueJump:Show(name)
		timerNecroticPlagueCleanse:Start()
		if UnitIsUnit(uId, "player") and not self:IsTank() then
			specWarnNecroticPlague:Show()
			soundNecroticOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\necroticOnYou.mp3")
		end
		if self.Options.NecroticPlagueIcon then
			self:SetIcon(name, 5, 5)
		end
	end
end

function mod:UNIT_EXITING_VEHICLE(uId)
	mod:RemoveEntry(UnitName(uId))
end

local function CheckSphere(self, uId)
	if DBM:GetUnitCreatureId(uId) ~= 36633 then return end
	local guid = UnitGUID(uId)
	if not guid or iceSpheresGUIDs[guid] then return end
	local target = UnitName(uId.."target")
	if target and UnitIsPlayer(uId.."target") then
		self:SendSync("SphereTarget", target, guid)
	end
end

function mod:UPDATE_MOUSEOVER_UNIT()
	CheckSphere(self, "mouseover")
end

function mod:UNIT_TARGET_UNFILTERED(uId)
	CheckSphere(self, uId)
	CheckSphere(self, uId.."target")
end

function mod:OnSync(msg, target, guid)
	if msg == "CombatStart" and not self.inCombat then
		timerCombatStart:Start(self:IsDifficulty("heroic25") and 54 or nil)
	elseif msg == "SphereTarget" and self.inCombat and self.vb.ragingSpiritCount > 0 and target then
		local name, embeddedGUID = strsplit("\t", target)
		guid = embeddedGUID or guid
		if not name or name == "" or not guid or self:GetCIDFromGUID(guid) ~= 36633 or iceSpheresGUIDs[guid] then return end
		iceSpheresGUIDs[guid] = name
		warnIceSpheresTarget:Show(name)
		if name == UnitName("player") then
			specWarnIceSpheresYou:Show()
			specWarnIceSpheresYou:Play("161411")
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheFrozenThrone/LichKingFrame.lua
DBM:GetModByName("LichKing").targetDuration = 35

-- TheFrozenThrone/Jaina.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Jaina", addon, 5)
local L = mod:GetLocalizedStrings()
local CL = DBM_COMMON_L
mod:SetRevision("20261219000000")
mod:SetCreatureID(200000)
mod:RegisterCombat("combat_yell", L.YellPull)
mod:SetUsedIcons(2, 3, 4, 5, 6, 7, 8)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 306464 306468 306454 306483 306485 306491 306531 306545",
	"SPELL_CAST_SUCCESS 306516",
	"SPELL_AURA_APPLIED 306464 306495 306487 306502 306535 306523 306524 306455 306504",
	"SPELL_AURA_APPLIED_DOSE 306464 306495 306487 306502 306535 306523 306524 306455 306504",
	"SPELL_AURA_REMOVED 306464 306549 306502 306487"

)
local timerCombatStart		= mod:NewTimer(54, "TimerCombatStart", 2457, nil, nil, 6)
local timerSummonElemenCD	= mod:NewCDTimer(46, 306454, nil, nil, nil, 1, nil, CL.TANK_ICON)
local timerArcaneStormCD	= mod:NewCDTimer(62, 306464, nil, nil, nil, 2, nil, CL.MAGIC_ICON)
local timerArcaneStorm 		= mod:NewCastTimer(10, 306464, nil, nil, nil, 2, nil, CL.MAGIC_ICON)
local timerUnstableMagicCD	= mod:NewCDTimer(22, 306468, nil, nil, nil, 4, nil, CL.DISEASE_ICON)
local timerRaysCD	        = mod:NewCDTimer(28, 306485, nil, nil, nil, 2, nil, CL.INTERRUPT_ICON)
local timerMeteorCD	        = mod:NewCDTimer(35, 306491, nil, nil, nil, 2, nil, CL.MAGIC_ICON)
local timerFirewhirlCD	    = mod:NewCDTimer(65, 306495, nil, nil, nil, 3, nil)
local timerCollapse 		= mod:NewCastTimer(20, 306500, nil, nil, nil, 2, nil)
local timerPhase2 		    = mod:NewCastTimer(10, 306483, nil, nil, nil, 6, nil)
local timerIceWrathCD       = mod:NewCDTimer(180, 306545, nil, nil, nil, 6, nil, CL.MAGIC_ICON)
local timerFreezing 		= mod:NewTimer(6, "TimerFreezing", 306523, nil, nil, 3)
local timerFire  	     	= mod:NewTargetTimer(10, 306504, nil, "Tank", nil, 4, nil, CL.TANK_ICON)

local warnNextPhase         = mod:NewAnnounce("WarnNextPhase", 1)
local warnUnstableMagicSoon = mod:NewSoonAnnounce(306468, 2)
local warnArcaneStormSoon   = mod:NewSoonAnnounce(306464, 2)

local warnFirewhirl         = mod:NewSpellAnnounce(306495, 2)
local warnExplosiveFlame	= mod:NewTargetAnnounce(306487, 4)
local warnWildFlame         = mod:NewTargetAnnounce(306502, 4)
local warnVengefulIce       = mod:NewTargetAnnounce(306535, 4)
local warnIceMark           = mod:NewTargetAnnounce(306523, 4)
local warnStak              = mod:NewStackAnnounce(306455, 4)
local warnFire              = mod:NewStackAnnounce(306504, 3, nil, "Tank")

local specWarnArcaneStorm   = mod:NewSpecialWarningMoveAway(306464, nil, nil, nil, 3, 5)
local specWarnUnstableMagic = mod:NewSpecialWarningYou(306468, nil, nil, nil, 2, 2)
local specWarnRays          = mod:NewSpecialWarningSpell(306485, nil, nil, nil, 2, 2)
local specWarnExplosive     = mod:NewSpecialWarningRun(306487, nil, nil, nil, 4, 5)
local specWarnWildFlame     = mod:NewSpecialWarningMove(306502, nil, nil, nil, 4, 5)
local specWarnWildFlameNear = mod:NewSpecialWarning("SpecWarnWildFlameNear", nil, nil, nil, 1, 2, nil, nil, 306545)
local specWarnVengefulIce   = mod:NewSpecialWarningMove(306535, nil, nil, nil, 1, 2)
local specWarnIceWrath      = mod:NewSpecialWarning("SpecWarnIceWrath", nil, nil, nil, 1, 2)
local specWarnIceMark       = mod:NewSpecialWarningRun(306523, nil, nil, nil, 1, 2)
local specWarnIceRush       = mod:NewSpecialWarningMove(306531, "Melee", nil, nil, 1, 2)

local berserkTimer			= mod:NewBerserkTimer(1802)

mod:AddSetIconOption("SetIconOnExplosiveTargets", 306487, true, true, {3, 4, 5, 6, 7, 8})
mod:AddBoolOption("AnnounceExplosive", false)
mod:AddBoolOption("RangeFrame")
mod:AddNamePlateOption("Nameplate1", 306487, true)
mod:AddNamePlateOption("Nameplate2", 306502, true)

mod.vb.phase = 1
local ExplosiveTargets = {}
local ExplosiveIcons = 8
local wildFlameTargets = {}
local vengerfulIceTargets = {}
local iceMarkTargets = {}

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 3392, "Lady Jaina Proudmoore")
	self:SetStage(1)
	ExplosiveIcons = 8
	berserkTimer:Start()
	timerSummonElemenCD:Start(27)
	timerArcaneStormCD:Start(64)
	timerUnstableMagicCD:Start(26)
	warnArcaneStormSoon:Schedule(61)
	warnUnstableMagicSoon:Schedule(23)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 3392, "Lady Jaina Proudmoore", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:WildFlame()
	warnWildFlame:Show(table.concat(wildFlameTargets, "<, >"))
	table.wipe(wildFlameTargets)
end

do

	function mod:SetExplosiveIcons()
		table.sort(ExplosiveTargets, function(v1,v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		for _, v in ipairs(ExplosiveTargets) do
			if mod.Options.AnnounceExplosive then
				if DBM:GetRaidRank() > 0 then
					SendChatMessage(L.ExplosiveIcon:format(ExplosiveIcons, UnitName(v)), "RAID_WARNING")
				else
					SendChatMessage(L.ExplosiveIcon:format(ExplosiveIcons, UnitName(v)), "RAID")
				end
			end
			if self.Options.SetIconOnExplosiveTargets then
				self:SetIcon(UnitName(v), ExplosiveIcons, 6)
			end
			ExplosiveIcons = ExplosiveIcons - 1
		end
		if #ExplosiveTargets >= 6 then
			warnExplosiveFlame:Show(table.concat(ExplosiveTargets, "<, >"))
			table.wipe(ExplosiveTargets)
			ExplosiveIcons = 8
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(306464) then
		specWarnArcaneStorm:Show()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(10)
			self:ScheduleMethod(11, "Range")
		end
	elseif args:IsSpellID(306468) then
		specWarnUnstableMagic:Show()
		timerUnstableMagicCD:Start()
		warnUnstableMagicSoon:Schedule(21)
	elseif args:IsSpellID(306454) then
		timerSummonElemenCD:Start()
	elseif args:IsSpellID(306483) then
		warnNextPhase:Show(2 .. ": " .. args.spellName)
		self:SetStage(2)
		timerArcaneStormCD:Cancel()
		timerUnstableMagicCD:Cancel()
		warnArcaneStormSoon:Cancel()
		warnUnstableMagicSoon:Cancel()
		timerRaysCD:Start(17)
		timerMeteorCD:Start(29)
		timerFirewhirlCD:Start(60)
		timerPhase2:Start()

	elseif args:IsSpellID(306485) then
		timerRaysCD:Start()
		specWarnRays:Show()
	elseif args:IsSpellID(306491) then
		timerMeteorCD:Start()
	elseif args:IsSpellID(306531) then
		specWarnIceRush:Show()
	elseif args:IsSpellID(306545) then
		specWarnIceWrath:Show()
	end
end

function mod:Range()
	DBM.RangeCheck:Hide()
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(306464) then
		timerArcaneStorm:Start()
		timerSummonElemenCD:Start(11)
	elseif args:IsSpellID(306495) then
		timerFirewhirlCD:Schedule(20)
		timerCollapse:Start()
		warnFirewhirl:Show()
		if timerRaysCD:GetTime() > 0 then
			timerRaysCD:Update(select(1, timerRaysCD:GetTime()), select(2, timerRaysCD:GetTime()) + 20)
		else
			timerRaysCD:Start(20)
		end
		if timerMeteorCD:GetTime() > 0 then
			timerMeteorCD:Update(select(1, timerMeteorCD:GetTime()), select(2, timerMeteorCD:GetTime()) + 20)
		else
			timerMeteorCD:Start(20)
		end
	elseif args:IsSpellID(306487) then
		ExplosiveTargets[#ExplosiveTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnExplosive:Show()
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 306487)
		end
		self:ScheduleMethod(0.1, "SetExplosiveIcons")
	elseif args:IsSpellID(306502) then
		if args:IsPlayer() then
			specWarnWildFlame:Show()
		else
			local uId = DBM:GetRaidUnitId(args.destName)
			if uId then
				local inRange = CheckInteractDistance(uId, 3)
				local x, y = GetPlayerMapPosition(uId)
				if x == 0 and y == 0 then
					SetMapToCurrentZone()
					x, y = GetPlayerMapPosition(uId)
				end
				if inRange then
					specWarnWildFlameNear:Show()
				end
			end
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 306502)
		end
		wildFlameTargets[#wildFlameTargets + 1] = args.destName
		self:UnscheduleMethod("WildFlame")
		self:ScheduleMethod(0.1, "WildFlame")
	elseif args:IsSpellID(306535) then
		vengerfulIceTargets[#vengerfulIceTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnVengefulIce:Show()
		end
		if #vengerfulIceTargets >= 2 then
			warnVengefulIce:Show(table.concat(vengerfulIceTargets, "<, >"))
			table.wipe(vengerfulIceTargets)
		end
	elseif args:IsSpellID(306523, 306524) then
		iceMarkTargets[#iceMarkTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnIceMark:Show()
		end
		if #iceMarkTargets >= 6 then
			warnIceMark:Show(table.concat(iceMarkTargets, "<, >"))
			table.wipe(iceMarkTargets)
		end
		timerFreezing:Start()
	elseif args:IsSpellID(306455) then
		warnStak:Show(args.destName, args.amount or 1)
	elseif args:IsSpellID(306504) then
		warnFire:Show(args.destName, args.amount or 1)
		timerFire:Start(args.destName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(306516) then
		warnNextPhase:Show(3 .. ": " .. L.blackIce)
		self:SetStage(3)
		timerRaysCD:Cancel()
		timerMeteorCD:Cancel()
		timerFirewhirlCD:Cancel()
		timerIceWrathCD:Start(135)
		self:NewCDTimer(120, 306545)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(306464) then
		timerArcaneStormCD:Start(52)
		warnArcaneStormSoon:Schedule(42)
	elseif args:IsSpellID(306549) then
		timerIceWrathCD:Start()
	elseif args:IsSpellID(306502) then
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 306502)
		end
	elseif args:IsSpellID(306487) then
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 306487)
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellStart then
		self:ScheduleMethod(54, "OnCombatStart")
		timerCombatStart:Start()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end
