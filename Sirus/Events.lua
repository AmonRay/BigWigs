local R, C = BigWigs.Sirus, BigWigsLoader
local M = R.Module
local frame = CreateFrame("Frame")
local registered, candidates, byMob, active = {}, {}, {}, {}
local function listen(event)
	if not registered[event] then
		frame:RegisterEvent(event)
		registered[event]=true
	end
end
local function add(tbl,...)
	for i=1,select("#",...) do
		local spec=select(i,...)
		local name,rest=spec:match("^(%S+)%s*(.*)")
		local rule=tbl[name] or {}
		tbl[name]=rule
		for arg in rest:gmatch("%S+") do rule[tonumber(arg) or arg]=true end
		if not (name:match("^SPELL_") or name:match("^SWING_") or name=="UNIT_DIED") then
			listen((name:gsub("_UNFILTERED$","")))
		end
	end
end
function M:RegisterEvents(...) add(self.events,...) end
function M:RegisterEventsInCombat(...) add(self.combatEvents,...) end
function M:RegisterShortTermEvents(...) add(self.shortEvents,...) end
function M:UnregisterShortTermEvents() wipe(self.shortEvents) end

local function enabled(m)
	return m.Options.Enabled and not m.bw.db.profile.toggles.custom_off_disabled
		and (not m.challengeID or m:IsKeystone()) and R.MatchesDungeonMode(m)
end
local function accept(rule,key)
	return rule and (not next(rule) or rule[key])
end
local function wanted(m,event,key)
	return accept(m.events[event],key) or accept(m.shortEvents[event],key)
		or m.inCombat and accept(m.combatEvents[event],key)
end
local function invoke(m,event,...)
	if m[event] then C.Call(m[event],m,...) end
end
local function restore(m)
	if not m.initial then m.initial=CopyTable(m.vb) end
	wipe(m.vb)
	for k,v in pairs(m.initial) do m.vb[k]=type(v)=="table" and CopyTable(v) or v end
	m.vb.bossLeft=m.numBoss or 1
	wipe(m.spam)
end
function R:StartCombat(m,delay,yell)
	if m.inCombat or not m.combat or not enabled(m) then return end
	local now=GetTime()
	if m.finished and now-m.finished<(m.reCombat or 1) then return end
	restore(m)
	m.started,m.inCombat,m.dead,m.lost=now,true,{},nil
	active[m]=true
	m.bw:Enable()
	m.bw:Engage()
	invoke(m,"OnCombatStart",delay or 0,yell)
end
function R:EndCombat(m,wipeFight,cleanup)
	if not m.inCombat then return end
	m.inCombat,m.finished,active[m]=false,GetTime(),nil
	m:UnregisterShortTermEvents()
	m:Stop()
	invoke(m,"OnCombatEnd",not not wipeFight,cleanup)
	if wipeFight then
		m.bw:SendMessage("BigWigs_OnBossWipe",m.bw,cleanup)
	else
		m.bw:SendMessage("BigWigs_OnBossWin",m.bw)
		m.bw:SendMessage("BigWigs_VictorySound",m.bw)
	end
	m.bw:Disable()
	if not next(active) then self.RangeCheck:Hide() end
end
local function died(m,id)
	if m.noBossDeathKill or not id then return end
	local required=m.combatInfo.killMobs
	if next(required) then
		m.dead[id]=true
		for mob in pairs(required) do if not m.dead[mob] then return end end
	elseif m.main then
		if id~=m.main then return end
	elseif R.contains(id,unpack(m.mobs)) then
		m.dead[id]=true
		for _,mob in ipairs(m.mobs) do if not m.dead[mob] then return end end
	else return end
	R:EndCombat(m,false)
end
local function engage(id)
	local list=byMob[id]
	if not list then return end
	for _,m in ipairs(list) do
		if m.combat and m.combat~="yell" and not m.inCombat then R:StartCombat(m,0,false) end
	end
end
local function scan()
	for _,unit in ipairs(C.targetUnits) do
		local id=C.GetCreatureID(UnitGUID(unit))
		if id and byMob[id] and UnitAffectingCombat(unit) and not UnitIsDeadOrGhost(unit) then engage(id) end
	end
