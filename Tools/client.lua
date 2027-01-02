-- Minimal Lua 5.1 model for interface 50400. No network or game connection.
frames={}
local methods={}
local mt={__index=methods}
function noop() end
function yes() return true end
function no() return false end
function methods:GetName() return self.name end
function methods:GetParent() return self.parent end
function methods:GetScript(k) return self.scripts[k] end
function methods:SetScript(k,f) self.scripts[k]=f end
function methods:RegisterEvent(k) self.events[k]=true end
function methods:UnregisterEvent(k) self.events[k]=nil end
function methods:UnregisterAllEvents() self.events={} end
function methods:Hide() if self.shown then self.shown=false if self.scripts.OnHide then self.scripts.OnHide(self) end end end
function methods:Show() self.shown=true end
function methods:IsShown() return self.shown end
function methods:GetFrameLevel() return 1 end
function methods:GetFont() return "Fonts\\FRIZQT__.TTF",12,"" end
function methods:GetShadowOffset() return 1,-1 end
function methods:GetShadowColor() return 0,0,0,1 end
function methods:GetTextColor() return 1,1,1 end
function methods:SetText(text) self.value=text end
function methods:GetText() return self.value end
function methods:GetWidth() return 200 end
function methods:GetHeight() return 20 end
function methods:GetEffectiveScale() return 1 end
function methods:GetPoint() return "CENTER",UIParent,"CENTER",0,0 end
function methods:GetCenter() return 100,200 end
function methods:GetScale() return 1 end
function methods:GetStringWidth() return 12 end
function methods:GetStringHeight() return 12 end
function methods:GetObjectType() return self.kind end
function methods:GetNumPoints() return 1 end
function methods:IsObjectType() return true end
function methods:IsPlaying() return false end
for name in ("SetFrameLevel SetFrameStrata SetWidth SetHeight SetSize SetPoint SetAllPoints SetTextColor SetTexture SetFont SetScale SetParent SetStatusBarTexture SetMinMaxValues SetValue SetStatusBarColor SetShadowColor SetShadowOffset SetJustifyH SetJustifyV SetWordWrap SetMaxLines SetTexCoord SetVertexColor SetAlpha SetBlendMode SetBackdrop SetBackdropColor SetBackdropBorderColor ClearAllPoints SetClampedToScreen SetMovable SetResizable SetMinResize SetMaxResize SetNormalTexture SetPushedTexture SetHighlightTexture SetNormalFontObject SetHighlightFontObject SetHitRectInsets SetDuration SetLooping SetEndDelay SetStartDelay SetChange SetOrder SetFontObject SetDrawLayer SetSpacing RegisterForClicks RegisterForDrag EnableMouse EnableMouseWheel RegisterUnitEvent Play Stop HookScript SetFormattedText SetFontHeight SetNonSpaceWrap SetToplevel SetID SetAttribute SetOwner"):gmatch("%S+") do methods[name]=noop end
function CreateFrame(kind,name,parent,template)
	local f=setmetatable({name=name,kind=kind,scripts={},events={},parent=parent,shown=true},mt)
	if name then _G[name]=f end
	if name and template=="UIDropDownMenuTemplate" then
		for _,suffix in ipairs({"Left","Middle","Right","Button","Text"}) do CreateFrame("Frame",name..suffix,f) end
	end
	frames[#frames+1]=f
	return f
end
for n in ("CreateTexture CreateFontString CreateAnimation CreateAnimationGroup GetNormalTexture GetHighlightTexture GetPushedTexture GetStatusBarTexture"):gmatch("%S+") do
	methods[n]=function(self) return CreateFrame(n,nil,self) end
end
for name in ("UIParent GameFontHighlightSmallOutline GameFontNormal GameFontNormalSmall GameFontHighlight GameTooltip Minimap RaidWarningFrame DEFAULT_CHAT_FRAME ChatFrame1 WorldMapFrame"):gmatch("%S+") do CreateFrame("Frame",name) end
WorldMapFrame:Hide()
function fire(event,...) for i=1,#frames do local f=frames[i] if f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f,event,...) end end end
now=100
function time() return math.floor(now) end
function advance(t)
	now=now+t
	for i=1,#frames do
		local f=frames[i]
		if f.shown and f.scripts.OnUpdate then f.scripts.OnUpdate(f,t) end
		if f.playing and f.scripts.OnLoop then f.scripts.OnLoop(f) end
	end
end
function GetTime() return now end
function geterrorhandler() return function(e) if not reported then reported={} end if not reported[e] then print("UIError:",e) reported[e]=true end error(e,2) end end
function securecallfunction(f,...) return f(...) end
function GetBuildInfo() return "5.4.8","18414","",50400 end
function GetLocale() return locale end
function GetRealmName() return "Reborn" end
function UnitName(u) if u=="player" then return "Tester" elseif u=="target" and npc then return "Boss" end end
function UnitClass() return "Mage","MAGE",8 end
function UnitRace() return "Human","Human",1 end
function UnitFactionGroup() return faction,faction end
function UnitGroupRolesAssigned() return "DAMAGER" end
function UnitGUID(u) if u=="player" then return "0x0000000000000001" elseif u=="target" and npc then return string.format("0xF13%05X00000001",npc) end end
function UnitExists(u) return UnitGUID(u)~=nil end
function UnitIsUnit(a,b) return a==b end
function UnitAffectingCombat() return fighting end
function UnitHealthMax() return 100000 end
UnitHealth=UnitHealthMax
function GetNumGroupMembers() return 0 end
GetNumSubgroupMembers=GetNumGroupMembers
function GetCurrentMapAreaID() return map or 0 end
function GetRealZoneText() return zone end
function GetInstanceInfo() return zone or "Capital",kind or "none",diff or 0,"",size or 0,0,false,instance or 0 end
function GetSpellInfo(id) return "Spell"..tostring(id),"","Icon"..tostring(id),id==53142 and 10000 or 3000,0,40 end
function GetSpellLink(id) return GetSpellInfo(id) end
function GetSpellCooldown() return 0,0,1 end
function UnitLevel() return 80 end
function GetCVar() return "1" end
function GetCVarBool() return false end
function GetAddOnMetadata() return "sirus-reborn" end
function CopyTable(t) local o={} for k,v in pairs(t) do o[k]=type(v)=="table" and CopyTable(v) or v end return o end
function wipe(t) for k in pairs(t) do t[k]=nil end return t end
table.wipe=wipe
bit={band=band,lshift=lshift,bor=bor}
for name in ("GetTimePreciseSec UnitSex UnitPower UnitPowerMax UnitThreatSituation GetNumWorldStateUI GetNumAddOns GetSpecialization GetRaidRosterInfo GetQuestLogTitle GetGossipOptions GetItemInfo GetPlayerMapPosition GetRaidTargetIndex UnitCastingInfo GetSpecializationRole GetNumTalents UnitBuff UnitDebuff UnitAura GetSpellDescription SetMapToCurrentZone SendChatMessage SendAddonMessage SetRaidTarget PlaySoundFile RegisterAddonMessagePrefix hooksecurefunc GetAddOnInfo CancelUnitBuff GetCurrentRegion GetAddOnEnableState GetBindingKey GetScreenWidth GetScreenHeight"):gmatch("%S+") do _G[name]=noop end
for name in ("UnitIsPlayer IsSpellKnown IsLoggedIn IsInRaid IsInGroup UnitIsDeadOrGhost UnitIsGroupLeader UnitIsGroupAssistant IsEncounterInProgress IsAddOnLoaded UnitIsDead InCombatLockdown UnitInVehicle IsInInstance UnitInRaid UnitInParty IsPlayerSpell IsItemInRange IsAltKeyDown IsControlKeyDown IsShiftKeyDown IsInGuild"):gmatch("%S+") do _G[name]=no end
UnitIsConnected=yes
SlashCmdList={} RAID_CLASS_COLORS={MAGE={r=1,g=1,b=1,colorStr="ffffffff"}}
LOCALIZED_CLASS_NAMES_MALE={MAGE="Mage"} LOCALIZED_CLASS_NAMES_FEMALE=LOCALIZED_CLASS_NAMES_MALE
MISCELLANEOUS="Misc" UNKNOWN="Unknown" STANDARD_TEXT_FONT="font" NORMAL_FONT_COLOR={r=1,g=1,b=1}
floor,ceil,max,min,abs,format,time,date,random=math.floor,math.ceil,math.max,math.min,math.abs,string.format,os.time,os.date,math.random
tinsert,tremove,sort,strsub,strmatch,strlower,strfind,gsub,strlenutf8,strupper,strlen=table.insert,table.remove,table.sort,string.sub,string.match,string.lower,string.find,string.gsub,string.len,string.upper,string.len
function strsplit(sep,s) local t={} for a in s:gmatch("[^"..sep.."]+") do t[#t+1]=a end return unpack(t) end
function strtrim(s) return (s:gsub("^%s+",""):gsub("%s+$","")) end
string.trim=strtrim
function strjoin(sep,...) return table.concat({...},sep) end

UISpecialFrames={} StaticPopupDialogs={} InterfaceOptionsFramePanelContainer=UIParent
for k in ("SAY YELL GUILD_CHAT OFFICER_CHAT RAID RAID_WARNING PARTY INSTANCE_CHAT GROUP DEFAULT NONE COMBAT DUNGEONS CLOSE RESET ACCEPT CANCEL ENABLE DISABLE ALWAYS NEVER OKAY SOUND WARNING CHAT_MSG_SAY GENERAL UNKNOWNOBJECT"):gmatch("%S+") do _G[k]=k end
GetChannelList=noop GetNumChatWindows=GetNumGroupMembers NUM_CHAT_WINDOWS=0 GetChatWindowInfo=noop GetAddOnMetadata=function(a,k) if k=="Version" then return "sirus-reborn" end end
for k in ("PALADIN SHAMAN DRUID HUNTER WARRIOR PRIEST DEATHKNIGHT MONK ROGUE WARLOCK"):gmatch("%S+") do RAID_CLASS_COLORS[k]=RAID_CLASS_COLORS.MAGE end
methods.GetVertexColor=methods.GetTextColor methods.SetSmoothing=noop methods.SetToFinalAlpha=noop methods.SetAlpha=noop methods.SetOrder=noop methods.SetDesaturated=noop methods.SetGradientAlpha=noop
methods.GetOwner=noop methods.GetAlpha=methods.GetScale methods.IsVisible=methods.IsShown methods.SetShown=function(s,v) s.shown=v end methods.GetLeft=methods.GetWidth methods.GetTop=methods.GetHeight
function tContains(t,v) for _,x in pairs(t) do if x==v then return true end end end
function tDeleteItem(t,v) for n,x in ipairs(t) do if x==v then table.remove(t,n) return end end end
function UnitDetailedThreatSituation() return false,0,0,0,0 end
for k in ("SetValueStep SetObeyStepOnDrag SetScrollChild SetVerticalScroll SetHorizontalScroll SetScrollOffset SetClipsChildren SetNormalAtlas SetPushedAtlas SetDisabledTexture SetDisabledFontObject SetHighlightFontObject Enable Disable SetOrientation SetThumbTexture SetThumbTexture SetAutoFocus SetTextInsets SetMaxLetters SetMultiLine SetNumeric SetCursorPosition ClearFocus SetFocus SetIndentedWordWrap SetButtonState UnlockHighlight LockHighlight StartMoving StopMovingOrSizing SetBlendMode SetHyperlinksEnabled SetColorTexture SetFontObject SetScrollChild SetJustifyH EnableKeyboard Raise SetResizable SetUserPlaced SetClampRectInsets SetID SetResizeBounds SetScrollStep"):gmatch("%S+") do methods[k]=noop end
function methods:GetValue() return 0 end methods.GetMinMaxValues=function() return 0,1 end methods.GetVerticalScroll=methods.GetValue methods.GetHorizontalScroll=methods.GetValue methods.GetVerticalScrollRange=methods.GetValue methods.GetHorizontalScrollRange=methods.GetValue methods.IsEnabled=yes methods.GetID=methods.GetValue
FONT_COLOR_CODE_CLOSE="|r" NORMAL_FONT_COLOR_CODE="|cffffffff" HIGHLIGHT_FONT_COLOR_CODE=NORMAL_FONT_COLOR_CODE RED_FONT_COLOR_CODE=NORMAL_FONT_COLOR_CODE GREEN_FONT_COLOR_CODE=NORMAL_FONT_COLOR_CODE
function string:split(s) return strsplit(self,s) end
function GetSpecializationInfo() return 62 end
function GetSpecialization() return 1 end
function GetInventorySlotInfo() return 10 end GetInventoryItemLink=noop function GetNumSpellTabs() return 0 end GetSpellTabInfo=noop GetSpellBookItemName=noop GetSpellBookItemInfo=noop UnitCanAttack=no UnitCanAssist=yes IsSpellInRange=noop CheckInteractDistance=no
methods.RegisterCustomEvent=methods.RegisterEvent methods.UnregisterCustomEvent=methods.UnregisterEvent
HasPetSpells=noop
playedSounds={}
function PlaySoundFile(path,channel)
	playedSounds[#playedSounds+1]={path,channel}
	return true
end
function SendAddonMessage(...) sent={...} end
ClearOverrideBindings=noop SetOverrideBindingClick=noop
function methods:Play() self.playing=true end
function methods:Stop() self.playing=false end
methods.Pause=methods.Stop
function methods:IsPlaying() return self.playing end
function methods:GetTexture() return self.texture end
function methods:SetTexture(t) self.texture=t end
methods.GetFrameStrata=function() return "MEDIUM" end
methods.SetChecked=noop methods.GetChecked=no methods.SetDisabledFontObject=noop
methods.SetDrawLayer=noop methods.SetAlpha=noop methods.SetDisabledTexture=noop methods.SetTextInsets=noop
methods.GetFontString=methods.CreateFontString methods.SetPushedTextOffset=noop methods.SetNormalFontObject=noop methods.GetDisabledTexture=methods.CreateTexture methods.GetCheckedTexture=methods.CreateTexture methods.SetCheckedTexture=noop methods.SetDisabledCheckedTexture=noop methods.SetButtonState=noop methods.SetHighlightFontObject=noop
methods.SetFontString=noop methods.GetID=function() return 1 end methods.SetTextFontObject=noop methods.LockHighlight=noop methods.UnlockHighlight=noop PanelTemplates_SelectTab=noop PanelTemplates_DeselectTab=noop PanelTemplates_SetNumTabs=noop PanelTemplates_SetTab=noop PanelTemplates_TabResize=noop methods.SetHitRectInsets=noop
methods.IsOwned=no methods.SetShown=noop methods.GetTextHeight=methods.GetStringHeight methods.GetTextWidth=methods.GetStringWidth methods.SetTexCoord=noop methods.GetRegions=function(self) return self:CreateTexture(),self:CreateTexture(),self:CreateTexture() end
SetDesaturation=noop methods.GetChildren=function() end methods.GetNumChildren=function() return 0 end
