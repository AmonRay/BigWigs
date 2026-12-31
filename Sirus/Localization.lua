-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local DBM_CORE_L, DBM_COMMON_L = DBM.L, DBM.CL
do
local L = DBM_CORE_L
local prewarnOption						= "Show pre-warning for $spell:%s"
L.NORMAL_MODE = "Normal"
L.HEROIC_MODE = "Heroic"
L.NORMAL_MODE25 = "Normal (25)"
L.HEROIC_MODE25 = "Heroic (25)"
L.RAID_DOWN								= "%s cleared after %s!"
L.RAID_DOWN_L							= "%s cleared after %s! Your fastest clear took %s."
L.RAID_DOWN_NR							= "%s cleared after %s! This is a new record! (Old record was %s)."
L.MIN									= "min"
L.SEC									= "sec"
L.GENERIC_TIMER_BERSERK					= "Berserk"
L.GENERIC_TIMER_COMBAT					= "Combat starts"
L.OPTION_TIMER_COMBAT					= "Show timer for combat start"
L.OPTION_CATEGORY_DROPDOWNS				= "Dropdowns"--Still put in MISC sub grooup, just used for line separators since multiple of these on a fight (or even having on of these at all) is rare.
L.AUTO_ANNOUNCE_TEXTS = {
	you									= "%s on YOU",
	target								= "%s on >%%s<",
	targetdistance						= "%s on >%%s< (%%d yd)",
	targetsource						= ">%%s< cast %s on >%%s<",
	targetcount							= "%s (%%s) on >%%s<",
	targetcountdistance					= "%s (%%s) on >%%s< (%%d yd)",
	spell								= "%s",
	incoming							= "%s incoming debuff",
	incomingcount						= "%s incoming debuff (%%s)",
	ends								= "%s ended",
	endtarget							= "%s ended: >%%s<",
	fades								= "%s faded",
	addsleft							= "%s remaining: %%d",
	cast								= "Casting %s: %.1f sec",
	soon								= "%s soon",
	sooncount							= "%s (%%s) soon",
	countdown							= "%s in %%ds",
	prewarn								= "%s in %s",
	bait								= "%s soon - bait now",
	stage								= "Stage %s",
	prestage							= "Stage %s soon",
	count								= "%s (%%s)",
	stack								= "%s on >%%s< (%%d)",
	moveto								= "%s - move to >%%s<"
}
L.AUTO_ANNOUNCE_OPTIONS = {
	you									= "Announce when $spell:%s on you",
	target								= "Announce $spell:%s targets",
	targetdistance						= "Announce $spell:%s targets (with distance)",
	targetNF							= "Announce $spell:%s targets (ignores global target filter)",
	targetsource						= "Announce $spell:%s targets (with source)",
	targetcount							= "Announce $spell:%s targets (with count)",
	targetcountdistance					= "Announce $spell:%s targets (with count and distance)",
	spell								= "Announce when $spell:%s has been cast",
	incoming							= "Announce when $spell:%s has incoming debuffs",
	incomingcount						= "Announce (with count) when $spell:%s has incoming debuffs",
	ends								= "Announce when $spell:%s has ended",
	endtarget							= "Announce when $spell:%s has ended (with target)",
	fades								= "Announce when $spell:%s has faded",
	addsleft							= "Announce how many $spell:%s remain",
	cast								= "Announce when $spell:%s begins casting",
	soon								= prewarnOption,
	sooncount							= "Show pre-warning (with count) for $spell:%s", -- deviation from retail, since count should be described in the UI
	countdown							= "Show pre-warning countdown spam for $spell:%s",
	prewarn								= prewarnOption,
	bait								= "Show pre-warning (to bait) for $spell:%s",
	stage								= "Announce Stage %s",
	stagechange							= "Announce stage changes",
	prestage							= "Show a prewarning for Stage %s",
	count								= "Announce when $spell:%s has been cast (with count)",
	stack								= "Announce $spell:%s stacks",
	moveto								= "Announce when to move to someone or some place for $spell:%s"
}
L.AUTO_SPEC_WARN_TEXTS = {
	spell								= "%s!",
	ends								= "%s ended",
	fades								= "%s faded",
	soon								= "%s soon",
	sooncount							= "%s (%%s) soon",
	bait								= "%s soon - bait now",
	prewarn								= "%s in %s",
	dispel								= "%s on >%%s< - dispel now",
	interrupt							= "%s - interrupt >%%s<!",
	interruptcount						= "%s - interrupt >%%s<! (%%d)",
	you									= "%s on you",
	youcount							= "%s (%%s) on you",
	youpos								= "%s (Position: %%s) on you",
	youposcount							= "%s (%%s) (Position: %%s) on you",
	soakpos								= "%s (Soak Position: %%s)",
	target								= "%s on >%%s<",
	targetcount							= "%s (%%s) on >%%s< ",
	defensive							= "%s - defensive",
	taunt								= "%s on >%%s< - taunt now",
	close								= "%s on >%%s< near you",
	move								= "%s - move away",
	keepmove							= "%s - keep moving",
	stopmove							= "%s - stop moving",
	dodge								= "%s - dodge attack",
	dodgecount							= "%s (%%s) - dodge attack",
	dodgeloc							= "%s - dodge from %%s",
	moveaway							= "%s - move away from others",
	moveawaycount						= "%s (%%s) - move away from others",
	moveto								= "%s - move to >%%s<",
	soak								= "%s - soak it",
	soakcount							= "%s - soak %%s",
	jump								= "%s - jump",
	run									= "%s - run away",
	runcount							= "%s - run away (%%s)",
	cast								= "%s - stop casting",
	lookaway							= "%s on %%s - look away",
	reflect								= "%s on >%%s< - stop attacking",
	count								= "%s! (%%s)",
	stack								= "%%d stacks of %s on you",
	switch								= "%s - switch targets",
	switchcount							= "%s - switch targets (%%s)",
	gtfo								= "%%s damage - move away",
	adds								= "Incoming Adds - switch targets",--Basically a generic of switch
	addscount							= "Incoming Adds - switch targets (%%s)",--Basically a generic of switch
	addscustom							= "Incoming Adds - %%s",--Same as above, but more info, pretty much made for like 3 boss mods, such as akama
	targetchange						= "Target Change - switch to %%s"
}
L.AUTO_TIMER_TEXTS = {
	target								= "%s: %%s",
	targetcount							= "%s (%%2$s): %%1$s",
	cast								= "%s",
	castshort							= "%s ",--if short timers enabled, cast and next are same timer text, this is a conflict. the space resolves it
	castcount							= "%s (%%s)",
	castcountshort						= "%s (%%s) ",--Resolve short timer conflict with next timers
	castsource							= "%s: %%s",
	castsourceshort						= "%s: %%s ",--Resolve short timer conflict with next timers
	active								= "%s ends",--Buff/Debuff/event on boss
	fades								= "%s fades",--Buff/Debuff on players
	ai									= "%s AI",

	cd									= "%s CD",
	cdshort								= "~%s",
	cdcount								= "%s (%%s) CD",
	cdcountshort						= "~%s (%%s)",
	cdsource							= "%s CD: >%%s<",
	cdsourceshort						= "~%s: >%%s<",
	cdspecial							= "Special CD",
	cdspecialshort						= "~Special",

	next								= "Next %s",
	nextshort							= "%s",
	nextcount							= "Next %s (%%s)",
	nextcountshort						= "%s (%%s)",
	nextsource							= "Next %s: %%s",
	nextsourceshort						= "%s: %%s",
	nextspecial							= "Next Special",
	nextspecialshort					= "Special",

	var									= "%s",
	varcount							= "%s (%%s)",
	varsource							= "%s: >%%s<",--Now same as next, as the ~ was moved to timer number -- OPTIONAL
	varspecial							= "Special",--Now same as next, as the ~ was moved to timer number
	varcombo							= "%%1$s + %%2$s",--Now same as next, as the ~ was moved to timer number -- OPTIONAL

	achievement							= "%s",
	stage								= "Next Stage",
	stageshort							= "Stage",
	adds								= "Incoming Adds",
	addsshort							= "Adds",
	addscustom							= "Incoming Adds (%%s)",
	addscustomshort						= "Adds (%%s)",
	roleplay							= "Role play"
}
L.AUTO_TIMER_TEXTS.cdnp					= L.AUTO_TIMER_TEXTS.cd
L.AUTO_TIMER_TEXTS.nextnp				= L.AUTO_TIMER_TEXTS.next
L.AUTO_TIMER_TEXTS.cdcountnp			= L.AUTO_TIMER_TEXTS.cdcount
L.AUTO_TIMER_TEXTS.nextcountnp			= L.AUTO_TIMER_TEXTS.nextcount
L.AUTO_ICONS_OPTION_TARGETS				= "Set icons on $spell:%s targets"--Usually used for player targets with no specific sorting
L.AUTO_ARROW_OPTION_TEXT				= "Show " .. L.DBM .. " Arrow to move toward target affected by $spell:%s"
L.AUTO_YELL_OPTION_TEXT = {
	shortyell							= "Yell when you are affected by $spell:%s",
	yell								= "Yell (with player name) when you are affected by $spell:%s",
	yellme								= "Yell when you are affected by $spell:%s",
	count								= "Yell (with count) when you are affected by $spell:%s",
	fade								= "Yell (with countdown and spell name) when $spell:%s is fading",
	shortfade							= "Yell (with countdown) when $spell:%s is fading",
	iconfade							= "Yell (with countdown and icon) when $spell:%s is fading",
	position							= "Yell (with position and player name) when you are affected by $spell:%s",
	shortposition						= "Yell (with position) when you are affected by $spell:%s",
	combo								= "Yell (with custom text) when you are affected by $spell:%s and other spells at same time",
	repeatplayer						= "Yell repeatedly (with player name) when you are affected by $spell:%s",
	repeaticon							= "Yell repeatedly (with icon) when you are affected by $spell:%s"
}
L.SPEED_CLEAR_TIMER_TEXT				= "Best Clear"
L.TIMER_RESPAWN							= "%s Respawn"
L.SCENARIO_STAGE						= "Stage %d"
L.HARD_MODE								= "Hard Mode" -- 17220
local CL = DBM_COMMON_L

