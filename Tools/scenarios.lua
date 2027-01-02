local seen,live,log = {},{},{}
local function bar(_,m,k,text,duration,icon)
	assert(type(duration)=="number" and duration>0,"Invalid duration for "..text)
	live[m]=live[m] or {}
	live[m][k]=duration
	log[#log+1]={m,k,text,duration,icon}
end
BigWigsLoader.RegisterMessage(seen,"BigWigs_StartBar",bar)
BigWigsLoader.RegisterMessage(seen,"BigWigs_StopBar",function(_,m,text)
	for i=#log,1,-1 do
		if log[i][1]==m and log[i][3]==text then live[m][log[i][2]]=nil break end
	end
end)
local function enter(z,area,id,k,d,n)
	zone,map,instance,kind,diff,npc,fighting=z,area,id,k,d,n,true
	size=k=="raid" and 10 or 5
	fire("PLAYER_ENTERING_WORLD")
end
local function spell(ev,id)
	fire("COMBAT_LOG_EVENT_UNFILTERED",now,ev,false,UnitGUID("target"),"Boss",0x840,0,UnitGUID("player"),"Tester",0x401,0,id,GetSpellInfo(id),1,"DEBUFF",2)
end
local function expect(id,s,t)
	local m=assert(R.mods[id],id)
	for _,timer in ipairs(m.timers) do
		if s==timer.spellId or s==timer.kind then
			if live[m.bw] and live[m.bw][timer.key]==t then return end
		end
	end
	error(id.." "..s.." "..t)
end
do
	local snow=R.mods.Snowman
	local misc=snow.localization.miscStrings
	local old=GetWorldStateUIInfo
	function GetWorldStateUIInfo(i)
		if i==4 then return 1,1,false,locale=="ruRU" and "Текущий уровень: 20" or "Current level: 20" end
	end
	enter("Snow event",931,777,"scenario",1,15866)
	fire("CHAT_MSG_MONSTER_SAY",misc.Pull)
	advance(0.2)
	expect("Snowman",311877,30)
	assert(math.abs(snow.timers[1]:GetRemaining()-30)<0.001)
	wipe(playedSounds)
	fire("CHAT_MSG_RAID_BOSS_EMOTE",locale=="ruRU" and "Гигантский снежный ком нацелен на Tester" or "Giant Snowball is targeting Tester")
	expect("Snowman",311877,60)
	assert(playedSounds[1][1]:find("Alarm.ogg",1,true))
	for i=1,60 do advance(1) end
	assert(#playedSounds==6)
	for i=2,6 do
		assert(playedSounds[i][1]:find("\\"..(7-i)..".ogg",1,true) and playedSounds[i][2]=="Master")
	end
	function GetWorldStateUIInfo() return 1,1,locale=="ruRU" and "Текущий уровень: 7" or "Current level: 7" end
	fire("CHAT_MSG_MONSTER_SAY",misc.Pull2)
	advance(0.2)
	assert(math.abs(snow.timers[1]:GetRemaining()-30)<0.001)
	wipe(playedSounds)
	fire("CHAT_MSG_BG_SYSTEM_NEUTRAL",misc.End)
	assert(#playedSounds==1 and playedSounds[1][1]:find("Victory.ogg",1,true))
	assert(snow.timers[1]:GetRemaining()==0)
	GetWorldStateUIInfo=old
	enter("Capital",0,0,"none",0,nil)
end
assert(R.mods.LordMarrowgar.bw.displayName~="LordMarrowgar")
assert(BigWigsAPI.GetSpecializationID("Tester")==62)
local mopSpec,assigned = GetSpecialization,UnitGroupRolesAssigned
GetSpecialization=nil
function GetInspectSpecialization() return 66 end
function UnitGroupRolesAssigned() return true,false,false end
local id,role = BigWigsLoader.Specialization.MySpecialization()
assert(id==66 and role=="TANK")
GetSpecialization,UnitGroupRolesAssigned,GetInspectSpecialization=mopSpec,assigned,nil
enter("Untranslated raid",0,631,"raid",3,36612)
expect("LordMarrowgar",69057,15)
local spike
for _,t in ipairs(R.mods.LordMarrowgar.timers) do if t.spellId==69057 and t.kind=="cd" then spike=t end end
assert(spike and spike.mod.bw:BarTimeLeft(spike.pattern)==15)
expect("LordMarrowgar",69076,45)
expect("LordMarrowgar","berserk",600)
local combatant=R.mods.LordMarrowgar
local syncs=0
local oldSync,oldGroup,oldSize,oldName=combatant.OnSync,IsInGroup,GetNumGroupMembers,UnitName
function IsInGroup() return true end
function GetNumGroupMembers() return 2 end
function UnitName(u) if u=="party1" then return "Partner" end return oldName(u) end
function combatant:OnSync(event,arg,sender)
	assert(event=="Test" and arg=="42" and sender=="Partner")
	syncs=syncs+1
end
local payload=combatant.bw.name.."\tTest\t42"
fire("CHAT_MSG_ADDON","BW_Sirus1",payload,"WHISPER","Partner")
fire("CHAT_MSG_ADDON","BW_Sirus1",payload,"PARTY","Other")
assert(syncs==0)
fire("CHAT_MSG_ADDON","BW_Sirus1",payload,"PARTY","Partner")
fire("CHAT_MSG_ADDON","BW_Sirus1",payload,"PARTY","Partner")
assert(syncs==1)
combatant.OnSync,IsInGroup,GetNumGroupMembers,UnitName=oldSync,oldGroup,oldSize,oldName
advance(1)
assert(spike.mod.bw:BarTimeLeft(spike.pattern)==14)
spell("SPELL_CAST_START",69057)
expect("LordMarrowgar",69057,18)
assert(spike.mod.bw:BarTimeLeft(spike.pattern)==18)
advance(11)
assert(spike.mod.bw:BarTimeLeft(spike.pattern)==7)
advance(7)
assert(spike.mod.bw:BarTimeLeft(spike.pattern)==0)
spell("SPELL_AURA_APPLIED",69076)
expect("LordMarrowgar","active",20)
spell("SPELL_AURA_REMOVED",69076)
fire("ENCOUNTER_END",1,"Boss",3,10,1)
assert(not R.mods.LordMarrowgar.inCombat and not spike:IsStarted())
assert((spike.mod.bw:BarTimeLeft(spike.pattern) or 0)==0)
enter("Цитадель Ледяной Короны",605,631,"raid",5,36612)
advance(2)
fire("PLAYER_REGEN_DISABLED")
spell("SPELL_AURA_APPLIED",69076)
expect("LordMarrowgar","active",30)
-- Use only the client journal map IDs. The DBM area IDs differ on Reborn.
enter("Untranslated raid",924,734,"raid",3,50608)
assert(R.mods.Imporus.inCombat)
enter("Untranslated raid",924,734,"raid",4,39863)
assert(not R.mods.Halion.inCombat)
enter("Untranslated raid",954,838,"raid",3,84000)
assert(R.mods.Gogonash.inCombat)
for _,wing in ipairs({
	{189,889,3983,"InterrogatorVishas"}, {190,940,4542,"Fairbanks"},
	{191,938,6487,"ArcanistDoan"}, {192,939,3975,"Herod"},
}) do
	enter("Untranslated wing",wing[2],wing[1],"party",1,wing[3])
	assert(R.mods[wing[4]].inCombat)
end
enter("Halls of Lightning",525,602,"party",3,28923)
assert(R.mods.KeyLoken.inCombat and not R.mods.Loken.inCombat)
expect("KeyLoken",52960,20)
expect("KeyLoken",199075,6)
spell("SPELL_CAST_START",52960)
expect("KeyLoken",52960,24)
expect("KeyLoken",199075,10)
advance(5)
enter("Чертоги Молний",526,602,"party",2,28923)
assert(R.mods.Loken.inCombat and not R.mods.KeyLoken.inCombat)
advance(4)
enter("Untranslated instance",0,602,"party",8,28923)
assert(R.mods.KeyLoken.inCombat and not R.mods.Loken.inCombat)
enter("Capital",0,0,"none",0,nil)
local keyActive=false
C_ChallengeMode={
	IsChallengeModeActive=function() return keyActive end,
	GetActiveChallengeMapID=function() if keyActive then return 9 end end
}
advance(3)
enter("Halls of Lightning",526,602,"party",3,nil)
assert(R.challenge==0 and not R.mods.KeyLoken:IsKeystone())
keyActive=true
advance(1)
assert(R.challenge==9)
npc=28923
fire("PLAYER_REGEN_DISABLED")
assert(R.mods.KeyLoken.inCombat and not R.mods.Loken.inCombat)
enter("Capital",0,0,"none",0,nil)
C_ChallengeMode=nil
local oldQuest=GetQuestLogTitle
function GetQuestLogTitle() return "Quest",0,0,false,false,false,0,10277 end
fire("QUEST_ACCEPTED",1)
local quest=assert(R.Bars:GetBar("Quest"))
assert(quest.expires==now+427)
GetQuestLogTitle=oldQuest
fire("QUEST_LOG_UPDATE")
assert(not R.Bars:GetBar("Quest"))
assert(not R.mods.Loken.inCombat and not R.mods.KeyLoken.inCombat)
SlashCmdList.bw("check")
advance(0.5)
advance(1.1)
assert(BigWigsOptions.lastCheck)
SlashCmdList.bw("test")
SlashCmdList.bw("stop")
SlashCmdList.bw("move")
SlashCmdList.bw("move")
BigWigsOptions:Build()
local tableFunc=LibStub("AceConfigRegistry-3.0"):GetOptionsTable("BigWigs")
assert(tableFunc("dialog","AceConfigDialog-3.0"))
SlashCmdList.bw("")
assert(BigWigsOptions:IsOpen())
-- Reapply styles while both normal and expiring bars are on screen.
local style=BigWigsOptions.config.args.Bars.args.custom.args.barStyle
SlashCmdList.bw("test")
for _,id in ipairs({"MonoUI","ElvUI","TukUI","Beautycase","Default"}) do
	style.set({"barStyle"},id)
end
SlashCmdList.bw("stop")
local settings=BigWigsOptions.tabs.children[1].children[1]
assert(settings.type=="TreeGroup")
for _,plugin in ipairs({"Bars","Pull","Messages","Countdown","Colors","Sounds","profiles"}) do
	settings:SelectByPath(plugin)
	assert(settings.children[1],plugin)
end
BigWigsOptions.tabs:SelectTab("bigwigs")
local tree=BigWigsOptions.tabs.children[1]
assert(tree.type=="TreeGroup" and tree.children[3], "raid view missing")
local rows=tree.children[3].children
assert(rows[1] and rows[2], "empty encounter")
local count=#rows
rows[2]:Fire("OnClick")
assert(#tree.children[3].children>count,"detail missing")
local choice=tree.children[2]
choice:Fire("OnValueChanged",1)
assert(tree.children[3].children[1])
for _,zone in ipairs(tree.tree) do
	for _,entry in ipairs(zone.children) do
		tree:SelectByPath(zone.value,entry.value)
		assert(tree.children[3].children[1])
	end
end
BigWigsOptions.tabs:SelectTab("littlewigs")
assert(BigWigsOptions.tabs.children[1].children[3].children[1])
BigWigsOptions.tabs:SelectTab("options")
SlashCmdList.lw("")
advance(0.1)
assert(not BigWigsOptions:IsOpen())
assert(not reported, "AceGUI reported an error")
for id,duration in pairs({Kal=60,LichKing=35}) do
	local m=assert(R.mods[id])
	assert(m.targetDuration==duration)
	m:CreateFrame()
	m:AddEntry("Tester",id=="Kal" and "MAGE" or 1,"MAGE",8)
	local panel=m.targetPanel
	assert(panel.byName.Tester.expires==now+duration)
	advance(2)
	m:AddEntry("Tester",id=="Kal" and "MAGE" or 1,"MAGE",8)
	assert(#panel.rows==1 and panel.byName.Tester.expires==now+duration)
	advance(duration-1)
	assert(panel.byName.Tester)
	advance(1)
	assert(#panel.rows==0 and not panel.byName.Tester)
	m:AddEntry("Second","MAGE")
	m:RemoveEntry("Second")
	m:DestroyFrame()
	assert(not panel:IsShown() and #panel.rows==0)
end
-- Player choices must not leak into another AceDB profile.
do
	local function find(group,key)
		if not group.args then return end
		if group.args[key] then return group.args[key] end
		for _,node in pairs(group.args) do
			if type(node)=="table" and node.type=="group" then
				local result=find(node,key)
				if result then return result end
			end
		end
	end
	local ui=BigWigsOptions.config.args.raids
	local flag=assert(find(ui,"sirus_RemoveImmunes"))
	local marker=assert(find(ui,"sirus_SetIconOnImpale"))
	assert(not flag.get() and marker.disabled())
	local db=BigWigsLoader.db
	local original=db:GetCurrentProfile()
	flag.set(nil,true)
	assert(R.mods.LichKing.Options.RemoveImmunes)
	db:SetProfile("test-only")
	assert(not flag.get())
	db:SetProfile(original)
	assert(flag.get())
	flag.set(nil,false)
	assert(not flag.get())
end
-- Exercise the imported handlers, including the first target and a zone exit.
do
	local kal,lk=R.mods.Kal,R.mods.LichKing
	enter("Sunwell Plateau",847,580,"raid",4,24850)
	assert(kal.inCombat and kal.targetPanel:IsShown())
	spell("SPELL_AURA_APPLIED",46021)
	assert(kal.targetPanel.byName["Tester (0)"].expires==now+60)
	enter("Icecrown Citadel",605,631,"raid",3,36597)
	assert(not kal.targetPanel:IsShown() and #kal.targetPanel.rows==0)
	if not lk.inCombat then R:StartCombat(lk,0,true) end
	local vehicle,roster=UnitInVehicle,GetRaidRosterInfo
	function UnitInVehicle(u) return u=="player" end
	function GetRaidRosterInfo() return "Tester",0,3,80,"Mage","MAGE" end
	spell("SPELL_SUMMON",69037)
	assert(lk.targetPanel.byName.Tester.expires==now+35)
	fire("UNIT_EXITING_VEHICLE","player")
	assert(not lk.targetPanel.byName.Tester)
	UnitInVehicle,GetRaidRosterInfo=vehicle,roster
	enter("Capital",0,0,"none",0,nil)
	assert(not lk.targetPanel:IsShown())
end
-- Verify actual marker ownership, roster order, expiry and permission checks.
do
	local mod=R.mods.LordMarrowgar
	local old={IsInGroup,UnitIsGroupLeader,GetRaidTargetIndex,SetRaidTarget,GetNumGroupMembers,UnitName,UnitGUID}
	local marks={}
	function IsInGroup() return true end
	function UnitIsGroupLeader() return true end
	function GetNumGroupMembers() return 2 end
	function UnitName(u) if u=="party1" then return "Partner" end return old[6](u) end
	function UnitGUID(u) if u=="party1" then return "0x0000000000000002" end return old[7](u) end
	function GetRaidTargetIndex(u) return marks[u] end
	function SetRaidTarget(u,i) marks[u]=i>0 and i or nil end
	mod:SetIcon("Tester",1)
	assert(not next(marks))
	BigWigsLoader.db.profile.mark=true
	mod:SetSortedIcon("roster",0.5,"Partner",8,2,true)
	mod:SetSortedIcon("roster",0.5,"Tester",8,2,true)
	assert(marks.player==8 and marks.party1==7)
	marks.party1=2
	mod:ClearIcons()
	assert(marks.party1==2 and not marks.player)
	mod:SetIcon("Tester",6,2)
	assert(marks.player==6)
	advance(2.1)
	assert(not marks.player)
	local attack=UnitCanAttack
	UnitCanAttack=yes
	npc=36612
	mod:ScanForMobs(36612,2,8,1,0.2,2,"SetIconOnImpale")
	assert(marks.target==8)
	mod:ClearIcons()
	assert(not marks.target)
	npc=nil
	UnitCanAttack=attack
	function UnitIsGroupLeader() return false end
	mod:SetIcon("Tester",1)
	assert(not marks.player)
	BigWigsLoader.db.profile.mark=false
	IsInGroup,UnitIsGroupLeader,GetRaidTargetIndex,SetRaidTarget,GetNumGroupMembers,UnitName,UnitGUID=unpack(old)
end
do
	local buff,cancel,combat=UnitBuff,CancelUnitBuff,InCombatLockdown
	local n=0
	function UnitBuff(u,i) if i==1 then return "Hand of Protection" end end
	function CancelUnitBuff() n=n+1 end
	function InCombatLockdown() return true end
	R.CancelBuff("player","Hand of Protection")
	assert(n==0)
	InCombatLockdown=combat
	R.CancelBuff("player","Hand of Protection")
	assert(n==1)
	UnitBuff,CancelUnitBuff=buff,cancel
end
local count,errors,timers=0,0,0
local restricted=false
for _,m in ipairs(R.list) do
	timers=timers+#m.timers
	for key,rule in pairs(m.roles) do
		if rule=="Tank" then
			assert(not m:AllowsRole(key))
			BigWigsLoader.db.profile.roleFilter=false
			assert(m:AllowsRole(key))
			BigWigsLoader.db.profile.roleFilter=true
			restricted=true
		end
	end
	if m.combat then
		local ok,err=pcall(function()
			kind=m.addon.kind=="RAID" and "raid" or "party"
			diff=kind=="raid" and 3 or m.challengeID and 3 or 2
			advance(2)
			R:StartCombat(m,0,false)
			if m.inCombat then count=count+1 end
			R:EndCombat(m,true)
		end)
		if not ok then
			errors=errors+1
			if errors<16 then print("FAIL",m.id,err) end
		end
	end
end
print("TEST openings",count,"timers",timers,"bars",#log,"errors",errors)
-- DBM registers the Uldaman encounter 468 only for Horde.
local extra = faction == "Horde" and 1 or 0
assert((R.mods["468"] ~= nil) == (extra == 1))
assert(restricted and errors==0 and count==486+extra and timers==1668 and #R.AddOns==31 and #R.list==511+extra)
