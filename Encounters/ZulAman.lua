-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-ZulAman", kind = "RAID",
  name = ru and "Зул'Аман" or "Zul'Aman",
  mapId = {867},
  zone = ru and {"Зул'Аман"} or {"Zul'Aman"},
  subTabs = ru and {} or {},
  zonesEN = {"Zul'Aman"}, zonesRU = {"Зул'Аман"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Nalorakk")

L:SetGeneralLocalization({
	name = "Nalorakk"
})

L:SetWarningLocalization({
	WarnBear		= "Bear Form",
	WarnBearSoon	= "Bear Form in 5 sec",
	WarnNormal		= "Normal Form",
	WarnNormalSoon	= "Normal Form in 5 sec"
})

L:SetTimerLocalization({
	TimerBear		= "Bear Form",
	TimerNormal		= "Normal Form"
})

L:SetOptionLocalization({
	WarnBear		= "Show warning for Bear form",
	WarnBearSoon	= "Show pre-warning for Bear form",
	WarnNormal		= "Show warning for Normal form",
	WarnNormalSoon	= "Show pre-warning for Normal form",
	TimerBear		= "Show timer for Bear form",
	TimerNormal		= "Show timer for Normal form"
})

L:SetMiscLocalization({
	YellBear 	= "You call on da beast, you gonna get more dan you bargain for!",
	YellNormal	= "Make way for Nalorakk!"
})

L = DBM:GetModLocalization("Akilzon")

L:SetGeneralLocalization({
	name = "Akil'zon"
})

L = DBM:GetModLocalization("Janalai")

L:SetGeneralLocalization({
	name = "Jan'alai"
})

L:SetMiscLocalization({
	YellBomb	= "I burn ya now!",
	YellAdds	= "Where ma hatcha? Get to work on dem eggs!"
})

L = DBM:GetModLocalization("Halazzi")

L:SetGeneralLocalization({
	name = "Halazzi"
})

L:SetWarningLocalization({
	WarnSpirit	= "Spirit Phase",
	WarnNormal	= "Normal Phase"
})

L:SetOptionLocalization({
	WarnSpirit	= "Show warning for Spirit phase",
	WarnNormal	= "Show warning for Normal phase"
})

L:SetMiscLocalization({
	YellSpirit	= "I fight wit' untamed spirit....",
	YellNormal	= "Spirit, come back to me!"
})

L = DBM:GetModLocalization("Malacrass")

L:SetGeneralLocalization({
	name = "Hex Lord Malacrass"
})

L:SetMiscLocalization({
	YellPull	= "Da shadow gonna fall on you...."
})

L = DBM:GetModLocalization("ZulJin")

L:SetGeneralLocalization({
	name = "Zul'jin"
})

L:SetMiscLocalization({
	YellPhase2	= "Got me some new tricks... like me brudda bear....",
	YellPhase3	= "Dere be no hidin' from da eagle!",
	YellPhase4	= "Let me introduce you to me new bruddas: fang and claw!",
	YellPhase5	= "Ya don' have to look to da sky to see da dragonhawk!"
})

L = DBM:GetModLocalization("Nalorakk")

L:SetWarningLocalization({
	WarnTroll = "Troll form",
	WarnTrollSoon = "Troll form in 5 seconds"
})

L:SetTimerLocalization({
	TimerTroll = "Troll form"
})

L:SetOptionLocalization({
	WarnTroll = "Show warning for Troll form",
	WarnTrollSoon = "Show warning for Troll form in 5 seconds",
	TimerTroll = "Show timer for Troll form"
})

L:SetMiscLocalization({
	YellTroll = "Make way for Nalorakk!",
	YellPullNal = "You be dead soon enough!"
})

L = DBM:GetModLocalization("Akilzon")

L:SetWarningLocalization({
	WarnWind = "%s is airborne!"
})

L:SetOptionLocalization({
	SetIconOnElectricStorm = "Mark Electrical Storm targets",
	SayOnElectricStorm = "Announce Electrical Storm in say",
	WarnWind = "Show warning for target is airborne!"
})

L:SetMiscLocalization({
	YellPullAKil = "I be da predator! You da prey..."
})

L = DBM:GetModLocalization("Janalai")

L:SetTimerLocalization({
	Hatchers = "Hatchers",
	Bombs = "Bombs",
	Explosion = "Explosion!"
})

L:SetOptionLocalization({
	Hatchers = "Show timer for Hatchers",
	Bombs = "Show timer for Bombs",
	Explosion = "Show timer for Explosion!"
})

L:SetMiscLocalization({
	YellBombs = "I burn ya now!",
	YellHatcher = "Where ma hatcha? Get to work on dem eggs!",
	YellHatchAll = "I show you strength... in numbers!",
	YellPullJan = "Spirits of da wind be your doom!"
})

L = DBM:GetModLocalization("Malacrass")

L:SetTimerLocalization({
	TimerSpecial = "Special ability: %s"
})

L:SetWarningLocalization({
	WarnSiphon = "Malacrass steals abilities from %s",
	SpecWarnMelee = "%s - move away!",
	SpecWarnMove = "%s - move away!"
})

L:SetOptionLocalization({
	TimerSpecial = "Show timer for the next stolen ability",
	SpecWarnMelee = "Show warning for target - move away!",
	SpecWarnMove = "Show warning for target - move away!",
	WarnSiphon = "Show warning for Malacrass steals abilities from target"
})

L:SetMiscLocalization({
	YellPullMal = "Da shadow gonna fall on you..."
})

L = DBM:GetModLocalization("ZulJin")

L:SetMiscLocalization({
	Bear = "bear",
	Hawk = "eagle",
	Lynx = "lynx",
	Dragon = "dragonhawk",
	YellBearZul = "Got me some new tricks... like me brudda bear!",
	YellLynx = "Let me introduce you to me new bruddas: fang and claw!",
	YellPullZul = "Nobody badduh dan me!"
})

L:SetWarningLocalization({
	WarnJump = "Bleed on >%s<!",
	WarnNextPhaseSoon = "%s form soon",
	WarnFlamePillar = "Pillar of Fire on >%s<!"
})

L:SetOptionLocalization({
	WarnJump = "Show warning for Bleed on >target<!",
	WarnNextPhaseSoon = "Show warning before a form change",
	WarnFlamePillar = "Show warning for Pillar of Fire on >target<!"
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

L = DBM:GetModLocalization("Nalorakk")

L:SetGeneralLocalization({
	name = "Налоракк"
})

L:SetWarningLocalization({
	WarnBear      = "Форма медведя",
	WarnBearSoon  = "Форма медведя через 5 секунд",
	WarnTroll     = "Форма тролля",
	WarnTrollSoon = "Форма тролля через 5 секунд",
})

L:SetTimerLocalization({
	TimerBear  = "Форма медведя",
	TimerTroll = "Форма тролля",
})

L:SetOptionLocalization({
	WarnBear      = "Предупреждение при форме медведя",
	WarnBearSoon  = "Предупреждать заранее о следующей форме медведя",
	WarnTroll     = "Предупреждение при форме тролля",
	WarnTrollSoon = "Предупреждать заранее о следующей форме тролля",
	TimerBear     = "Отсчет времени до следующей формы медведя",
	TimerTroll    = "Отсчет времени до следующей формы тролля"

})

L:SetMiscLocalization({
	YellBear    = "Хотели разбудить во мне зверя? Вам это удалось.",
	YellTroll   = "C дороги!",
	YellPullNal = "Очень скоро вы умрете!"
})

L = DBM:GetModLocalization("Akilzon")

L:SetGeneralLocalization({
	name = "Акил'зон"
})

L:SetWarningLocalization {
	WarnWind = "%s УЛЕТЕЛ!"
}

L:SetOptionLocalization {
	SetIconOnElectricStorm = "Отмечать на ком Электрическая буря",
	SayOnElectricStorm = "Говорить в чат на ком Электрическая буря",
	WarnWind = DBML.AUTO_ANNOUNCE_OPTIONS.spell:format(43621)
}

L:SetMiscLocalization {
	SayStorm = "Электрическая буря на мне!",
	YellPullAKil = "Я – охотник! Вы – добыча!"
}

L = DBM:GetModLocalization("Janalai")

L:SetGeneralLocalization({
	name = "Джан'алай"
})
L:SetTimerLocalization {
	Hatchers = "Смотрители кладки",
	Bombs = "Бомбы",
	Explosion = "Взрыв!"
}

L:SetOptionLocalization {
	Hatchers = "Отсчет времени до прихода смотрителей",
	Bombs = "Отсчет времени до начала установки бомб",
	Explosion = "Отсчет времени до взрыва"
}
L:SetMiscLocalization({
	YellBombs   = "Щас я вас сожгу!",
	YellHatcher = "Эй, хранители! Займитесь яйцами!",
	YellHatchAll = "Я покажу вам... что такое численное превосходство!",
	YellPullJan = "Духи ветра станут вашей погибелью!"
})

L = DBM:GetModLocalization("Halazzi")

L:SetGeneralLocalization({
	name = "Халаззи"
})

L:SetWarningLocalization({
	WarnSpirit = "Призывает дух",
	WarnNormal = "Дух исчезает"
})

L:SetOptionLocalization({
	WarnSpirit = "Показывать предупреждение для призрачной фазы",
	WarnNormal = "Показывать предупреждение для обычной фазы"
})

L:SetMiscLocalization({
	YellSpirit = "Сейчас я тебя располосую!",
	YellNormal = "Дух мой, вернись ко мне!"
})

L = DBM:GetModLocalization("Malacrass")

L:SetGeneralLocalization({
	name = "Малакрасс"
})

L:SetTimerLocalization {
	TimerSpecial = "Спец. способность %s"
}

L:SetWarningLocalization {
	WarnSiphon = "Малакрасс крадёт способности у %s",
	SpecWarnMelee = "%s отойдите!",
	SpecWarnMove = "%s отойдите!"
}

L:SetOptionLocalization {
	TimerSpecial = "Отсчитывать время до применения украденной способности",
	SpecWarnMelee = "Предупреждать об опасных способностях в ближнем бою",
	SpecWarnMove = "Предупреждать, если нужно выйти из опасной зоны",
	WarnSiphon = DBML.AUTO_ANNOUNCE_OPTIONS.spell:format(43501, GetSpellInfo(43501))

}

L:SetMiscLocalization({
	YellPullMal = "Тьма поглотит вас!"
})

L = DBM:GetModLocalization("ZulJin")

L:SetGeneralLocalization({
	name = "Зул'джин"
})

L:SetMiscLocalization({
	Bear          = "медведя",
	Hawk          = "орла",
	Lynx          = "рыси",
	Dragon        = "дракондора",
	YellBearZul   = "Сейчас-сейчас. Выучил вот пару новых фокусов... вместе с братишкой-медведем.",
	YellLynx      = "Знакомьтесь, мои новые братишки: клык и коготь!",
	FrostPresence = "Власть льда",
	DriudBearForm = "Облик лютого медведя",
	YellPhase2    = "Несколько новых трюков от брата медведя!",
	YellPhase3    = "Вам никуда не спрятаться от орла!",
	YellPhase4    = "Познакомьтесь с моими новыми братьями: клык и коготь!",
	YellPhase5    = "Не нужно смотреть в небо, чтобы увидеть дракондора!",
	YellPullZul   =
	"У нас вечно хотят что-то отнять. Теперь мы вернем себе все. Любой, кто встанет у нас на пути, захлебнется в собственной крови! Империя Амани возрождается...ради мщения. И начнем мы...с вас!"
})
L:SetWarningLocalization {
	WarnThrow = "Кровотечение на >%s<!",
	WarnJump = "Кровотечение на >%s<!",
	WarnNextPhaseSoon = "Скоро облик %s",
	WarnFlamePillar = "Столб огня на >%s<!"
}

L:SetOptionLocalization {
	WarnThrow = "Анонсировать цели кровотечения на фазе тролля",
	WarnJump = "Анонсировать цели кровотечения на фазе рыси",
	WarnNextPhaseSoon = "Предупреждать о скорой смене облика",
	WarnFlamePillar = "Объявлять цель Столба огня"
}
end
loadModule(pack.modId, pack.private)
end

-- Akil'zon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Akilzon", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")
mod:SetCreatureID(23574)

mod:SetUsedIcons(1)

mod:RegisterCombat("yell", L.YellPullAKil)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 43622",
	"SPELL_CAST_SUCCESS 43621",
	"SPELL_AURA_APPLIED 43648 44008",
	"SPELL_AURA_APPLIED_DOSE 44008",
	"SPELL_AURA_REMOVED 43648"
)

local warnStorm          = mod:NewTargetNoFilterAnnounce(43648, 4)
local warnStormSoon      = mod:NewPreWarnAnnounce(43648, 10, 3)
local warnWind           = mod:NewAnnounce("WarnWind", 4, 43621)

local specWarnDisrupt    = mod:NewSpecialWarningRun(43622, nil, nil, nil, 1, 2)
local specWarnStorm      = mod:NewSpecialWarningSpell(43648, nil, nil, nil, 2, 2)

local timerNextDisrupt   = mod:NewCDTimer(15, 43622)
local timerStorm         = mod:NewCastTimer(8, 43648, nil, nil, nil, 2, nil, DBM_COMMON_L.HEALER_ICON)
local timerStormCD       = mod:NewCDTimer(60, 43648, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)
local sayOnElectricStorm = mod:NewYellMe(43648)

local berserkTimer       = mod:NewBerserkTimer(480)

mod:AddRangeFrameOption(12, 44008)
mod:AddSetIconOption("SetIconOnElectricStorm", 43648, true, false, { 1 })

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23574, "Akil'zon")
	warnStormSoon:Schedule(50 - delay)
	timerStormCD:Start(-delay)
	berserkTimer:Start(-delay)
	timerNextDisrupt:Start(10 - delay)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(12)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23574, "Akil'zon", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(43622) then
		timerNextDisrupt:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(43648) then
		warnStorm:Show(args.destName)
		specWarnStorm:Show()
		specWarnStorm:Play("specialsoon")
		timerStorm:Start()
		timerNextDisrupt:DelayUntilCastEnds(13)
		warnStormSoon:Schedule(50)
		timerStormCD:Start()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
		if self.Options.SetIconOnElectricStorm then
			self:SetIcon(args.destName, 1)
		end
		if args:IsPlayer() then
			sayOnElectricStorm:Yell()
		end
	elseif args:IsSpellID(44008) and args:IsPlayer() then
		specWarnDisrupt:Show()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(43648) then
		timerStorm:Stop()
		if self.Options.SetIconOnElectricStorm then
			self:RemoveIcon(args.destName)
		end
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(12)
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(43621) then
		warnWind:Show(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Nalorakk.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Nalorakk", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")

mod:SetCreatureID(23576)
mod:RegisterCombat("yell", L.YellPullNal)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 42389 42402 42398 42397 42395",
	"SPELL_AURA_APPLIED 42389",
	"CHAT_MSG_MONSTER_YELL"
)