--General
CL.NONE								= "None"
CL.RANDOM							= "Random"
CL.UNKNOWN							= "Unknown"--UNKNOWN which is "Unknown" (does u vs U matter?)
CL.NEXT								= "Next %s"
CL.COOLDOWN							= "%s CD"
CL.INCOMING							= "%s Incoming"
CL.INTERMISSION						= "Intermission"--No blizz global for this, and will probably be used in most end tier fights with intermission phases
CL.NO_DEBUFF						= "Not %s"--For use in places like info frame where you put "Not Spellname"
CL.ALLY								= "Ally"--Such as "Move to Ally"
CL.ALLIES							= "Allies"--Such as "Move to Allies"
CL.CLEAR							= "Clear"
CL.SAFE								= "Safe"
CL.NOTSAFE							= "Not Safe"
CL.SEASONAL							= "Seasonal"--Used for option headers to label options that apply to seasonal mechanics (Such as season of mastery on classic era)
CL.YOU								= "You"
--Movements/Places
CL.LEFT								= "Left"
CL.RIGHT							= "Right"
CL.BOTH								= "Both"
CL.BEHIND							= "Behind"
CL.BACK								= "Back"--Back as in back of the room, not back as in body part
CL.SIDE								= "Side"--Side as in move to the side
CL.TOP								= "Top"--Top as in up top, not BDSM
CL.BOTTOM							= "Bottom"--Bottom as in at the bottom, not BDSM
CL.MIDDLE							= "Middle"
CL.FRONT							= "Front"
CL.EAST								= "East"
CL.WEST								= "West"
CL.NORTH							= "North"
CL.SOUTH							= "South"
CL.SHIELD							= "Shield"
CL.PILLAR							= "Pillar"
CL.SHELTER							= "Shelter"
CL.EDGE								= "Room Edge"
CL.FAR_AWAY							= "Far Away"
CL.PIT								= "Pit"--Pit, as in hole in ground
--Mechanics
CL.BOMB								= "Bomb"
CL.BOMBS							= "Bombs"
CL.ORB								= "Orb"
CL.ORBS								= "Orbs"
CL.RING								= "Ring"
CL.RINGS							= "Rings"
CL.CHEST							= "Chest"--As in Treasure 'Chest'. Not Chest as in body part.
CL.ADD								= "Add"--A fight Add as in "boss spawned extra adds"
CL.ADDS								= "Adds"
CL.ADDCOUNT							= "Add %s"--ie, Add 1, Add 2, Add 3
CL.BIG_ADD							= "Big Add"
CL.BOSS								= "Boss"
CL.ENEMIES							= "Enemies"
CL.BREAK_LOS						= "Break LOS"
CL.RESTORE_LOS						= "Maintain LOS"
CL.BOSSTOGETHER						= "Bosses Together"
CL.BOSSAPART						= "Bosses Apart"
CL.MINDCONTROL						= "Mind Control"
CL.TANKCOMBO						= "Tank Combo"
CL.TANKCOMBOC						= "Tank Combo (%s)"
CL.AOEDAMAGE						= "AOE Damage"
CL.GROUPSOAK						= "Group Soak"
CL.GROUPSOAKS						= "Group Soaks"

