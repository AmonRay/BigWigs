-- Inject registered spell IDs with a fabricated boss/player pair.
-- This checks adapter coverage and error handling, not real encounter order.
function UnitThreatSituation() return 0 end
function UnitPower() return 100 end
UnitPowerMax=UnitPower
function GetNumWorldStateUI() return 0 end
function GetPlayerMapPosition() return 0.4,0.5 end
function GetUnitSpeed() return 0 end
function UnitIsPlayer(unit) return unit=="player" end
function UnitIsUnit(a,b) return a==b end
function CheckInteractDistance() return false end
function GetSpecialization() return 1 end
COMBATLOG_OBJECT_AFFILIATION_MINE=1
COMBATLOG_OBJECT_TYPE_PLAYER=1024
COMBATLOG_OBJECT_TYPE_NPC=2048
COMBATLOG_OBJECT_REACTION_HOSTILE=64
-- Run with a full group, with the player in the first raid slot.
local unitName,unitGUID=UnitName,UnitGUID
function IsInRaid() return kind=="raid" end
function IsInGroup() return kind=="raid" or kind=="party" end
function GetNumGroupMembers() return IsInGroup() and size or 0 end
function GetNumSubgroupMembers() return IsInGroup() and 4 or 0 end
local function member(u)
	if type(u)~="string" then return end
	local n=tonumber(u:match(IsInRaid() and "^raid(%d+)$" or "^party(%d+)$"))
	if n and n>0 and n<=size then return n end
end
function UnitName(u)
	local i=member(u)
	if i then return IsInRaid() and i==1 and "Tester" or "Member"..i end
	return unitName(u)
end
function UnitGUID(u)
	local i=member(u)
	if i then return string.format("0x%016X",IsInRaid() and i or i+1) end
	return unitGUID(u)
end
function GetRaidRosterInfo(i) return UnitName("raid"..i),0,math.ceil(i/5),80,"Mage","MAGE",zone,true,false end
local fail,done,handled,unhandled={},0,0,{}
local function check(m,fn,...)
	local ok,err=pcall(fn,...)
	if not ok then fail[err]=m.id end
end
local all={}
for _,m in ipairs(R.list) do
	for _,timer in ipairs(m.timers) do
		assert(timer.timer and type(timer.timer)=="number",m.id)
		all[timer.kind]=(all[timer.kind] or 0)+1
	end
end
for mode=1,2 do
	for _,m in ipairs(R.list) do
		local pack=m.addon
		local ix=m.tab or 1
		kind=pack.kind=="RAID" and "raid" or "party"
		if #pack.zone==0 or pack.modId=="DBM-WorldBoss" then kind="none" end
		zone=pack.zone[ix] or pack.zone[1] or "Capital"
		diff=m.challengeID and 3 or kind=="raid" and (mode==1 and 4 or 6) or mode
		map,instance,size=pack.mapId[ix] or pack.mapId[1],done+10000,kind=="raid" and 25 or 5
		-- World events can override the pack's default map with SetZone.
		if pack.kind=="OTHER" and #m.zones==1 then
			map=m.zones[1]
			zone=pack.zone[#pack.zone]
		end
		npc=m.creatureId or 99999
		fighting=false
		now=now+120
		check(m,fire,"PLAYER_ENTERING_WORLD")
		check(m,R.StartCombat,R,m,0,true)
		for _,set in ipairs({m.events,m.combatEvents}) do
			for event,ids in pairs(set) do
				if event:match("^SPELL_") then
					local original=m[event]
					local passed
					if original then
						m[event]=function(...)
							passed=true
							return original(...)
						end
					end
					for id in pairs(ids) do
						-- A terminal cast (e.g. Valithria 71189) may end combat.
						-- Resume on a new pull before probing unrelated event IDs.
						if m.combat and not m.inCombat then
							now=now+120
							check(m,R.StartCombat,R,m,0,true)
						end
						passed=false
						done=done+1
						check(m,fire,"COMBAT_LOG_EVENT_UNFILTERED",now,event,false,UnitGUID("target"),"Boss",0x840,0,UnitGUID("player"),"Tester",0x401,0,id,GetSpellInfo(id),1,event:find("AURA") and "DEBUFF" or 10000,3)
						if passed then handled=handled+1
						else unhandled[m.id.." "..event]=original and "zone or mode" or "no handler" end
					end
					m[event]=original
				elseif event=="UNIT_HEALTH" then check(m,fire,event,"target") end
			end
		end
		check(m,advance,1)
		check(m,R.EndCombat,R,m,false)
	end
end
local errors=0
for err,id in pairs(fail) do print("FAIL",id,err) errors=errors+1 end
print("TEST synthetic events",done,"dispatched",handled,"errors",errors)
local index=0
for id,reason in pairs(unhandled) do
	index=index+1
	if index<=10 then print("WARN",id,reason) end
end
assert(errors==0 and handled==done)