local warnBear           = mod:NewAnnounce("WarnBear", 4, 39414)
local warnBearSoon       = mod:NewAnnounce("WarnBearSoon", 3, 39414)
local warnTroll          = mod:NewAnnounce("WarnTroll", 4, 39414)
local warnTrollSoon      = mod:NewAnnounce("WarnTrollSoon", 3, 39414)
local warnSilence        = mod:NewSpellAnnounce(42398, 3)

local timerNextBearForm  = mod:NewTimer(45, "TimerBear", 9634, nil, nil, 6)
local timerNextTrollForm = mod:NewTimer(30, "TimerTroll", 26297, nil, nil, 6)
local timerNextSilence   = mod:NewCDTimer(20, 42398)
local timerFleshCD       = mod:NewCDTimer("v10-11", 42397, nil, "Tank|Healer", nil, 5)
local timerSlashCD       = mod:NewCDTimer("v17-18", 42395, nil, "Tank|Healer", nil, 5)
local timerSurgeCD       = mod:NewCDTimer("v19-20", 42402)
local timerMangleCD      = mod:NewCDTimer(30, 42389, nil, "Tank|Healer", nil, 5)
local timerMangle        = mod:NewTargetTimer(60, 42389)

local berserkTimer       = mod:NewBerserkTimer(600)

