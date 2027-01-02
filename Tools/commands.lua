local L = BigWigsAPI:GetLocale("BigWigs")
wipe(playedSounds)
SlashCmdList.bw("test")
assert(#playedSounds==1 and playedSounds[1][1]:find("Alarm.ogg",1,true))
for i=1,5 do advance(1) end
assert(#playedSounds==6)
SlashCmdList.bw("test")
SlashCmdList.bw("stop")
assert(#playedSounds==7)
advance(6)
assert(#playedSounds==7)
BigWigsLoader.db.profile.sound=false
SlashCmdList.bw("test")
advance(6)
assert(#playedSounds==7)
BigWigsLoader.db.profile.sound=true
SlashCmdList.bw("stop")
do
	local wipeDB=BigWigs:GetPlugin("Wipe").db.profile
	assert(wipeDB.wipeSound=="None")
	wipeDB.wipeSound="BigWigs: Alert"
	wipe(playedSounds)
	BigWigs:SendMessage("BigWigs_OnBossWipe",R.mods.Loken.bw,true)
	assert(#playedSounds==0)
	BigWigs:SendMessage("BigWigs_OnBossWipe",R.mods.Loken.bw)
	assert(#playedSounds==1 and playedSounds[1][1]:find("Alert.ogg",1,true))
	wipeDB.wipeSound="None"
end
local owners = {}
BigWigsLoader.RegisterMessage(owners, "BigWigs_StartBar", function(_, owner)
	owners[owner.moduleName] = owner
end)
local function left(owner, text)
	local m = assert(owners[owner], owner)
	return owners.Bars and owners.Bars:GetBarTimeLeft(m,text) or R.mods.Loken.bw.BarTimeLeft(m,text)
end
SlashCmdList.pull("")
assert(left("Pull", L.pull) == 10)
advance(1)
assert(left("Pull", L.pull) == 9)
SlashCmdList.pull("0")
assert(left("Pull", L.pull) == 0)
SlashCmdList.pull("5")
for i=1,5 do advance(1) end
assert(left("Pull", L.pull) == 0)
SlashCmdList["break"]("2")
assert(left("Break", L.breakBar) == 120)
SlashCmdList["break"]("0")
assert(left("Break", L.breakBar) == 0 and not BigWigs3DB.breakTime)
SlashCmdList.localbar("1:05 Timer")
assert(left("Bars", L.localTimer..": Timer") == 65)
SlashCmdList.localbar("0 Timer")
assert(left("Bars", L.localTimer..": Timer") == 0)
SlashCmdList.raidbar("1m Prepare")
assert(left("Bars", "Tester: Prepare") == 60)
SlashCmdList.raidbar("0 Prepare")
assert(left("Bars", "Tester: Prepare") == 0)
local oldGroup, oldSize, oldName, oldLead = IsInGroup, GetNumGroupMembers, UnitName, UnitIsGroupLeader
function IsInGroup() return true end
function GetNumGroupMembers() return 2 end
function UnitName(unit) if unit == "party1" then return "Partner" end return oldName(unit) end
function UnitIsGroupLeader(unit) return unit == "party1" end
SlashCmdList.raidbar("12 Blocked")
assert(left("Bars", "Tester: Blocked") == 0)
fire("CHAT_MSG_ADDON","DBMv4-Pizza","18\tPrepare","WHISPER","Partner")
fire("CHAT_MSG_ADDON","DBMv4-Pizza","18\tPrepare","PARTY","Other")
assert(left("Bars","Partner: Prepare") == 0)
fire("CHAT_MSG_ADDON","DBMv4-Pizza","18\tPrepare","PARTY","Partner")
assert(left("Bars","Partner: Prepare") == 18)
fire("CHAT_MSG_ADDON","DBMv4-Pizza","0\tPrepare","PARTY","Partner")
assert(left("Bars","Partner: Prepare") == 0)
fire("CHAT_MSG_ADDON","DBMv4-PT","11\t602","PARTY","Partner")
assert(left("Pull",L.pull)==11)
fire("CHAT_MSG_ADDON","DBMv4-PT","0","PARTY","Partner")
assert(left("Pull",L.pull)==0)
function UnitIsGroupLeader(unit) return unit == "player" end
SlashCmdList.raidbar("30 Group")
assert(sent[1]=="DBMv4-Pizza" and sent[2]=="30\tGroup" and sent[3]=="PARTY")
SlashCmdList.raidbar("0 Group")
SlashCmdList.pull("10")
assert(sent[1]=="DBMv4-PT" and sent[2]=="10")
SlashCmdList.pull("0")
IsInGroup,GetNumGroupMembers,UnitName,UnitIsGroupLeader=oldGroup,oldSize,oldName,oldLead
BigWigsLoader.UnregisterMessage(owners, "BigWigs_StartBar")
print("TEST group commands OK")
