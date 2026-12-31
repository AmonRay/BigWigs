-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-VoA", kind = "RAID",
  name = ru and "Склеп Аркавона" or "Vault of Archavon",
  mapId = {533},
  zone = ru and {"Склеп Аркавона"} or {"Vault of Archavon"},
  subTabs = ru and {} or {},
  zonesEN = {"Vault of Archavon"}, zonesRU = {"Склеп Аркавона"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Archavon")

L:SetGeneralLocalization({
	name = "Archavon the Stone Watcher"
})

L:SetWarningLocalization({
	WarningGrab	= "Archavon grabbed >%s<"
})

L:SetTimerLocalization({
	ArchavonEnrage	= "Archavon berserk"
})

L:SetOptionLocalization({
	WarningGrab		= "Announce grab targets"
})

L:SetMiscLocalization({
	TankSwitch		= "%%s lunges for (%S+)!",
})

L = DBM:GetModLocalization("Emalon")

L:SetGeneralLocalization({
	name = "Emalon the Storm Watcher"
})

L:SetTimerLocalization({
	timerMobOvercharge	= "Overcharge explosion",
	EmalonEnrage		= "Emalon berserk"
})

L:SetOptionLocalization({
	timerMobOvercharge	= "Show timer for Overcharged mob (stacking debuff)"
})

L = DBM:GetModLocalization("Koralon")

L:SetGeneralLocalization({
	name = "Koralon the Flame Watcher"
})

L:SetTimerLocalization({
	KoralonEnrage	= "Koralon berserk"
})

L = DBM:GetModLocalization("Toravon")

L:SetGeneralLocalization({
	name = "Toravon the Ice Watcher"
})

L:SetTimerLocalization({
	ToravonEnrage	= "Toravon berserk"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Archavon")

L:SetGeneralLocalization({
	name = "Аркавон Страж Камня"
})

L:SetWarningLocalization({
	WarningGrab		= "Аркавон хватает |3-1(>%s<)"
})

L:SetTimerLocalization({
	ArchavonEnrage	= "Берсерк Аркавона"
})

L:SetOptionLocalization({
	WarningGrab		= "Объявлять о захвате цели"
})

L:SetMiscLocalization({
	TankSwitch		= "%%s бросается к (%S+)!"
})

L = DBM:GetModLocalization("Emalon")

L:SetGeneralLocalization({
	name = "Эмалон Страж Бури"
})

L:SetTimerLocalization({
	timerMobOvercharge	= "Взрыв в результате перегрузки",
	EmalonEnrage		= "Берсерк Эмалона"
})

L:SetOptionLocalization({
	timerMobOvercharge	= "Отсчет времени для моба с Перегрузкой (стакающего дебафф)"
})

L = DBM:GetModLocalization("Koralon")

L:SetGeneralLocalization({
	name = "Коралон Страж Огня"
})

L:SetTimerLocalization({
	KoralonEnrage	= "Берсерк Коралона"
})

L = DBM:GetModLocalization("Toravon")

L:SetGeneralLocalization({
	name = "Торавон Страж Льда"
})

L:SetTimerLocalization({
	ToravonEnrage	= "Берсерк Торавона"
})
end
loadModule(pack.modId, pack.private)
end

-- Archavon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Archavon", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(31125)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 58663 60880",
	"SPELL_CAST_SUCCESS 58963 60895",
	"SPELL_AURA_APPLIED 58678 58941",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnShards			= mod:NewTargetAnnounce(58678, 2)
local warnGrab				= mod:NewAnnounce("WarningGrab", 4, 53041)
local warnLeap				= mod:NewSpellAnnounce(60894, 3)
local warnStomp				= mod:NewSpellAnnounce(60880, 3)
local warnStompSoon			= mod:NewPreWarnAnnounce(60880, 5, 2)

local timerNextStomp		= mod:NewNextTimer(45, 60880, nil, nil, nil, 2)
local timerShards			= mod:NewTargetTimer(4, 58678, nil, nil, nil, 3)
local timerArchavonEnrage	= mod:NewBerserkTimer(300, nil, "ArchavonEnrage")

function mod:OnCombatStart(delay)
	timerArchavonEnrage:Start()
	timerNextStomp:Start(-delay)
	warnStompSoon:Schedule(40-delay)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(58663, 60880) then
		warnStomp:Show()
		timerNextStomp:Start()
		warnStompSoon:Schedule(40)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(58963, 60895) then
		warnLeap:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(58678, 58941) then
		warnShards:Show(args.destName)
		timerShards:Start(args.destName)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
	if msg and msg:match(L.TankSwitch) or msg:find(L.TankSwitch) then
		warnGrab:Show(DBM:GetUnitFullName(target))
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Emalon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Emalon", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(33993)
mod:SetUsedIcons(8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 64216 65279",
	"SPELL_HEAL 64218",
	"SPELL_AURA_APPLIED 64217",
	"SPELL_AURA_REMOVED 64217"
)

local warnOverCharge		= mod:NewSpellAnnounce(64218, 4)

local specWarnNova			= mod:NewSpecialWarningRun(65279, nil, nil, nil, 4, 2)

local timerNova				= mod:NewCastTimer(65279, nil, nil, nil, 2)
local timerNovaCD			= mod:NewCDTimer(40, 65279, nil, nil, nil, 2)
local timerOvercharge		= mod:NewNextTimer(45, 64218, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerMobOvercharge	= mod:NewTimer(20, "timerMobOvercharge", 64217, nil, nil, 5, DBM_COMMON_L.DAMAGE_ICON)

local timerEmalonEnrage		= mod:NewBerserkTimer(360, nil, "EmalonEnrage")

mod:AddRangeFrameOption("10")
mod:AddSetIconOption("SetIconOnOvercharge", 64218, true, true)

local function ResetRange(self)
	if self.Options.RangeFrame then
		DBM.RangeCheck:DisableBossMode()
	end
end

function mod:OnCombatStart(delay)
	timerOvercharge:Start(-delay)
	timerNovaCD:Start(20-delay)
	timerEmalonEnrage:Start(-delay)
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
	if args.spellId == 64216 or args.spellId == 65279 then
		timerNova:Start()
		timerNovaCD:Start()
		specWarnNova:Show()
		if self.Options.RangeFrame then

		end
	end
end

function mod:SPELL_HEAL(_, _, _, destGUID, _, _, spellId)
	if spellId == 64218 then
		warnOverCharge:Show()
		timerOvercharge:Start()
		if self.Options.SetIconOnOvercharge then
			self:ScanForMobs(destGUID, 2, 8, 1, 0.2, 10, "SetIconOnOvercharge")
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 64217 then
		timerMobOvercharge:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 64217 then
		timerMobOvercharge:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Koralon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Koralon", addon)
local L = mod:GetLocalizedStrings()

local CL = DBM_COMMON_L
mod:SetRevision("20261219000000")
mod:SetCreatureID(35013)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 67328 66665 66725 68161",
	"SPELL_AURA_APPLIED 66684 67332 66721",
	"SPELL_AURA_APPLIED_DOSE 66721"
)

local warnBreath      = mod:NewSpellAnnounce(66665, 3)
local warnMeteor      = mod:NewSpellAnnounce(66725, 3)
local warnMeteorSoon  = mod:NewPreWarnAnnounce(66725, 5, 2)
local warnBurningFury = mod:NewStackAnnounce(66721, 2, nil, "Tank|Healer")

local specWarnCinder = mod:NewSpecialWarningMove(66684, nil, nil, nil, 1, 2)

local timerNextMeteor      = mod:NewNextTimer(47, 66725, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerNextBurningFury = mod:NewNextTimer(20, 66721, nil, nil, nil, 5, nil, CL.HEALER_ICON)
local timerBreath          = mod:NewBuffActiveTimer(4.5, 66665, nil, nil, nil, 2)
local timerBreathCD        = mod:NewCDTimer(45, 66665, nil, nil, nil, 2)

local timerKoralonEnrage = mod:NewBerserkTimer(300, nil, "KoralonEnrage")

function mod:OnCombatStart(delay)
	timerKoralonEnrage:Start(-delay)
	timerNextMeteor:Start(-delay)
	timerBreathCD:Start(12 - delay)
	warnMeteorSoon:Schedule(42 - delay)
	timerNextBurningFury:Start()
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(67328, 66665) then
		warnBreath:Show()
		timerBreath:Start()
		timerBreathCD:Start()
	elseif args:IsSpellID(66725, 68161) then
		warnMeteor:Show()
		timerNextMeteor:Start()
		warnMeteorSoon:Schedule(42)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsPlayer() and args:IsSpellID(66684, 67332) then
		specWarnCinder:Show()
		specWarnCinder:Play("runaway")
	elseif args.spellId == 66721 then
		warnBurningFury:Show(args.destName, args.amount or 1)
		timerNextBurningFury:Start()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Toravon.lua
do
local function loadModule(...)
local addon = ...
local mod = DBM:NewMod("Toravon", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(38433)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 72096 72034 72095 72091",
	"SPELL_CAST_SUCCESS 72104 72090",
	"SPELL_AURA_APPLIED 72098 72004",
	"SPELL_AURA_APPLIED_DOSE 72098 72004"
)

local warnFreezingGround	= mod:NewSpellAnnounce(72090, 1)
local warnWhiteout			= mod:NewSpellAnnounce(72034, 2)
local warnOrb				= mod:NewSpellAnnounce(72091, 3)
local warnFrostbite			= mod:NewStackAnnounce(72004, 2, nil, "Tank|Healer")

local timerNextFrostbite	= mod:NewNextTimer(5, 72004, nil, "Tank", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerFrostbite		= mod:NewTargetTimer(20, 72004, nil, "Tank|Healer", nil, 5)
local timerWhiteout			= mod:NewNextTimer(38, 72034, nil, nil, nil, 2)
local timerNextOrb			= mod:NewNextTimer(32, 72091, nil, nil, nil, 1)

function mod:OnCombatStart(delay)
	timerNextOrb:Start(13-delay)
	timerWhiteout:Start(25-delay)

end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(72096, 72034) then
		warnWhiteout:Show()
		timerWhiteout:Start()
	elseif args:IsSpellID(72095, 72091) then
		warnOrb:Show()
		timerNextOrb:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(72104, 72090) then
		warnFreezingGround:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(72098, 72004) then
		warnFrostbite:Show(args.destName, args.amount or 1)
		timerNextFrostbite:Start()
		timerFrostbite:Start(args.destName)
	end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end