local function startTrollForm(self, delay)
	self.vb.surgeCount = 0
	self.vb.mangleCount = 0
	timerMangleCD:Start(5 - delay)
	timerSurgeCD:Start(-delay)
	timerNextBearForm:Start(-delay)
	warnBearSoon:Schedule(40 - delay)
end

local function resetBearCasts(self)
	self.vb.roarCount = 0
	self.vb.fleshCount = 0
	self.vb.slashCount = 0
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23576, "Nalorakk")
	resetBearCasts(self)
	startTrollForm(self, delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23576, "Nalorakk", wipe)
end

local function nextCast(self, counter, limit, timer)
	self.vb[counter] = self.vb[counter] + 1
	if self.vb[counter] < limit then
		timer:Start()
	else
		timer:Stop()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(42398) then
		warnSilence:Show()
		nextCast(self, "roarCount", 2, timerNextSilence)
	elseif args:IsSpellID(42397) then
		nextCast(self, "fleshCount", 3, timerFleshCD)
	elseif args:IsSpellID(42395) then
		nextCast(self, "slashCount", 2, timerSlashCD)
	elseif args:IsSpellID(42389) then
		nextCast(self, "mangleCount", 2, timerMangleCD)
	elseif args:IsSpellID(42402) then
		nextCast(self, "surgeCount", 2, timerSurgeCD)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(42389) then
		timerMangle:Start(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.YellBear, 1, true) then
		resetBearCasts(self)
		timerSurgeCD:Stop()
		timerMangleCD:Stop()
		timerNextBearForm:Cancel()
		warnBearSoon:Cancel()
		warnBear:Show()
		timerNextSilence:Start(1)
		timerFleshCD:Start(2)
		timerSlashCD:Start(6)
		timerNextTrollForm:Start()
		warnTrollSoon:Schedule(25)
	elseif msg:find(L.YellTroll, 1, true) then
		timerNextTrollForm:Cancel()
		warnTrollSoon:Cancel()
		timerNextSilence:Stop()
		timerFleshCD:Stop()
		timerSlashCD:Stop()
		warnTroll:Show()
		startTrollForm(self, 0)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Jan'alai.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Janalai", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")

