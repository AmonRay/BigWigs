-- Optional raid actions. Only undo marks we placed on the same GUID.
local R,C=BigWigs.Sirus,BigWigsLoader
local M=R.Module
local ru=GetLocale()=="ruRU"
local function canMark()
	return C.db.profile.mark and IsInGroup() and (UnitIsGroupLeader("player") or UnitIsGroupAssistant("player"))
end

local function resolve(target)
	if not target or type(target)~="string" then return end
	if UnitExists(target) then return target end
	return R:GetRaidUnitId(target) or C.UnitTokenFromGUID(target)
end

function M:AddSetIconOption(key,spell,default)
	local title=self.localization.options[key]
	if not title or title==key then title=type(spell)=="number" and C.GetSpellName(spell) or key end
	self:Setting(key,(ru and "Метки — " or "Marks — ")..title,default~=false,"mark")
end
local function release(m,guid)
	local entry=m.assigned and m.assigned[guid]
	if not entry then return end
	m.assigned[guid]=nil
	local unit=UnitGUID(entry.unit)==guid and entry.unit or R:GetRaidUnitId(entry.name) or C.UnitTokenFromGUID(guid)
	if unit and UnitGUID(unit)==guid and GetRaidTargetIndex(unit)==entry.icon and IsInGroup()
		and (UnitIsGroupLeader("player") or UnitIsGroupAssistant("player")) then
		SetRaidTarget(unit,0)
	end
end

function M:RemoveIcon(target)
	local unit=resolve(target)
	if unit then release(self,UnitGUID(unit)) end
end
function M:ClearIcons()
	for guid in pairs(self.assigned or {}) do release(self,guid) end
	self.pendingMarks,self.scans=nil,nil
end
function M:SetIcon(target,icon,duration)
	if not canMark() or type(icon)~="number" or icon<0 or icon>8 or icon%1~=0 then return end
	local unit=resolve(target)
	if not unit then return end
	local guid=UnitGUID(unit)
	if not guid then return end
	if icon==0 then return release(self,guid) end
	self.assigned=self.assigned or {}
	local old,entry=GetRaidTargetIndex(unit),self.assigned[guid]
	if old and (not entry or old~=entry.icon) then return end
	for token in R:GetGroupMembers() do
		if UnitGUID(token)~=guid and GetRaidTargetIndex(token)==icon then return end
	end
	if old~=icon then SetRaidTarget(unit,icon) end
	self.assigned[guid]={unit=unit,icon=icon,name=UnitName(unit)}
	self:Unschedule(release,self,guid)
	if duration and duration>0 then self:Schedule(duration,release,self,guid) end
	return true
end

-- Some legacy scripts call SetRaidTarget directly for enemy units.
function R.Mark(unit,icon)
	if canMark() and unit and UnitExists(unit) and not GetRaidTargetIndex(unit)
		and type(icon)=="number" and icon>0 and icon<=8 then
		for token in R:GetGroupMembers() do
			if GetRaidTargetIndex(token)==icon then return end
		end
		SetRaidTarget(unit,icon)
	end
end

local function flush(m,key)
	local batch=m.pendingMarks and m.pendingMarks[key]
	if not batch then return end
	m.pendingMarks[key]=nil
	if not canMark() then return end
	local index=0
	for unit in R:GetGroupMembers() do
		if batch.units[UnitGUID(unit)] then
			index=index+1
			local first=batch.first
			local icon=type(first)=="table" and first[index] or type(first)=="number" and first+(index-1)*(batch.reverse and -1 or 1)
			if icon and m:SetIcon(unit,icon) and batch.callback and m[batch.callback] then
				m[batch.callback](m,unit,icon)
			end
			if index>=batch.limit then break end
		end
	end
end
function M:SetSortedIcon(order,delay,target,first,limit,reverse,callback,key)
	if not canMark() or order~="roster" then return end
	if type(delay)=="string" then
		delay,target,first,limit=0.5,delay,target,first
	end
	local unit=resolve(target)
	local guid=unit and UnitGUID(unit)
	if not guid then return end
	key=key or callback or 1
	self.pendingMarks=self.pendingMarks or {}
	local batch=self.pendingMarks[key]
	if not batch then
		batch={units={},count=0,limit=limit or 8,first=first or 1,reverse=reverse,callback=callback}
		self.pendingMarks[key]=batch
		self:Schedule(delay or 0.5,flush,self,key)
	end
	if not batch.units[guid] then batch.units[guid]=true batch.count=batch.count+1 end
	if batch.count>=batch.limit then
		self:Unschedule(flush,self,key)
		flush(self,key)
	end
end

local function scan(m,key)
	local state=m.scans and m.scans[key]
	if not state then return end
	if not canMark() or GetTime()>state.untilTime then m.scans[key]=nil return end
	for _,unit in ipairs(C.targetUnits) do
		local guid=UnitGUID(unit)
		if guid and (guid==key or C.GetCreatureID(guid)==key) and not state.seen[guid]
			and (state.friendly or UnitCanAttack("player",unit)) and not UnitIsDeadOrGhost(unit) then
			local icon=state.first+state.delta*state.count
			if m:SetIcon(unit,icon) or icon==0 then
				state.seen[guid]=true
				state.count=state.count+1
				if state.count>=state.limit or type(key)=="string" then m.scans[key]=nil return end
			end
		end
	end
	m:Schedule(state.interval,scan,m,key)
end
function M:ScanForMobs(id,method,first,limit,interval,duration,option,friendly)
	if not id or not canMark() or option and self.Options[option]==false then return end
	self.scans=self.scans or {}
	if self.scans[id] then return end
	self.scans[id]={first=first or 8,delta=method==2 and 0 or method==1 and 1 or -1,
		limit=limit or 1,count=0,seen={},interval=type(interval)=="number" and math.max(0.1,interval) or 0.2,
		untilTime=GetTime()+(duration or 8),friendly=friendly}
	scan(self,id)
end

local warned={}
function R.CancelBuff(unit,name)
	if unit~="player" or not name or not R:UnitBuff(unit,name) then return end
	if not InCombatLockdown() and CancelUnitBuff then
		CancelUnitBuff(unit,name)
	elseif not warned[name] or GetTime()-warned[name]>2 then
		warned[name]=GetTime()
		BigWigs:SendMessage("BigWigs_Message",R,false,(ru and "Снимите эффект «%s»" or "Remove %s"):format(name),"orange")
	end
end