--Journal Icons should not be copied to non english locals, do not include this section
local EJIconPath = "AddOns\\DBM-Core\\textures"
--Role Icons
CL.TANK_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:6:21:7:27|t" -- NO TRANSLATE
CL.DAMAGE_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:39:55:7:27|t" -- NO TRANSLATE
CL.HEALER_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:70:86:7:27|t" -- NO TRANSLATE

CL.TANK_ICON_SMALL					= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:12:12:0:0:255:66:6:21:7:27|t" -- NO TRANSLATE
CL.DAMAGE_ICON_SMALL				= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:12:12:0:0:255:66:39:55:7:27|t" -- NO TRANSLATE
CL.HEALER_ICON_SMALL				= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:12:12:0:0:255:66:70:86:7:27|t" -- NO TRANSLATE
--Importance Icons
CL.HEROIC_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:22:22:0:0:255:66:102:118:7:27|t" -- NO TRANSLATE
CL.DEADLY_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:22:22:0:0:255:66:133:153:7:27|t" -- NO TRANSLATE
CL.IMPORTANT_ICON					= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:168:182:7:27|t" -- NO TRANSLATE
CL.MYTHIC_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:22:22:0:0:255:66:133:153:40:58|t" -- NO TRANSLATE

CL.HEROIC_ICON_SMALL				= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:14:14:0:0:255:66:102:118:7:27|t" -- NO TRANSLATE
CL.DEADLY_ICON_SMALL				= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:14:14:0:0:255:66:133:153:7:27|t" -- NO TRANSLATE
CL.IMPORTANT_ICON_SMALL				= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:12:12:0:0:255:66:168:182:7:27|t" -- NO TRANSLATE
--Type Icons
CL.INTERRUPT_ICON					= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:198:214:7:27|t" -- NO TRANSLATE
CL.MAGIC_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:229:247:7:27|t" -- NO TRANSLATE
CL.CURSE_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:6:21:40:58|t" -- NO TRANSLATE
CL.POISON_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:39:55:40:58|t" -- NO TRANSLATE
CL.DISEASE_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:70:86:40:58|t" -- NO TRANSLATE
CL.ENRAGE_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:102:118:40:58|t" -- NO TRANSLATE
CL.BLEED_ICON						= "|TInterface\\" .. EJIconPath .. "\\UI-EJ-Icons.blp:20:20:0:0:255:66:168:182:40:58|t" -- NO TRANSLATE

