-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Magtheridon", kind = "RAID",
  name = ru and "Магтеридон" or "Magtheridon",
  mapId = {866},
  zone = ru and {"Логово Магтеридона"} or {"Magtheridon's Lair"},
  subTabs = ru and {} or {},
  zonesEN = {"Magtheridon's Lair"}, zonesRU = {"Логово Магтеридона"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Magtheridon")

L:SetGeneralLocalization({
	name = "Magtheridon"
})

L:SetTimerLocalization({
	TimerGates = "Demonic gates",
	Pull = "Boss activation"
})

L:SetWarningLocalization({
	WarnGatesSoon = "Demonic gates soon"
})

L:SetOptionLocalization({
	TimerGates = "Show time until demonic gates open",
	WarnGatesSoon = "Warn 5 seconds before demonic gates open",
	Pull = "Show timer for Boss activation"
})

L:SetMiscLocalization({
	YellPullAcolytes = "begins to weaken",
	YellPullShort = "is nearly free of his bonds",
	YellPhase2 = "I will not be taken so easily! Let the walls of this prison tremble... and fall!",
	YellHandfail = "My Seal of Magtheridon exploded!",
	YellPhase1 = "I... am... free!",
	Heroic = "Heroic",
	Normal = "Normal",
	Quake = "Quake"
})

L:SetOptionLocalization({AnnounceSeal = "Report your seal explosion to the raid"})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Magtheridon")

L:SetGeneralLocalization{
	name 					= "Магтеридон"
}

L:SetTimerLocalization{
	TimerGates = "Демонические врата",
	Pull 					= "Активация босса"
}

L:SetWarningLocalization({
	WarnGatesSoon = "Скоро демонические врата"
})

L:SetOptionLocalization{
	TimerGates = "Отсчёт до открытия демонических врат",
	WarnGatesSoon = "Предупреждать за 5 секунд до открытия демонических врат",
	Pull 					= "Отсчет времени до активации босса"
}

L:SetMiscLocalization{
	YellPullAcolytes 		= "начинает ослабевать!",
	YellPullShort 			= "удалось почти освободиться от пут!",
	YellPhase2 				= "Меня так просто не возьмешь! Пусть стены темницы содрогнутся... и падут!",
	YellHand				= "Печать Магтеридона на мне!",
	YellHandfail			= "Я взорвал Печать Магтеридона!",
	YellPhase1				= "Я... свободен!",
	Heroic					= "Героический режим",
	Normal					= "Обычный режим",
	Quake					= "Сотрясение",
	General					= "Общее"
}

L:SetOptionLocalization({AnnounceSeal = "Сообщать в рейд о взрыве вашей печати"})
end
loadModule(pack.modId, pack.private)
end

-- Magtheridon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Magtheridon", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261221000000")
mod:SetCreatureID(17257)

mod:RegisterCombat("combat_yell", L.YellPhase1)

mod:RegisterEvents("CHAT_MSG_MONSTER_EMOTE")
mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 305158 305159 305160 305165 305134 30616",
	"SPELL_CAST_SUCCESS 30572 305166 305158 305159 305160 305165",
	"UNIT_SPELLCAST_SUCCEEDED",
	"SPELL_AURA_APPLIED 305131 305132 305135 44032 30168",
	"SPELL_AURA_REFRESH 305135",
	"SPELL_AURA_REMOVED 305135 30168",
	"UNIT_HEALTH",
	"SPELL_DAMAGE 305133"
)

mod:AddBoolOption("AnnounceSeal", false)
mod:AddInfoFrameOption(44032, true)
DBM.MindControl:Register(mod, 305139)

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local timerNovaNormalCD         = mod:NewCDTimer(60, 30616, nil, nil, nil, 3)
local timerQuakeCD				= mod:NewCDTimer(50, 30572, nil, nil, nil, 3)
local timerDebris				= mod:NewCastTimer(16, 36449)

local warnNovaNormal			= mod:NewSoonAnnounce(30616, 4)
local warnQuake					= mod:NewSpellAnnounce(30572, 3)
local warnDebris				= mod:NewSpellAnnounce(36449, 3)

local specWarnNovaNormal 		= mod:NewSpecialWarningSpell(30616, nil, nil, nil, 1, 2)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local timerGates = mod:NewTimer(80, "TimerGates", 305158, nil, nil, 3)
local timerHandOfMagtCD			= mod:NewCDTimer(15, 305131, nil, nil, nil, 3)
local timerDevastatingStrikeCD	= mod:NewCDTimer(15, 305134, nil, "Tank|Healer", nil, 1)
local timerShatteredArmor		= mod:NewTargetTimer(30, 305135, nil, "Tank|Healer", nil, 1)