mod:SetCreatureID(23578)
mod:RegisterCombat("yell", L.YellPullJan)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 43140",
	"CHAT_MSG_MONSTER_YELL"
)

local timerHatchers   = mod:NewTimer("v10-13", "Hatchers", 26297)
local timerBombs      = mod:NewTimer("v39-53", "Bombs", 42630)
local timerExplosion  = mod:NewTimer(11, "Explosion", 42630)
local timerNextBreath = mod:NewCDTimer("v8-16", 43140)
local berserkTimer    = mod:NewBerserkTimer(360)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23578, "Jan'alai")
	timerHatchers:Start(-delay)
	timerBombs:Start(-delay)
	timerNextBreath:Start(-delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23578, "Jan'alai", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(43140) then
		timerNextBreath:Start("v11-12")
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellBombs then
		timerNextBreath:Stop()
		timerExplosion:Start()
		timerBombs:Start("v32-43")
	elseif msg == L.YellHatcher then
		timerHatchers:Start(159)
	elseif msg == L.YellHatchAll then
		timerHatchers:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Halazzi.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Halazzi", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")
mod:SetCreatureID(23577)
mod:RegisterCombat("combat", 23577)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 43302",
	"SPELL_AURA_APPLIED 43139 43142 43303",
	"CHAT_MSG_MONSTER_YELL"
)