end
if GetLocale() == "ruRU" then
local L = DBM_CORE_L
local prewarnOption						= "Предупреждать заранее о $spell:%s"
L.NORMAL_MODE = "Обычный режим"
L.HEROIC_MODE = "Героический режим"
L.NORMAL_MODE25 = "Обычный режим (25)"
L.HEROIC_MODE25 = "Героический режим (25)"
L.RAID_DOWN							= "%s зачищен за %s!"
L.RAID_DOWN_L						= "%s зачищен за %s! Текущий рекорд %s."
L.RAID_DOWN_NR						= "%s зачищен за %s! Это новый рекорд! (Предыдущий рекорд был %s)."
L.MIN								= "мин"
L.SEC								= "сек"
L.GENERIC_TIMER_BERSERK				= "Берсерк"
L.GENERIC_TIMER_COMBAT				= "Бой начинается"
L.OPTION_TIMER_COMBAT				= "Отсчёт времени до начала боя"
L.OPTION_CATEGORY_DROPDOWNS			= "Выпадающие списки"
L.AUTO_ANNOUNCE_TEXTS.you			= "%s на тебе"
L.AUTO_ANNOUNCE_TEXTS.target		= "%s на |3-5(>%%s<)"
L.AUTO_ANNOUNCE_TEXTS.targetdistance	= "%s на |3-5(>%%s<) (%%d м)"
L.AUTO_ANNOUNCE_TEXTS.targetsource	= ">%%s< применяется %s на >%%s<"
L.AUTO_ANNOUNCE_TEXTS.targetcount	= "%s (%%s) на |3-5(>%%s<)"
L.AUTO_ANNOUNCE_TEXTS.targetcountdistance	= "%s (%%s) на |3-5(>%%s<) (%%d м)"
L.AUTO_ANNOUNCE_TEXTS.spell			= "%s"
L.AUTO_ANNOUNCE_TEXTS.incoming		= "%s входящий дебафф"
L.AUTO_ANNOUNCE_TEXTS.incomingcount	= "%s входящий дебафф (%%s)"
L.AUTO_ANNOUNCE_TEXTS.ends			= "%s заканчивается"
L.AUTO_ANNOUNCE_TEXTS.endtarget		= "%s заканчивается: >%%s<"
L.AUTO_ANNOUNCE_TEXTS.fades			= "%s спадает"
L.AUTO_ANNOUNCE_TEXTS.addsleft		= "Осталось %s: %%d"
L.AUTO_ANNOUNCE_TEXTS.cast			= "Применение заклинания %s: %.1f сек"
L.AUTO_ANNOUNCE_TEXTS.soon			= "Скоро %s"
L.AUTO_ANNOUNCE_TEXTS.sooncount		= "Скоро %s (%%s)"
L.AUTO_ANNOUNCE_TEXTS.countdown		= "%s через %%ds"
L.AUTO_ANNOUNCE_TEXTS.prewarn		= "%s через %s"
L.AUTO_ANNOUNCE_TEXTS.bait			= "Скоро %s - байти"
L.AUTO_ANNOUNCE_TEXTS.stage			= "Фаза %s"
L.AUTO_ANNOUNCE_TEXTS.prestage		= "Скоро фаза %s"
L.AUTO_ANNOUNCE_TEXTS.count			= "%s (%%s)"
L.AUTO_ANNOUNCE_TEXTS.stack			= "%s на |3-5(>%%s<) (%%d)"
L.AUTO_ANNOUNCE_TEXTS.moveto		= "%s - бегите к >%%s<"
L.AUTO_ANNOUNCE_OPTIONS.you				= "Объявлять когда $spell:%s на тебе"
L.AUTO_ANNOUNCE_OPTIONS.target			= "Объявлять цели заклинания $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.targetdistance	= "Объявлять цели заклинания $spell:%s (с расстоянием)"
L.AUTO_ANNOUNCE_OPTIONS.targetNF		= "Объявлять цели заклинания $spell:%s (игнорирует глобальные фильтры целей)"
L.AUTO_ANNOUNCE_OPTIONS.targetsource	= "Объявлять цели заклинания $spell:%s (с источником)"
L.AUTO_ANNOUNCE_OPTIONS.targetcount		= "Объявлять цели заклинания $spell:%s (со счётчиком)"
L.AUTO_ANNOUNCE_OPTIONS.targetcountdistance	= "Объявлять цели заклинания $spell:%s (со счётчиком и расстоянием)"
L.AUTO_ANNOUNCE_OPTIONS.spell			= "Предупреждение для $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.incoming		= "Объявлять, когда $spell:%s получает отрицательные эффекты"
L.AUTO_ANNOUNCE_OPTIONS.incomingcount	= "Объявлять (со счётчиком), когда $spell:%s получает отрицательные эффекты"
L.AUTO_ANNOUNCE_OPTIONS.ends			= "Предупреждать об окончании $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.endtarget		= "Предупреждать об окончании $spell:%s (цель)"
L.AUTO_ANNOUNCE_OPTIONS.fades			= "Предупреждать о спадении $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.addsleft			= "Объявлять сколько осталось $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.cast			= "Предупреждать о применении заклинания $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.soon			= prewarnOption
L.AUTO_ANNOUNCE_OPTIONS.sooncount		= prewarnOption
L.AUTO_ANNOUNCE_OPTIONS.countdow		= "Спамить заранее отсчёт до заклинания $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.prewarn			= prewarnOption
L.AUTO_ANNOUNCE_OPTIONS.bait			= "Предупреждать заранее (чтобы байтить) для $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.stage			= "Объявлять фазу %s"
L.AUTO_ANNOUNCE_OPTIONS.stagechange		= "Объявлять смены фаз"
L.AUTO_ANNOUNCE_OPTIONS.prestage		= "Предупреждать заранее о фазе %s"
L.AUTO_ANNOUNCE_OPTIONS.count			= "Предупреждение для $spell:%s (со счётчиком)"
L.AUTO_ANNOUNCE_OPTIONS.stack			= "Объявлять количество стаков $spell:%s"
L.AUTO_ANNOUNCE_OPTIONS.moveto			= "Объявлять, когда нужно переместиться к кому-то или куда-то для $spell:%s"
L.AUTO_SPEC_WARN_TEXTS.spell			= "%s!"
L.AUTO_SPEC_WARN_TEXTS.ends				= "%s заканчивается"
L.AUTO_SPEC_WARN_TEXTS.fades			= "%s спадает"
L.AUTO_SPEC_WARN_TEXTS.soon				= "Скоро %s"
L.AUTO_SPEC_WARN_TEXTS.sooncount		= "Скоро %s (%%s)"
L.AUTO_SPEC_WARN_TEXTS.bait				= "Скоро %s - байти"
L.AUTO_SPEC_WARN_TEXTS.prewarn			= "%s через %s"
L.AUTO_SPEC_WARN_TEXTS.dispel			= "%s на |3-5(>%%s<) - рассейте заклинание"
L.AUTO_SPEC_WARN_TEXTS.interrupt		= "%s - прервите >%%s<!"
L.AUTO_SPEC_WARN_TEXTS.interruptcount	= "%s - прервите >%%s<! (%%d)"
L.AUTO_SPEC_WARN_TEXTS.you				= "%s на Вас"
L.AUTO_SPEC_WARN_TEXTS.youcount			= "%s (%%s) на Вас"
L.AUTO_SPEC_WARN_TEXTS.youpos			= "%s (Позиция: %%s) на Вас"
L.AUTO_SPEC_WARN_TEXTS.youposcount		= "%s (%%s) (Позиция: %%s) на Вас"
L.AUTO_SPEC_WARN_TEXTS.soakpos			= "%s (Позиция погл.: %%s)"
L.AUTO_SPEC_WARN_TEXTS.target			= "%s на |3-5(>%%s<)"
L.AUTO_SPEC_WARN_TEXTS.targetcount		= "%s (%%s) на >%%s< "
L.AUTO_SPEC_WARN_TEXTS.defensive		= "%s - защититесь"
L.AUTO_SPEC_WARN_TEXTS.taunt			= "%s на >%%s< - затаунти"
L.AUTO_SPEC_WARN_TEXTS.close			= "%s на |3-5(>%%s<) около Вас"
L.AUTO_SPEC_WARN_TEXTS.move				= "%s - отбегите"
L.AUTO_SPEC_WARN_TEXTS.keepmove			= "%s - продолжайте двигаться"
L.AUTO_SPEC_WARN_TEXTS.stopmove			= "%s - остановитесь"
L.AUTO_SPEC_WARN_TEXTS.dodge			= "%s - избегайте"
L.AUTO_SPEC_WARN_TEXTS.dodgecount		= "%s (%%s) - избегайте"
L.AUTO_SPEC_WARN_TEXTS.dodgeloc			= "%s - избегайте от %%s"
L.AUTO_SPEC_WARN_TEXTS.moveaway			= "%s - отбегите от остальных"
L.AUTO_SPEC_WARN_TEXTS.moveawaycount	= "%s (%%s) - отбегите от остальных"
L.AUTO_SPEC_WARN_TEXTS.moveto			= "%s - бегите к >%%s<"
L.AUTO_SPEC_WARN_TEXTS.soak				= "%s - перекройте"
L.AUTO_SPEC_WARN_TEXTS.soakcount		= "%s - перекройте %%s"
L.AUTO_SPEC_WARN_TEXTS.jump				= "%s - подпрыгните"
L.AUTO_SPEC_WARN_TEXTS.run				= "%s - убегайте"
L.AUTO_SPEC_WARN_TEXTS.runcount 		= "%s - убегайте (%%s)"
L.AUTO_SPEC_WARN_TEXTS.cast				= "%s - прекратите чтение заклинаний"
L.AUTO_SPEC_WARN_TEXTS.lookaway			= "%s на %%s - отвернитесь"
L.AUTO_SPEC_WARN_TEXTS.reflect			= "%s на |3-5(>%%s<) - прекратите атаку"
L.AUTO_SPEC_WARN_TEXTS.count			= "%s! (%%s)"
L.AUTO_SPEC_WARN_TEXTS.stack			= "На Вас %%d стаков от %s"
L.AUTO_SPEC_WARN_TEXTS.switch			= "%s - переключитесь"
L.AUTO_SPEC_WARN_TEXTS.switchcount		= "%s - переключитесь (%%s)"
L.AUTO_SPEC_WARN_TEXTS.gtfo				= "Под вами %%s - выбегите"
L.AUTO_SPEC_WARN_TEXTS.adds				= "Прибыли адды - смените цель"
L.AUTO_SPEC_WARN_TEXTS.addscount		= "Прибыли адды - смените цель (%%s)"
L.AUTO_SPEC_WARN_TEXTS.addscustom		= "Прибыли адды - %%s"
L.AUTO_SPEC_WARN_TEXTS.targetchange		= "Смена цели - переключитесь на %%s"
L.AUTO_TIMER_TEXTS.target			= "%s: >%%s<"
L.AUTO_TIMER_TEXTS.targetcount		= "%s (%%2$s): %%1$s"
L.AUTO_TIMER_TEXTS.cast			= "%s"
L.AUTO_TIMER_TEXTS.castshort		= "%s "--if short timers enabled, cast and next are same timer text, this is a conflict. the space resolves it
L.AUTO_TIMER_TEXTS.castcount		= "%s (%%s)"
L.AUTO_TIMER_TEXTS.castcountshort	= "%s (%%s) "--Resolve short timer conflict with next timers
L.AUTO_TIMER_TEXTS.castsource		= "%s: %%s"
L.AUTO_TIMER_TEXTS.castsourceshort	= "%s: %%s "--Resolve short timer conflict with next timers
L.AUTO_TIMER_TEXTS.active			= "%s заканчивается" --Buff/Debuff/event on boss
L.AUTO_TIMER_TEXTS.fades			= "%s спадает" --Buff/Debuff on players
L.AUTO_TIMER_TEXTS.ai				= "%s ИИ"
L.AUTO_TIMER_TEXTS.cd				= "Восст. %s"
L.AUTO_TIMER_TEXTS.cdshort			= "~%s"
L.AUTO_TIMER_TEXTS.cdcount			= "Восст. %s (%%s)"
L.AUTO_TIMER_TEXTS.cdcountshort		= "~%s (%%s)"
L.AUTO_TIMER_TEXTS.cdsource			= "Восст. %s: >%%s<"
L.AUTO_TIMER_TEXTS.cdsourceshort	= "~%s: >%%s<"
L.AUTO_TIMER_TEXTS.cdspecial		= "Восст. спецспособности"
L.AUTO_TIMER_TEXTS.cdspecialshort	= "~Восст. спецспособности"
L.AUTO_TIMER_TEXTS.var				= "%s"
L.AUTO_TIMER_TEXTS.varcount			= "%s (%%s)"
L.AUTO_TIMER_TEXTS.varsource		= "%s: >%%s<"
L.AUTO_TIMER_TEXTS.varspecial		= "Спецспособность"
L.AUTO_TIMER_TEXTS.varcombo			= "%%1$s + %%2$s"
L.AUTO_TIMER_TEXTS.next			= "След. %s"
L.AUTO_TIMER_TEXTS.nextshort		= "%s"
L.AUTO_TIMER_TEXTS.nextcount		= "След. %s (%%s)"
L.AUTO_TIMER_TEXTS.nextcountshort	= "%s (%%s)"
L.AUTO_TIMER_TEXTS.nextsource		= "След. %s: >%%s<"
L.AUTO_TIMER_TEXTS.nextsourceshort	= "%s: %%s"
L.AUTO_TIMER_TEXTS.nextspecial		= "След. спецспособности"
L.AUTO_TIMER_TEXTS.nextspecialshort	= "Спецспособность"
L.AUTO_TIMER_TEXTS.achievement		= "%s"
L.AUTO_TIMER_TEXTS.stage			= "След. фаза"
L.AUTO_TIMER_TEXTS.stageshort		= "Фаза"
L.AUTO_TIMER_TEXTS.adds				= "Прибытие аддов"
L.AUTO_TIMER_TEXTS.addsshort		= "Адды"
L.AUTO_TIMER_TEXTS.addscustom		= "Прибытие аддов (%%s)"
L.AUTO_TIMER_TEXTS.addscustomshort	= "Адды (%%s)"
L.AUTO_TIMER_TEXTS.roleplay			= "Ролевая игра"
L.AUTO_ICONS_OPTION_TARGETS			= "Устанавливать метки на цели $spell:%s"
L.AUTO_ARROW_OPTION_TEXT			= "Показывать стрелку " .. L.DBM .. " к цели, на которой $spell:%s"
L.AUTO_YELL_OPTION_TEXT.shortyell	= "Кричать, когда на Вас $spell:%s"
L.AUTO_YELL_OPTION_TEXT.yell		= "Кричать (с именем игрока), когда на Вас $spell:%s"
L.AUTO_YELL_OPTION_TEXT.yellme		= "Кричать, когда на Вас $spell:%s"
L.AUTO_YELL_OPTION_TEXT.count		= "Кричать (со счетчиком), когда на Вас $spell:%s"
L.AUTO_YELL_OPTION_TEXT.fade		= "Кричать (с обратным отсчетом), когда $spell:%s спадает"
L.AUTO_YELL_OPTION_TEXT.shortfade	= "Кричать (с обратным отсчетом), когда $spell:%s спадает"
L.AUTO_YELL_OPTION_TEXT.iconfade	= "Кричать (с обратным отсчетом и меткой), когда $spell:%s спадает"
L.AUTO_YELL_OPTION_TEXT.position	= "Кричать (с позицией и именем игрока), когда на Вас $spell:%s"
L.AUTO_YELL_OPTION_TEXT.shortposition	= "Кричать (с позицией), когда на Вас $spell:%s"
L.AUTO_YELL_OPTION_TEXT.combo		= "Кричать (с пользовательским текстом), когда на Вас $spell:%s и в тоже время другие заклинания"
L.AUTO_YELL_OPTION_TEXT.repeatplayer	= "Кричать повторно (с именем игрока), когда на Вас $spell:%s"
L.AUTO_YELL_OPTION_TEXT.repeaticon	= "Кричать повторно (с меткой), когда на Вас $spell:%s"
L.SPEED_CLEAR_TIMER_TEXT			= "Лучшее прохождение"
L.TIMER_RESPAWN						= "Появление %s"
L.SCENARIO_STAGE					= "%d-й этап"
L.HARD_MODE							= "Сложный режим" -- 17220
local CL = DBM_COMMON_L