local warnGatesSoon = mod:NewAnnounce("WarnGatesSoon", 3, 305158)
local warnHandOfMagt        	= mod:NewTargetAnnounce(305131, 1)
local warnDevastatingStrike 	= mod:NewSpellAnnounce(305134, 3, nil, "Tank|Healer")

local gateWarnings = {
	[305158] = mod:NewSpecialWarningSpell(305158, nil, nil, nil, 1, 2),
	[305159] = mod:NewSpecialWarningSpell(305159, nil, nil, nil, 1, 2),
	[305160] = mod:NewSpecialWarningSpell(305160, nil, nil, nil, 1, 2)
}
local specWarnHandOfMagt        = mod:NewSpecialWarningSpell(305131, nil, nil, nil, 1, 2)
local specWarnDevastatingStrike = mod:NewSpecialWarningYou(305134, "Tank", nil, nil, nil, 1, 2)

local berserkTimer				= mod:NewBerserkTimer(600)
local timerPull   				= mod:NewTimer(9, "Pull", 305131, nil, nil, 6)

local warnPhase3Soon			= mod:NewPrePhaseAnnounce(3)
local warnPhase3				= mod:NewPhaseAnnounce(3)

local MgDebuff = DBM:GetSpellInfoNew(44032)
local shortPullOnly = (GetRealmName() or ""):lower():find("x5", 1, true)

local function setGates(remaining)
	timerGates:Stop()
	warnGatesSoon:Cancel()
	if remaining and remaining > 0 then
		timerGates:Start(remaining)
		if remaining > 5 then warnGatesSoon:Schedule(remaining - 5) end
	end
end

local function finalPhase(self)
	if self:IsStage(3) then return end
	setGates()
	self:SetStage(3)
	warnPhase3:Show()
end

local function openGate(self, spellId, completed)
	if self:IsStage(3) or not self:AntiSpam(2, spellId) then return end
	gateWarnings[spellId]:Show()
	if not completed then
		timerHandOfMagtCD:DelayUntilCastEnds(2.4)
		timerDevastatingStrikeCD:DelayUntilCastEnds(2.4)
	end
	setGates(80)
end

local function suspend(timer)
	local remaining = timer:GetRemaining()
	if remaining > 0 then
		timer:Stop()
		return GetTime() + remaining
	end
end

local function resume(timer, due)
	if not due or timer:IsStarted() then return end
	local remaining = due - GetTime()
	if remaining <= 0 then remaining = remaining + 15 end
	if remaining > 0 then timer:Start(remaining) end
end

local lastQuake = 0
local elapsed, total
local fakeQuake = false

function mod:Nova()
	timerNovaNormalCD:Start()
	warnNovaNormal:Schedule(55)
	self:UnscheduleMethod("Nova")
	self:ScheduleMethod(60, "Nova")
end

function mod:ExtendNova(extendBy)
	elapsed, total = timerNovaNormalCD:GetTime()
	timerNovaNormalCD:Update(elapsed, total + extendBy)
	self:UnscheduleMethod("Nova")
	self:ScheduleMethod(total - elapsed + extendBy, "Nova")
	if total - elapsed > 5 then
		warnNovaNormal:Cancel()
		warnNovaNormal:Schedule(total - elapsed + extendBy - 5)
	end
end

function mod:Quake(timer)
	timerQuakeCD:Start(timer)
	self:UnscheduleMethod("Quake")
	self:ScheduleMethod(timer or 50, "Quake")
	if GetTime() - lastQuake > 10  then
		self:ExtendNova(7)
		lastQuake = GetTime()
	end
end

function mod:QuakeFakeDetection()
	if fakeQuake then
		fakeQuake = false
	else
		warnQuake:Show()
		self:Quake()
	end
end

function mod:ExtendQuake(extendBy)
	elapsed, total = timerQuakeCD:GetTime()
	timerQuakeCD:Update(elapsed, total + extendBy)
	self:UnscheduleMethod("Quake")
	self:ScheduleMethod(total - elapsed + extendBy, "Quake")
end