local _, class = UnitClass("player")
local warnSpirit          = mod:NewAnnounce("WarnSpirit", 3, 43142)
local warnNormal          = mod:NewAnnounce("WarnNormal", 3, 43142)
local specWarnFrenzy      = mod:NewSpecialWarningDispel(43139, "RemoveEnrage")
local specWarnDispelShock = mod:NewSpecialWarningDispel(43303, class == "PRIEST" or class == "PALADIN")
local specWarnTotem       = mod:NewSpecialWarningSwitch(43302, "Dps", nil, nil, 1, 2)
local timerTotemCD        = mod:NewCDTimer(16, 43302)
local timerFrenzyCD       = mod:NewCDTimer(17, 43139, nil, "Tank|RemoveEnrage")
local berserkTimer        = mod:NewBerserkTimer(300)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23577, "Halazzi")
	self.vb.spirit = false
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23577, "Halazzi", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(43302) then
		specWarnTotem:Show()
		specWarnTotem:Play("attacktotem")
		if self.vb.spirit then
			timerTotemCD:Start()
		end
	end
end

local function startSpirit(self)
	if self.vb.spirit then return end
	self.vb.spirit = true
	timerFrenzyCD:Stop()
	warnSpirit:Show()
	timerTotemCD:Start(6)
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(43142) then
		startSpirit(self)
	elseif args:IsSpellID(43139) then
		timerFrenzyCD:Stop()
		specWarnFrenzy:Show(args.destName)
	elseif args:IsSpellID(43303) then
		specWarnDispelShock:Show(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellSpirit then
		startSpirit(self)
	elseif msg == L.YellNormal then
		self.vb.spirit = false
		timerTotemCD:Stop()
		warnNormal:Show()
		timerFrenzyCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Malacrass.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Malacrass", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")