CL.NONE						= "Нет"
CL.RANDOM		 			= "Случайно"
CL.NEXT						= "След. %s"
CL.COOLDOWN					= "Восст. %s"
CL.UNKNOWN					= "неизвестно"
CL.LEFT						= "Налево"
CL.RIGHT					= "Направо"
CL.BOTH						= "Оба"
CL.BEHIND					= "Сзади"
CL.BACK						= "Назад"
CL.SIDE						= "Сторона"
CL.TOP						= "Верх"
CL.BOTTOM					= "Низ"
CL.MIDDLE					= "Середина"
CL.FRONT					= "Вперёд"
CL.EAST						= "Восток"
CL.WEST						= "Запад"
CL.NORTH					= "Север"
CL.SOUTH					= "Юг"
CL.INTERMISSION				= "Переходная фаза"--No blizz global for this, and will probably be used in most end tier fights with intermission stages
CL.ORB						= "Сфера"
CL.ORBS						= "Сферы"
CL.RING						= "Кольцо"
CL.RINGS					= "Кольца"
CL.CHEST					= "сундука"--As in Treasure 'Chest'. Not Chest as in body part.
CL.NO_DEBUFF				= "Нет %s"--For use in places like info frame where you put "Not Spellname"
CL.ALLY						= "Союзник"--Such as "Move to Ally"
CL.ALLIES					= "Союзники"--Such as "Move to Allies"
CL.ADD						= "Адд"--A fight Add as in "boss spawned extra adds"
CL.ADDS						= "Адды"
CL.ADDCOUNT					= "Адд %s"
CL.BIG_ADD					= "Большой адд"
CL.BOSS						= "Босс"
CL.EDGE						= "Край комнаты"
CL.FAR_AWAY					= "Далеко"
CL.ENEMIES					= "Противники"
CL.BREAK_LOS				= "Преграда"--По идее, так будет правильнее по смыслу и склонению. Но в идеале должно быть так: "Бегите за стену". Смысл, по идее, один и тот же.
CL.RESTORE_LOS				= "Maintain LOS"
CL.CLEAR					= "Очищен"
CL.SAFE						= "Безопасно"
CL.NOTSAFE					= "Не безопасно"
CL.SHIELD					= "Щит"
CL.PILLAR					= "Столп"
CL.SHELTER					= "Укрытие"
CL.INCOMING					= "Прибытие %s"
CL.BOSSTOGETHER				= "Боссы вместе"
CL.BOSSAPART				= "Боссы отдельно"
CL.TANKCOMBO				= "Танковое комбо"
CL.TANKCOMBOC				= "Танковое комбо (%s)"
CL.AOEDAMAGE				= "AoE урон"
CL.SEASONAL					= "Сезонный"
CL.GROUPSOAK				= "Групповое поглощение"
CL.GROUPSOAKS				= "Групповые поглощения"
CL.PIT						= "Лунка"
CL.BOMB						= "Бомба"
CL.BOMBS					= "Бомбы"
CL.MINDCONTROL				= "Контроль над разумом"