function mod:OnCombatStart(delay)
	timerPull:Stop()
	self.vb.warned_preP2 = false
	table.wipe(warnHandOfMagt.combinedtext)
	self.sealDue, self.strikeDue = nil, nil
	lastQuake = GetTime()
	DBM:FireCustomEvent("DBM_EncounterStart", 17257, "Magtheridon")
	self:SetStage(1)
	if delay < berserkTimer.timer then berserkTimer:Start(berserkTimer.timer - delay) end
	if self:IsHeroic() then
		setGates(80 - delay)
		if delay < 20 then timerHandOfMagtCD:Start(20 - delay) end
		if delay < 30 then timerDevastatingStrikeCD:Start(30 - delay) end
	elseif self:IsNormal() then
		fakeQuake = false
		self:Quake(30)
		self:Nova()
	end
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	if self:IsInCombat() then return end
	if msg:find(L.YellPullShort, 1, true) then
		timerPull:Restart()
	elseif not shortPullOnly and msg:find(L.YellPullAcolytes, 1, true) and not timerPull:IsStarted() then
		timerPull:Start(120)
	end
end

function mod:SPELL_CAST_START(args)
	if gateWarnings[args.spellId] then
		openGate(self, args.spellId)
	elseif args.spellId == 305165 then
		finalPhase(self)
	elseif args.spellId == 305134 then
		local target = self:GetBossTarget(17257)
		warnDevastatingStrike:Show(target)
		if target == UnitName("player") then specWarnDevastatingStrike:Show() end
		timerDevastatingStrikeCD:Start()
	elseif args.spellId == 30616 then
		specWarnNovaNormal:Show(args.sourceName)
		self:Nova()
	end
end

function mod:SPELL_DAMAGE(_, _, _, _, _, destFlags, spellId)
	if spellId == 305133 and bit.band(destFlags, COMBATLOG_OBJECT_AFFILIATION_MINE) ~= 0 and bit.band(destFlags, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 then
		if self.Options.AnnounceSeal and IsInRaid() then SendChatMessage(L.YellHandfail, "RAID") end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if gateWarnings[args.spellId] then
		openGate(self, args.spellId, true)
	elseif args.spellId == 305165 then
		finalPhase(self)
	elseif args:IsSpellID(305166) then
		timerHandOfMagtCD:Start()
	elseif args:IsSpellID(30572) then
		fakeQuake = true
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(305131, 305132) then
		if args.spellId == 305131 then warnHandOfMagt:CombinedShow(0.7, args.destName) end
		if args:IsPlayer() and self:AntiSpam(1, "seal") then specWarnHandOfMagt:Show() end
	elseif args.spellId == 30168 and args:GetDestCreatureID() == 17257 and self:IsHeroic() then
		self.sealDue = suspend(timerHandOfMagtCD)
		self.strikeDue = suspend(timerDevastatingStrikeCD)
	elseif args:IsSpellID(305135) then
		timerShatteredArmor:Start(args.destName)
	elseif args:IsSpellID(44032) then
		if self.Options.InfoFrame then
			DBM.InfoFrame:SetHeader(MgDebuff)
			DBM.InfoFrame:Show(16, "playerdebuffremaining", MgDebuff, 5)
		end
	end
end

function mod:SPELL_AURA_REFRESH(args)
	if args.spellId == 305135 then timerShatteredArmor:Start(args.destName) end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 305135 then
		timerShatteredArmor:Stop(args.destName)
	elseif args.spellId == 30168 and args:GetDestCreatureID() == 17257 and self:IsHeroic() then
		resume(timerHandOfMagtCD, self.sealDue)
		resume(timerDevastatingStrikeCD, self.strikeDue)
		self.sealDue, self.strikeDue = nil, nil
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName, ...)
	if self:GetUnitCreatureId(unit) == 17257 and spellName == GetSpellInfo(30572) then
		self:ScheduleMethod(0.1, "QuakeFakeDetection")
	end
end

function mod:UNIT_HEALTH(uId)
	if self:IsStage(3) then return end
	local cid = self:GetUnitCreatureId(uId)
	if cid ~= 17257 and cid ~= 74794 then return end
	local hp = DBM:GetBossHP(cid)
	if not hp then return end
	local threshold = self:IsHeroic() and 50 or 30
	if hp <= threshold then
		finalPhase(self)
	elseif not self.vb.warned_preP2 and hp <= threshold + 3 then
		self.vb.warned_preP2 = true
		warnPhase3Soon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellPhase2 then
		if self:IsNormal() then
			warnDebris:Show()
			timerDebris:Start()
			self:ExtendNova(13)
			self:ExtendQuake(13)
		elseif self:IsHeroic() then
			finalPhase(self)
		end
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 17257, "Magtheridon", wipe)
	self:UnscheduleMethod("Quake")
	self:UnscheduleMethod("Nova")
	setGates()
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end
end
loadModule(pack.modId, pack.private)
end
