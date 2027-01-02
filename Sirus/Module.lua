-- Encounter compatibility for DBM_For_Sirus. UI, options, bars and module
-- lifecycle are owned by BigWigs. No global DBM or DBT is installed.
local _, ns = ...
local C = ns.compat
local R = {
	packs={}, AddOns={}, mods={}, list={}, L={DBM="BigWigs"}, CL={}, Bars={}, GUID={},
	Options={FilterTankSpec=true, RaidWarningSound="Sound\\Interface\\RaidWarning.ogg"},
}
ns.core.Sirus = R
local M = {}
M.__index = M
R.Module = M

-- WorldStateFrame.lua in Reborn inserts a hidden flag before the text.
-- DBM 3.3.5 reads the text at index 3. Keep the shim local to imports.
function R.WorldStateInfo(index)
	if not GetWorldStateUIInfo then return end
	local kind, state, third, fourth = GetWorldStateUIInfo(index)
	if type(third)=="string" then return kind,state,third end
	if type(fourth)=="string" then return kind,state,fourth end
end
local function contains(x, ...)
	for i=1,select("#",...) do if x == select(i,...) then return true end end
	return false
end
R.contains = contains
function R:Pack(pack)
	pack.private, pack.modules = {}, {}
	self.packs[pack.modId] = pack
	self.AddOns[#self.AddOns+1] = pack
	return pack
end
function R:tIndexOf(tbl, item)
	for i,v in ipairs(tbl) do if v == item then return i end end
end
function R:NewMod(id, addon, tab)
	id = tostring(id)
	local pack = assert(self.packs[addon], tostring(addon))
	local key = id
	if self.mods[key] then key = addon.."/"..id end
	local zone = pack.mapId[tab or 1] or pack.mapId[1]
	local boss = BigWigs:NewBoss(key, zone)
	local m = setmetatable({
		id=id, addon=pack, tab=tab, bw=boss, localization=self:GetModLocalization(id),
		Options={Enabled=true}, vb={}, timers={}, scheduled={}, combined={}, mobs={}, combatInfo={killMobs={}},
		events={}, combatEvents={}, shortEvents={}, pulls={}, ends={}, spam={}, keys={}, labels={}, roles={}, zones=pack.mapId,
	}, M)
	boss.sirus = m
	boss.displayName = m.localization.general.name
	if boss.displayName == "name" then boss.displayName = id end
	function boss:GetOptions() return m.keys end
	self.mods[key] = m
	self.list[#self.list+1] = m
	pack.modules[#pack.modules+1] = m
	if pack.kind ~= "RAID" then C.zoneTbl[zone] = "LittleWigs" end
	return m
end
function R:GetModByName(name) return self.mods[name] end
function M:GetLocalizedStrings()
	local l = self.localization
	l.miscStrings.name = self.bw.displayName
	return l.miscStrings
end
function M:Option(key, label, default, flag)
	if not self.labels[key] then
		self.labels[key] = label
		if type(default)=="string" then self.roles[key]=default end
		local data = {key}
		if default == false then data[#data+1] = "OFF" end
		if flag then data[#data+1] = flag end
		self.keys[#self.keys+1] = data
	end
	return key
end
function M:SetZone(...)
	if ... then
		self.zones = {...}
		self.bw.instanceId = self.zones[1]
	end
end
function M:SetCreatureID(...)
	self.creatureId = ...
	self.mobs = {...}
	self.numBoss = #self.mobs
	self.bw.enableMobs = self.mobs
end
function M:SetMainBossID(id) self.main = id end
function M:RegisterCombat(kind,...)
	self.combat = kind
	for i=1,select("#",...) do self.pulls[#self.pulls+1] = select(i,...) end
end
function M:RegisterKill(kind,...)
	if kind == "kill" then
		self.combatInfo.killMobs = {}
		for i=1,select("#",...) do self.combatInfo.killMobs[select(i,...)] = true end
	else
		self.ends[kind] = {...}
	end
end
function M:DisableBossDeathKill() self.noBossDeathKill = true end
function M:SetWipeTime(sec) self.wipeTime = sec end
function M:SetReCombatTime(sec) self.reCombat = sec end
function M:SetMinCombatTime(sec) self.minCombat = sec end
function M:IsInCombat() return self.inCombat end
function M:SetStage(n)
	local old = self.vb.phase or 0
	self.vb.phase = n == 0 and old+1 or n == 0.5 and old+0.5 or n
	self.vb.stageTotality = (self.vb.stageTotality or 0)+1
	self.bw:SetStage(self.vb.phase)
end
function M:GetStage(n, test, total)
	local p,t = self.vb.phase or 0,self.vb.stageTotality or 0
	if not n then return p,t end
	if total then p=t end
	if test == 1 then return p<n elseif test == 2 then return p>n elseif test == 3 then return p~=n end
	return p == n
end
function M:IsStage(n) return self.vb.phase == n end
function M:NextStage() self:SetStage(0) end
function M:AntiSpam(interval, key)
	local t = GetTime()
	key = key or 1
	if self.spam[key] and t-self.spam[key] < (interval or 2) then return false end
	self.spam[key] = t
	return true
end
function M:Schedule(delay, func, ...)
	local args, count = {...}, select("#",...)
	local handle
	handle = C.CTimerNewTimer(delay, function()
		self.scheduled[handle] = nil
		func(unpack(args,1,count))
	end)
	self.scheduled[handle] = {func=func,args=args}
	return handle
end
function M:Unschedule(func,...)
	for timer,task in pairs(self.scheduled) do
		if not func or task.func == func then
			local match = true
			for i=1,select("#",...) do if select(i,...) ~= task.args[i] then match=false break end end
			if match then timer:Cancel() self.scheduled[timer] = nil end
		end
	end
end
function M:ScheduleMethod(delay, name, ...) return self:Schedule(delay, self[name], self, ...) end
function M:UnscheduleMethod(name, ...) self:Unschedule(self[name], self, ...) end
function R:Schedule(delay, func, owner, ...) return owner:Schedule(delay,func,owner,...) end
function M:RegisterOnUpdateHandler(fn,interval)
	self.update, self.interval = fn, interval or 0
end
function R:GetCurrentInstanceDifficulty()
	local _,kind,index,label,size,heroic,dynamic = GetInstanceInfo()
	local key = "worldboss"
	if kind == "party" then
		key = (index == 3 or index == 8 or index == 23) and "mythic" or index == 2 and "heroic5" or "normal5"
	elseif kind == "raid" then
		local large = size == 25 or index == 4 or index == 6 or index == 2 and size ~= 10
		local heroicRaid = index == 5 or index == 6
			or (dynamic and (heroic == 1 or heroic == true))
		key = (heroicRaid and "heroic" or "normal")..((size == 20 or size == 40) and size or large and 25 or 10)
	end
	return key,label,index,size
end
function M:IsDifficulty(...) return contains(R:GetCurrentInstanceDifficulty(),...) end
function M:IsNormal() return self:IsDifficulty("normal5","normal10","normal20","normal25","normal40") end
function M:IsHeroic() return self:IsDifficulty("heroic5","heroic10","heroic25") end
function M:IsKeystone()
	if not self:IsDifficulty("mythic") then return false end
	if C_ChallengeMode and C_ChallengeMode.IsChallengeModeActive then
		return not not C_ChallengeMode.IsChallengeModeActive()
	end
	return true
end
function M:IsTrivial() return false end
function M:IsHealer() return select(2,C.Specialization.MySpecialization()) == "HEALER" end
function M:IsTank() return select(2,C.Specialization.MySpecialization()) == "TANK" end
function M:IsMelee() return select(3,C.Specialization.MySpecialization()) == "MELEE" end
function M:IsSpellCaster() return not self:IsMelee() end
local function roleFlags()
	local id,role,position=C.Specialization.MySpecialization()
	local flags=R.specs[id]
	if flags then return flags end
	if not id and role=="DAMAGER" then return end
	return {Tank=role=="TANK", Healer=role=="HEALER", Dps=role=="DAMAGER",
		Melee=position=="MELEE", Ranged=position=="RANGED", SpellCaster=position=="RANGED",
		RangedDps=position=="RANGED" and role=="DAMAGER", RemoveMagic=role=="HEALER"}
end
function M:AllowsRole(key)
	local rule=self.roles[key]
	if not rule or C.db.profile.roleFilter==false then return true end
	local flags=roleFlags()
	if not flags then return true end
	for flag in rule:gmatch("[^|]+") do
		if flags[flag] or flag:sub(1,1)=="-" and not flags[flag:sub(2)] then return true end
	end
	return false
end
function M:IsMagicDispeller()
	local flags=roleFlags()
	return flags and flags.MagicDispeller or false
end
function M:IsTanking(unit, boss) return (UnitThreatSituation(unit or "player",boss or "target") or 0) >= 2 end
function M:LatencyCheck() return true end
function M:CheckDispelFilter() return self:IsHealer() or self.bw:Dispeller("Magic") end
function M:CheckInterruptFilter(guid)
	local spell,ready = self.bw:Interrupter(guid)
	return spell and ready
end
function M:CheckNearby(name,range)
	local unit=R:GetRaidUnitId(name)
	if not unit then return false end
	local lo, hi = LibStub("LibRangeCheck-2.0"):GetRange(unit)
	return (hi or lo or 1000) <= (range or 10)
end
function M:GetIcon(name)
	local unit=R:GetRaidUnitId(name) or name
	if unit then return GetRaidTargetIndex(unit) end
end
local removeOptions={RemoveDI=true,RemoveHOP=true,RemoveImmunes=true,CancelBuff=true,RemoveHealthBuffs=true,RemoveHealthBuffsInP3=true}
local frameOptions={ShowFrame=true,FrameUpwards=true,FrameLocked=true,FrameClassColor=true}
function M:Setting(key,label,default,group)
	self.settings=self.settings or {}
	self.settings[key]={label=label,default=default,group=group}
	self.Options[key]=default
end
function M:AddBoolOption(key,default)
	if removeOptions[key] then
		self:Setting(key,self.localization.options[key],false,"aura")
	elseif frameOptions[key] and (self.id=="Kal" or self.id=="LichKing") then
		self:Setting(key,self.localization.options[key],default~=false,"frame")
	else
		self.Options[key]=default~=false
	end
end
function M:ApplySetting(key,value)
	self.Options[key]=value
	if key=="ShowFrame" and not value then self:DestroyFrame()
	elseif self.targetPanel then self:UpdateColors() end
end
function R:LoadSettings()
	for _,m in ipairs(self.list) do
		if m.settings and m.bw.db then
			local profile=m.bw.db.profile
			profile.sirusOptions=profile.sirusOptions or {}
			for key,rule in pairs(m.settings) do
				local value=profile.sirusOptions[key]
				if value==nil then value=rule.default end
				m:ApplySetting(key,value)
			end
		end
	end
end
C.RegisterMessage(R,"BigWigs_ProfileUpdate","LoadSettings")
function M:AddDropdownOption(key, _, default) self.Options[key] = default end
function M:AddSpeedClearOption(_, default) self:AddBoolOption("SpeedClearTimer", default) end
function M:AddRangeFrameOption(_,_,default) self:AddBoolOption("RangeFrame",default) end
function M:RemoveOption(key) self.Options[key] = nil end
-- Presentation metadata for DBM-specific windows is not used by BigWigs.
local function ignore() end
for _,name in ipairs({"SetRevision","SetMinSyncRevision","SetUsedIcons","SetModelID","SetModelScale","SetModelOffset",
	"SetDetectCombatInVehicle","SetBossHPInfoToHighest","SetBossHealthInfo","AddTimerLine","AddMiscLine","GroupSpells",
	"AddButton","AddArrowOption","AddInfoFrameOption","AddNamePlateOption","EnableWBEngageSync"}) do
	M[name] = ignore
end
R.Debug,R.SendVariableInfo = ignore,ignore
function R.Chat(...) if C.db.profile.announce then SendChatMessage(...) end end
local function panel()
	return {Show=ignore, Hide=ignore, Clear=ignore, AddBoss=ignore, RemoveBoss=ignore, Update=ignore, SetHeader=ignore,
		SetColumns=ignore, Register=ignore, Prepare=ignore, Disarm=ignore, ShowRunAway=ignore, ShowRunTo=ignore, IsShown=ignore}
end
R.Arrow,R.BossHealth,R.MindControl,R.InfoFrame,R.Nameplate = panel(),panel(),panel(),panel(),panel()
R.RangeCheck = {DisableBossMode=ignore}
function R.RangeCheck:Show(range)
	if type(range) == "number" then BigWigs:SendMessage("BigWigs_ShowProximity", R, range, false) end
end
function R.RangeCheck:Hide() BigWigs:SendMessage("BigWigs_HideProximity",R) end
function R:FireCustomEvent(event,...) BigWigs:SendMessage("BigWigs_SirusEvent",event,...) end
R.FireEvent = R.FireCustomEvent
function R:AddMsg(text) BigWigs:Print(text) end
function R:PlaySoundFile() BigWigs:SendMessage("BigWigs_Sound",nil,false,"alarm") end
R.PlaySound = R.PlaySoundFile
function R:strFromTime(t) return BigWigsAPI.SecondsToTime(t) end
function R:GetCurrentArea() return self.area end
function R:GetSpellInfo(id)
	local name,rank,icon,cast,lo,hi,old = GetSpellInfo(id)
	return name or C.GetSpellName(id), rank,icon,nil,nil,nil,type(old)=="number" and old~=id and old>100 and old or tonumber(cast) or 0,lo,hi
end
function R:GetSpellInfoNew(id) return GetSpellInfo(id) end
function R:GetCIDFromGUID(guid) return C.GetCreatureID(guid) or 0 end
function R:GetUnitCreatureId(unit) return self:GetCIDFromGUID(UnitGUID(unit)) end
function R:IsNonPlayableGUID(guid) return C.GetCreatureID(guid) ~= nil end
function R.GUID.IsCreature(guid) return R:IsNonPlayableGUID(guid) end
function R:GetUnitIdFromGUID(guid) return C.UnitTokenFromGUID(guid) end
M.GetCIDFromGUID,M.GetUnitCreatureId,M.GetUnitIdFromGUID = R.GetCIDFromGUID,R.GetUnitCreatureId,R.GetUnitIdFromGUID
function R:GetGroupMembers()
	local raid,i,size = IsInRaid(),0,math.max(1,GetNumGroupMembers())
	return function()
		i=i+1
		if i<=size then return raid and "raid"..i or i==1 and "player" or "party"..(i-1), i end
	end
end
function R.RaidSize() return IsInRaid() and GetNumGroupMembers() or 0 end
function R.Leader() return UnitIsGroupLeader("player") end
function R.Officer() return UnitIsGroupAssistant("player") end
function R:GetRaidRank(name)
	local unit = name and self:GetRaidUnitId(name) or "player"
	return UnitIsGroupLeader(unit) and 2 or UnitIsGroupAssistant(unit) and 1 or 0
end
function R:GetUnitFullName(unit) return BigWigsAPI.UnitName(unit) end
function R:GetRaidUnitId(name)
	for unit in self:GetGroupMembers() do
		if name == UnitName(unit) or name == self:GetUnitFullName(unit) then return unit end
	end
end
function R:GetRaidSubgroup(name)
	for unit,i in self:GetGroupMembers() do
		if UnitName(unit) == name then return select(3,GetRaidRosterInfo(i)) or 1 end
	end
	return 1
end
function R:NumRealAlivePlayers()
	local n=0
	for unit in self:GetGroupMembers() do if not UnitIsDeadOrGhost(unit) then n=n+1 end end
	return n
end
local function findUnit(id)
	for _,u in ipairs(C.targetUnits) do
		local g=UnitGUID(u)
		if g and (g == id or C.GetCreatureID(g) == id) then return u end
	end
end
function R:GetBossHPByUnitID(unit)
	local max=UnitHealthMax(unit)
	if max and max>0 then return UnitHealth(unit)*100/max,unit,UnitName(unit) end
end
function R:GetBossHP(id)
	local unit = findUnit(id)
	if unit then return self:GetBossHPByUnitID(unit) end
end
function M:GetBossTarget(id)
	local boss = findUnit(id or self.creatureId)
	if boss then return UnitName(boss.."target"),boss.."target",boss end
end
function M:BossTargetScanner(id,method,delay,tries)
	local name, unit, boss = self:GetBossTarget(id)
	if name then self[method](self,name,unit,boss)
	elseif (tries or 10)>1 then self:ScheduleMethod(delay or 0.1,"BossTargetScanner",id,method,delay,(tries or 10)-1) end
end
M.BossUnitTargetScanner = M.BossTargetScanner
local function aura(fn, unit,...)
	if unit then
		for i=1,40 do
			local name,_,_,_,_,_,_,_,_,_,id=fn(unit,i)
			if not name then break end
			if contains(name,...) or contains(id,...) then return fn(unit,i) end
		end
	end
end
function R:UnitBuff(...) return aura(UnitBuff,...) end
function R:UnitDebuff(...) return aura(UnitDebuff,...) end