mod:SetCreatureID(24239)
mod:RegisterCombat("yell", L.YellPullMal)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 43442 43548 43451 43431",
	"SPELL_CAST_SUCCESS 43383 43429",
	"SPELL_AURA_APPLIED 43501 44131 43439 43429 43440 305658 43421",
	"SPELL_AURA_REMOVED 43383 43501",
	"SPELL_SUMMON 43436"
)

DBM.MindControl:Register(mod, 43550)
local warnHeal1		= mod:NewCastAnnounce(43548, 3)
local warnHeal2		= mod:NewCastAnnounce(43451, 3)
local warnHeal3		= mod:NewCastAnnounce(43431, 3)
local warnHeal4		= mod:NewTargetNoFilterAnnounce(43421, 3)

local isDecurser = select(2, UnitClass("player")) == "DRUID" or select(2, UnitClass("player")) == "MAGE"

local specWarnHeal1	= mod:NewSpecialWarningInterrupt(43548, "HasInterrupt", nil, nil, 1, 2)
local specWarnHeal2	= mod:NewSpecialWarningInterrupt(43451, "HasInterrupt", nil, nil, 1, 2)
local specWarnHeal3	= mod:NewSpecialWarningInterrupt(43431, "HasInterrupt", nil, nil, 1, 2)
local specWarnHeal4	= mod:NewSpecialWarningDispel(43421, "MagicDispeller", nil, nil, 1, 2)