end
local L = DBM_CORE_L

local returnKey = {
	__index = function(_, k)
		return k
	end
}

local defaultCatLocalization = {
	__index = setmetatable({
		timer				= L.OPTION_CATEGORY_TIMERS,
		announce			= L.OPTION_CATEGORY_WARNINGS,
		announceother		= L.OPTION_CATEGORY_WARNINGS_OTHER,
		announcepersonal	= L.OPTION_CATEGORY_WARNINGS_YOU,
		announcerole		= L.OPTION_CATEGORY_WARNINGS_ROLE,
		specialannounce		= L.OPTION_CATEGORY_SPECWARNINGS,
		sound				= L.OPTION_CATEGORY_SOUNDS,
		yell				= L.OPTION_CATEGORY_YELLS,
		icon				= L.OPTION_CATEGORY_ICONS,
		nameplate			= L.OPTION_CATEGORY_NAMEPLATES,
		misc				= MISCELLANEOUS
	}, returnKey)
}

local defaultTimerLocalization = {
	__index = setmetatable({
		timer_berserk = L.GENERIC_TIMER_BERSERK,
		timer_combat = L.GENERIC_TIMER_COMBAT
	}, returnKey)
}

local defaultAnnounceLocalization = {
	__index = setmetatable({
		warning_berserk = L.GENERIC_WARNING_BERSERK
	}, returnKey)
}