end
local outdoor={["DBM-WorldBoss"]=true,["DBM-Outland"]=true,["DBM-Azeroth"]=true}
-- 5.4 instance IDs, distinct from DBM world map areas. Custom copies can
-- use different IDs, so keep the bilingual zone and area fallbacks.
local raids={
	[509]="AQ20",[531]="AQ40",[564]="BlackTemple",[469]="BWL",[615]="ChamberOfAspects",
	[724]="ChamberOfAspects",[649]="Coliseum",[616]="EyeOfEternity",[565]="Gruul",
	[534]="Hyjal",[631]="Icecrown",[532]="Karazhan",[544]="Magtheridon",[409]="MC",
	[533]="Naxx",[249]="Onyxia",[548]="Serpentshrine",[580]="Sunwell",[550]="TheEye",
	[603]="Ulduar",[624]="VoA",[309]="ZG",[568]="ZulAman",
	-- Reborn 84 JOURNALINSTANCE map IDs, independent of the UI language.
	[734]="ChamberOfAspects",[838]="TolGarodePrison",
}
local function inZone(m,zone,kind,area,instance)
	local p=m.addon
	if outdoor[p.modId] then return kind=="none" or p.modId=="DBM-WorldBoss" and R.contains(area,unpack(p.mapId)) end
	if kind=="raid" and raids[instance] and p.kind=="RAID" then
		if p.modId~="DBM-"..raids[instance] then return false end
		if instance==615 then return m.tab==1 end
		if instance==724 then return m.tab==2 end
		if instance==734 then return m.tab==3 end
		return true
	end
	-- Seasonal instances can be reported as scenarios. Resolve the specific
	-- event before the general party/raid filter, using both map conventions.
	if m.id=="Snowman" then
		return area==931 or area==932 or index==5
	end
	if p.kind=="PARTY" and kind~="party" or p.kind=="RAID" and kind~="raid" then return false end
	if p.kind=="OTHER" and kind~="party" and kind~="raid" then return false end
	local index = R:tIndexOf(p.zonesEN,zone) or R:tIndexOf(p.zonesRU,zone)
	if kind=="party" and R.PartyZone then
		local match=R:PartyZone(m,instance)
		if match~=nil and (match or not index) then return match end
	end
	if p.kind=="PARTY" and m.tab then
		if index and index<=#p.subTabs then return m.tab==index end
		if index then return true end -- alternate names for linked Classic maps
		return R.contains(area,unpack(m.zones)) or R.contains(zone,unpack(m.zones))
	end
	if p.modId=="DBM-ChamberOfAspects" and index then return m.tab==index end
	if #m.zones==1 and p.kind=="OTHER" then return area==m.zones[1] or index==5 end
	return index or R.contains(area,unpack(m.zones))
end
local function leave()
	for _,m in ipairs(candidates) do
		if m.inCombat then R:EndCombat(m,true,true) end
		m:Stop()
		if m.bw:IsEnabled() then m.bw:Disable() end
	end
	wipe(candidates)
	wipe(byMob)
	R.Bars:Clear()
	R.RangeCheck:Hide()
	R.zone,R.challenge=nil,nil