local timerBolts      = mod:NewCDTimer(40, 43383)
local timerBoltsCast  = mod:NewCastTimer(10, 43383)
local timerSpecial    = mod:NewTimer("v8-10", "TimerSpecial", 43501)
local specWarnDecurse = mod:NewSpecialWarningDispel(43439, isDecurser)
local specWarnMelee   = mod:NewSpecialWarning("SpecWarnMelee", "Melee")
local specWarnMove    = mod:NewSpecialWarning("SpecWarnMove")
local specWarnTotem		= mod:NewSpecialWarningSwitch(43436, "Dps", nil, nil, 1, 2)
local warnSiphon      = mod:NewAnnounce("WarnSiphon", 4, 43501)
local timerSiphon	= mod:NewTargetTimer(30, 43501, nil, nil, nil, 6)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 24239, "Hex Lord Malacrass")
	self.vb.draining = false
	timerBolts:Start(20 - delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 24239, "Hex Lord Malacrass", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(43442) then
		specWarnMelee:Show(args.spellName)
	elseif args:IsSpellID(43548) then
		if self.Options.SpecWarn43548interrupt and self:CheckInterruptFilter(args.sourceGUID, false, true) then
			specWarnHeal1:Show(args.sourceName)
			specWarnHeal1:Play("kickcast")
		else
			warnHeal1:Show()
		end
	elseif args:IsSpellID(43451) then
		if self.Options.SpecWarn43451interrupt and self:CheckInterruptFilter(args.sourceGUID, false, true) then
			specWarnHeal2:Show(args.sourceName)
			specWarnHeal2:Play("kickcast")
		else
			warnHeal2:Show()
		end
	elseif args:IsSpellID(43431) then
		if self.Options.SpecWarn43431interrupt and self:CheckInterruptFilter(args.sourceGUID, false, true) then
			specWarnHeal3:Show(args.sourceName)
			specWarnHeal3:Play("kickcast")
		else
			warnHeal3:Show()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(43383) then
		timerSpecial:Cancel()
		timerBoltsCast:Start()
		timerBolts:Start(self.vb.draining and "v40-53" or 40)
	elseif args:IsSpellID(43429) and self.Options.SpecWarnMelee and self:AntiSpam(3, "move") then
		specWarnMelee:Show(args.spellName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(43501) then
		local unit = DBM:GetRaidUnitId(args.destName)
		local class = unit and UnitClass(unit) or args.destName
		if not timerBolts:IsStarted() then
			timerBolts:Start(self.vb.draining and "v30-43" or 30)
		end
		warnSiphon:Show(args.destName)
		timerSpecial:Cancel()
		timerSpecial:Start(class)
		timerSpecial:Schedule(9, class)
		timerSpecial:Schedule(18, class)
		timerSiphon:Start(args.destName)
	elseif args:IsSpellID(44131) then
		self.vb.draining = true
	elseif args:IsSpellID(43439) then
		specWarnDecurse:Show(args.destName)
	elseif args:IsSpellID(43429, 43440, 305658) then
		if args:IsPlayer() and self:AntiSpam(3, "move") then
			specWarnMove:Show(args.spellName)
		end
	elseif args:IsSpellID(43421) and not args:IsDestTypePlayer() then
		if self:CheckInterruptFilter(args.sourceGUID, false, true) then
			specWarnHeal4:Show(args.destName)
			specWarnHeal4:Play("dispelboss")
		else
			warnHeal4:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(43383) then
		timerBoltsCast:Stop()
	elseif args:IsSpellID(43501) then
		timerSiphon:Stop(args.destName)
	end
end

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(43436) then
		specWarnTotem:Show()
		specWarnTotem:Play("attacktotem")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Zul'jin.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("ZulJin", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")
mod:SetCreatureID(23863)

mod:SetZone()
mod:RegisterCombat("yell", L.YellPullZul)

mod:RegisterEventsInCombat(
	"UNIT_SPELLCAST_SUCCEEDED",
	"SPELL_CAST_SUCCESS 17207 43093 43095 43215 43213",
	"SPELL_AURA_APPLIED 43093 43150 43153",
	"SPELL_AURA_REFRESH 43153",
	"SPELL_DAMAGE 43217",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_HEALTH"
)

local warnPhase         = mod:NewPhaseChangeAnnounce(2, nil, nil, nil, nil, nil, 2)
local warnNextPhaseSoon = mod:NewAnnounce("WarnNextPhaseSoon", 2, 42594)
local berserkTimer      = mod:NewBerserkTimer(600)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local timerWhirlwind = mod:NewCDTimer("v16-19", 17207)
local timerThrow     = mod:NewCDTimer(10, 43093)
local warnThrow      = mod:NewTargetNoFilterAnnounce(43093, 3, nil, "Tank|Healer")

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local timerParalyzeCD  = mod:NewCDTimer(20, 43095, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
local warnParalyze     = mod:NewSpellAnnounce(43095, 4)
local warnParalyzeSoon = mod:NewPreWarnAnnounce(43095, 5, 3)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(4))
local timerClaw = mod:NewCDTimer("v23-25", 43150)
local timerJump = mod:NewCDTimer("v20-25", 43153)
local warnClaw  = mod:NewTargetNoFilterAnnounce(43150, 3, nil, "Healer")
local warnJump  = mod:NewAnnounce("WarnJump", 4, 43153)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(5))
local timerFlameWhirl     = mod:NewCDTimer(12, 43213)
local timerBreath         = mod:NewCDTimer(10, 43215)
local warnFlamePillar     = mod:NewAnnounce("WarnFlamePillar", 4, 43216)
local specWarnFlamePillar = mod:NewSpecialWarningRun(43216, nil, nil, 3, 2)
local specWarnFire        = mod:NewSpecialWarningGTFO(43217)

mod:AddSetIconOption("ThrowIcon", 43093, true, 0, {7})

local forms = {L.Bear, L.Hawk, L.Lynx, L.Dragon}
local voices = {"ptwo", "pthree", "pfour", "pfive"}
local formSpells = {
	[GetSpellInfo(42594)] = 2,
	[GetSpellInfo(42606)] = 3,
	[GetSpellInfo(42607)] = 4,
	[GetSpellInfo(42608)] = 5
}
local pillarSpell = GetSpellInfo(43216)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23863, "Zul'jin")
	self:SetStage(1)
	self.vb.warnedStage = 0
	timerWhirlwind:Start(7 - delay)
	timerThrow:Start(18 - delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23863, "Zul'jin", wipe)