local defaultOptionLocalization = {
	__index = setmetatable({
		timer_berserk = L.OPTION_TIMER_BERSERK,
		timer_combat = L.OPTION_TIMER_COMBAT,
		RemoveWeaponOnMindControl = L.OPTION_MC_WEAPONS,
		EqUneqTimer = L.OPTION_MC_PREPARE,
		HealthFrame = L.OPTION_HEALTH_FRAME -- Old mod health frame localization
	}, returnKey)
}

local defaultMiscLocalization = {
	__index = {}
}

local modLocalizationPrototype = {}

function modLocalizationPrototype:SetGeneralLocalization(t)
	for i, v in pairs(t) do
		self.general[i] = v
	end
end

function modLocalizationPrototype:SetWarningLocalization(t)
	for i, v in pairs(t) do
		self.warnings[i] = v
	end
end

function modLocalizationPrototype:SetTimerLocalization(t)
	for i, v in pairs(t) do
		self.timers[i] = v
	end
end

function modLocalizationPrototype:SetOptionLocalization(t)
	for i, v in pairs(t) do
		self.options[i] = v
	end
end

function modLocalizationPrototype:SetOptionCatLocalization(t)
	for i, v in pairs(t) do
		self.cats[i] = v
	end
end

function modLocalizationPrototype:SetMiscLocalization(t)
	for i, v in pairs(t) do
		self.miscStrings[i] = v
	end