end
function R:Zone()
	local name,kind,difficulty,_,_,_,_,instance=GetInstanceInfo()
	if not name or name=="" then name=GetRealZoneText() end
	local challenge=kind=="party" and self.ChallengeState and self:ChallengeState() or nil
	local zone = table.concat({name or "",kind or "",instance or 0,difficulty or 0,challenge or ""},"/")
	if zone==self.zone then return end
	leave()
	if SetMapToCurrentZone and not (WorldMapFrame and WorldMapFrame:IsShown()) then SetMapToCurrentZone() end
	local area=GetCurrentMapAreaID()
	self.zone,self.area,self.challenge=zone,area,challenge
	for _,m in ipairs(self.list) do
		if inZone(m,name,kind,area,instance) then
			if m.addon.kind=="RAID" and #m.addon.mapId==1 then self.area=m.addon.mapId[1] end
			candidates[#candidates+1]=m
			for _,mob in ipairs(m.mobs) do
				byMob[mob]=byMob[mob] or {}
				table.insert(byMob[mob],m)
			end
			if not m.combat and enabled(m) then m.bw:Enable() end
		end
	end
	scan()
end

local Args={}
function Args:IsSpellID(...) return R.contains(self.spellId,...) end
function Args:IsPlayer() return self.destGUID==UnitGUID("player") end
function Args:IsPlayerSource() return self.sourceGUID==UnitGUID("player") end
function Args:GetDestCreatureID() return R:GetCIDFromGUID(self.destGUID) end
function Args:GetSrcCreatureID() return R:GetCIDFromGUID(self.sourceGUID) end
function Args:IsDestTypePlayer() return bit.band(self.destFlags or 0,1024)~=0 end
function Args:IsSrcTypePlayer() return bit.band(self.sourceFlags or 0,1024)~=0 end
function Args:IsDestTypeHostile() return bit.band(self.destFlags or 0,64)~=0 end
function Args:IsSrcTypeHostile() return bit.band(self.sourceFlags or 0,64)~=0 end
local raw={SPELL_DAMAGE=true,SPELL_MISSED=true,SPELL_HEAL=true,SPELL_PERIODIC_DAMAGE=true,
	SPELL_PERIODIC_MISSED=true,SPELL_PERIODIC_HEAL=true,SWING_DAMAGE=true,SWING_MISSED=true}
local function combatLog(ts,event,sg,sn,sf,dg,dn,df,spell,name,school,extra,amount,...)
	local src,dst=C.GetCreatureID(sg),C.GetCreatureID(dg)
	if event~="UNIT_DIED" and (event:find("DAMAGE") or event:find("MISSED") or event:find("CAST_") or event=="SWING_DAMAGE") then
		if src then engage(src) end
		if dst then engage(dst) end
	end
	local args
	for _,m in ipairs(candidates) do
		if m[event] and wanted(m,event,spell) and enabled(m) then
			if raw[event] then
				invoke(m,event,sg,sn,sf,dg,dn,df,spell,name,school,extra,amount,...)
			else
				if not args then
					args=setmetatable({timestamp=ts,event=event,sourceGUID=sg,sourceName=sn,sourceFlags=sf,
						destGUID=dg,destName=dn,destFlags=df,spellId=spell,spellName=name,spellSchool=school,
						extraSpellId=extra,auraType=extra,amount=amount},{__index=Args})
				end
				invoke(m,event,args)
			end
		end
	end
	if event=="UNIT_DIED" and dst then for m in pairs(active) do died(m,dst) end end
end
local function mopLog(ts,event,hide,sg,sn,sf,sr,dg,dn,df,dr,...)
	combatLog(ts,event,sg,sn,sf,dg,dn,df,...)
end
local function matches(text,patterns)
	if patterns and text then
		for _,msg in ipairs(patterns) do if type(msg)=="string" and msg~="" and text:find(msg,1,true) then return true end end
	end
end
-- Only deliver messages to the matching module in the current instance.
-- Keep DBM's empty argument convention and always pass the sender last.
local prefix="BW_Sirus1"
local function receive(m,msg,sender,...)
	if not m.OnSync then return end
	local n=math.max(1,select("#",...))
	local args={...}
	for i=1,n do args[i]=tostring(args[i] or "") end
	local payload=msg.."\t"..table.concat(args,"\t")
	if not m:AntiSpam(m.SyncThreshold or 8,"sync:"..payload) then return end
	args[n+1]=sender
	invoke(m,"OnSync",msg,unpack(args,1,n+1))
	return payload
end
function M:SendSync(msg,...)
	local data=receive(self,msg,UnitName("player"),...)
	if not data or not R.ready or not IsInGroup() then return end
	local payload=self.bw.name.."\t"..data
	if #payload<=250 then
		local channel=IsInRaid() and "RAID" or "PARTY"
		if LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then channel="INSTANCE_CHAT" end
		C.SendAddonMessage(prefix,payload,channel)
	end
end
local function sync(tag,data,channel,sender)
	if tag~=prefix or not IsInGroup() or not sender or not data or #data>250 then return end
	if channel~="PARTY" and channel~="RAID" and channel~="INSTANCE_CHAT" then return end
	local id,msg,args=data:match("^([^\t]+)\t([%w_]+)\t(.*)$")
	if not id or args:find("[|\r\n]") or args:find("\t.*\t") then return end
	local unit=R:GetRaidUnitId(sender)
	if not unit or UnitIsUnit(unit,"player") then return end
	for _,m in ipairs(candidates) do
		if m.bw.name==id and enabled(m) and (not m.combat or m.inCombat or m.events.CHAT_MSG_MONSTER_YELL) then
			if args=="" then receive(m,msg,sender,"") else receive(m,msg,sender,strsplit("\t",args)) end
			return
		end
	end
end
local function dispatch(_,event,...)
	if event=="PLAYER_LOGIN" then
		BigWigs:Enable()
		R:LoadSettings()
		if C.RegisterAddonMessagePrefix then C.RegisterAddonMessagePrefix(prefix) listen("CHAT_MSG_ADDON") end
		R.ready=true
		R:Zone()
		return
	end
	if not R.ready then return end
	if event=="CHAT_MSG_ADDON" then return sync(...) end
	if event=="PLAYER_ENTERING_WORLD" or event=="ZONE_CHANGED_NEW_AREA" then R:Zone() return end
	if event=="COMBAT_LOG_EVENT_UNFILTERED" then
		if #candidates==0 then return end
		if type(select(3,...))=="boolean" or select(3,...)==nil then mopLog(...) else combatLog(...) end
		return
	end
	if event=="PLAYER_REGEN_DISABLED" or event=="INSTANCE_ENCOUNTER_ENGAGE_UNIT" or event=="PLAYER_TARGET_CHANGED" or event=="ENCOUNTER_START" then scan() end
	local first=...
	if event=="ENCOUNTER_END" then
		local win=select(5,...)
		for m in pairs(active) do R:EndCombat(m,win~=1) end
	end
	local chat=event=="CHAT_MSG_MONSTER_YELL" and "yell" or event=="CHAT_MSG_MONSTER_SAY" and "say"
	for _,m in ipairs(candidates) do
		if enabled(m) then
			if chat=="yell" and m.combat~="combat" and matches(first,m.pulls) then R:StartCombat(m,0,true) end
			if wanted(m,event,first) then invoke(m,event,...) end
			if event:match("^UNIT_") and wanted(m,event.."_UNFILTERED",first) then invoke(m,event.."_UNFILTERED",...) end
			if chat and m.inCombat and matches(first,m.ends[chat]) then R:EndCombat(m,false) end
		end
	end
	if event=="PLAYER_LEAVING_WORLD" then leave() end
end
local elapsed=0
frame:SetScript("OnUpdate",function(_,dt)
	elapsed=elapsed+dt
	if elapsed<0.25 or not R.ready then return end
	local step,now=elapsed,GetTime()
	elapsed=0
	if not next(active) then
		-- Inserting a key can leave the map and difficulty unchanged.
		if R.challenge and R.challenge~=R:ChallengeState() then R:Zone() return end
		if UnitAffectingCombat("player") and next(byMob) then scan() end
		return
	end
	for m in pairs(active) do
		if m.update then
			m.updateTime=(m.updateTime or 0)+step
			if m.updateTime>=m.interval then C.Call(m.update,m,m.updateTime) m.updateTime=0 end
		end
		local fighting=false
		for unit in R:GetGroupMembers() do
			if UnitAffectingCombat(unit) and not UnitIsDeadOrGhost(unit) then fighting=true break end
		end
		if fighting then m.lost=nil
		elseif not m.lost then m.lost=now
		elseif now-m.lost>(m.wipeTime or 5) then R:EndCombat(m,true) end
	end
end)
for event in ("PLAYER_LOGIN PLAYER_ENTERING_WORLD PLAYER_LEAVING_WORLD ZONE_CHANGED_NEW_AREA PLAYER_REGEN_DISABLED PLAYER_REGEN_ENABLED INSTANCE_ENCOUNTER_ENGAGE_UNIT PLAYER_TARGET_CHANGED CHAT_MSG_MONSTER_YELL CHAT_MSG_MONSTER_SAY ENCOUNTER_START ENCOUNTER_END COMBAT_LOG_EVENT_UNFILTERED"):gmatch("%S+") do listen(event) end
frame:SetScript("OnEvent",dispatch)