end

local function startParalyze(duration)
	warnParalyzeSoon:Cancel()
	timerParalyzeCD:Start(duration)
	warnParalyzeSoon:Schedule(duration - 5)
end

local function changeForm(self, stage, offset)
	local previous = self:GetStage()
	if stage <= previous then return end
	if previous == 1 then
		timerWhirlwind:Stop()
		timerThrow:Stop()
	elseif previous == 2 then
		warnParalyzeSoon:Cancel()
		timerParalyzeCD:Stop()
	elseif previous == 4 then
		timerClaw:Stop()
		timerJump:Stop()
	end
	self:SetStage(stage)
	warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(stage))
	warnPhase:Play(voices[stage - 1])
	if stage == 2 then
		startParalyze(12 - offset)
	elseif stage == 4 then
		timerClaw:Start(10 - offset)
		timerJump:Start(19 - offset)
	elseif stage == 5 then
		timerFlameWhirl:Start(9 - offset)
		timerBreath:Start(20 - offset)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.YellPhase2, 1, true) or msg == L.YellBearZul then
		changeForm(self, 2, 0)
	elseif msg:find(L.YellPhase3, 1, true) then
		changeForm(self, 3, 0)
	elseif msg:find(L.YellPhase4, 1, true) or msg == L.YellLynx then
		changeForm(self, 4, 0)
	elseif msg:find(L.YellPhase5, 1, true) then
		changeForm(self, 5, 0)
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	local stage = formSpells[spellName]
	if not stage and spellName ~= pillarSpell then return end
	if self:GetUnitCreatureId(unit) ~= 23863 then return end
	if stage then
		changeForm(self, stage, (stage == 2 or stage == 4) and 6 or 5)
	elseif self:GetStage(5) and self:AntiSpam(2, "pillar") then
		self:BossUnitTargetScanner(unit, "PillarTarget", 1)
	end
end

function mod:PillarTarget(name, target)
	warnFlamePillar:Show(name)
	if UnitIsUnit(target, "player") or (self:IsMelee("player") and self:IsMelee(target)) then
		specWarnFlamePillar:Show()
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
	if spellId == 43217 and destGUID == UnitGUID("player") and self:AntiSpam(3, "fire") then
		specWarnFire:Show(spellName)
	end
end

local function lynxRush(self, args)
	if not self:GetStage(4) then return end
	if self:AntiSpam(5, "jump") then
		timerJump:Start()
	end
	if args:IsDestTypePlayer() then
		warnJump:CombinedShow(1, args.destName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(43093) then
		warnThrow:Show(args.destName)
		if self.Options.ThrowIcon then
			self:SetIcon(args.destName, 7, 4)
		end
	elseif args:IsSpellID(43150) and self:GetStage(4) then
		if self:AntiSpam(10, "claw") then
			timerClaw:Start()
		end
		if args:IsDestTypePlayer() then
			warnClaw:Show(args.destName)
		end
	elseif args:IsSpellID(43153) then
		lynxRush(self, args)
	end
end

function mod:SPELL_AURA_REFRESH(args)
	if args:IsSpellID(43153) then
		lynxRush(self, args)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(17207) and self:GetStage(1) then
		timerWhirlwind:Start()
	elseif args:IsSpellID(43093) and self:GetStage(1) then
		timerThrow:Start()
	elseif args:IsSpellID(43095) and self:GetStage(2) then
		warnParalyze:Show()
		startParalyze(20)
	elseif args:IsSpellID(43215) and self:GetStage(5) then
		timerBreath:Start()
	elseif args:IsSpellID(43213) and self:GetStage(5) then
		timerFlameWhirl:Start()
	end
end

function mod:UNIT_HEALTH(unit)
	local stage = self:GetStage()
	if not forms[stage] or self.vb.warnedStage == stage or self:GetUnitCreatureId(unit) ~= 23863 then return end
	local hp = DBM:GetBossHPByUnitID(unit)
	if hp and hp > 0 and hp <= 101 - 20 * stage then
		self.vb.warnedStage = stage
		warnNextPhaseSoon:Show(forms[stage])
	end
end
end
loadModule(pack.modId, pack.private)
end