end

local modLocalizations = {}

function DBM:CreateModLocalization(name)
	name = tostring(name)
	local obj = {
		general = setmetatable({}, returnKey),
		warnings = setmetatable({}, defaultAnnounceLocalization),
		options = setmetatable({}, defaultOptionLocalization),
		timers = setmetatable({}, defaultTimerLocalization),
		miscStrings = setmetatable({}, defaultMiscLocalization),
		cats = setmetatable({}, defaultCatLocalization),
	}
	setmetatable(obj, {
		__index = modLocalizationPrototype
	})
	modLocalizations[name] = obj
	return obj
end

function DBM:GetModLocalization(name)
	name = tostring(name)
	return modLocalizations[name] or self:CreateModLocalization(name)
end

local function dungeon(...)
local _, private = ...
local Dungeon = {}
DBM.Dungeon = Dungeon

local counterparts = {}

function Dungeon.RegisterKey(mod, baseID, challengeID)
	counterparts[baseID] = mod.id
	counterparts[mod.id] = baseID
	mod.challengeID = challengeID
end

function private.MatchesDungeonMode(mod)
	local otherID = counterparts[mod.id]
	if not otherID or mod.inCombat then return true end
	local other = DBM:GetModByName(otherID)
	if other and other.inCombat then return false end
	local id = mod.challengeID or other.challengeID
	local active = DBM:ChallengeID(mod, id) == id and mod:IsKeystone()
	return active == (mod.challengeID ~= nil)
end

function Dungeon.Open(timer, duration, delay, ...)
	if duration > delay then
		timer:Start(duration - delay, ...)
	end
end

function Dungeon.Below(unit, creature, fraction)
	if DBM:GetUnitCreatureId(unit) ~= creature then return false end
	local maximum = UnitHealthMax(unit)
	return maximum > 0 and UnitHealth(unit) <= maximum * fraction
end

function Dungeon.Trash(mod, spells, ...)
	mod.isTrashMod = true
	mod:RegisterEvents("UNIT_DIED", "PLAYER_REGEN_ENABLED", ...)
	local timers = {}
	for _, row in ipairs(spells) do
		local spell, duration, creature, alternate = unpack(row)
		local timer = mod:NewCDTimer(duration, spell)
		timers[creature] = timers[creature] or {}
		timers[creature][spell] = timer
		if alternate then
			timers[alternate] = timers[alternate] or {}
			timers[alternate][spell] = timer
		end
	end

	function mod:UNIT_DIED(args)
		local bySpell = timers[args:GetDestCreatureID()]
		if bySpell then
			for _, timer in pairs(bySpell) do timer:Stop(args.destGUID) end
		end
	end

	function mod:PLAYER_REGEN_ENABLED()
		self:Stop()
	end

	function mod:TrashTimer(sourceGUID, spellId)
		if not self.Options.Enabled then return end
		local bySpell = timers[DBM:GetCIDFromGUID(sourceGUID)]
		return bySpell and bySpell[spellId]
	end

	function mod:TrashCast(args, skipTimer, duration)
		local timer = self:TrashTimer(args.sourceGUID, args.spellId)
		if not timer then return false end
		if not skipTimer then timer:Start(duration, args.sourceGUID) end
		return true
	end
end

function Dungeon.Interrupt(mod, args, warning)
	if mod:CheckInterruptFilter(args.sourceGUID, false, true) then
		warning:Show(args.sourceName)
		warning:Play("kickcast")
		return true
	end
end

end
dungeon("BigWigs", DBM)
