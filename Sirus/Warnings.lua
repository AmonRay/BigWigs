local R, C = BigWigs.Sirus, BigWigsLoader
local M, L = R.Module, R.L
local A = {}
A.__index = A
local colors = {"cyan","yellow","orange","red"}
local function notice(m,kind,spell,color,icon,default,special,detail)
	local custom = kind=="custom"
	local stage = kind=="stage" or kind=="prestage"
	local name = stage and spell or type(spell)=="number" and C.GetSpellName(spell) or spell
	local pattern
	if custom then
		pattern=m.localization.warnings[spell]
	elseif kind=="sound" or kind=="yell" then
		pattern=name
	else
		local templates = special and L.AUTO_SPEC_WARN_TEXTS or L.AUTO_ANNOUNCE_TEXTS
		local template=templates[kind] or "%s"
		if kind=="cast" and not special then detail=R.castTime(spell) end
		pattern=R.format(template, name or "?", detail)
	end
	pattern=tostring(pattern or "?")
	local option=custom and spell or (special and "SpecWarn" or "Warn")..tostring(spell)..kind
	if type(option)~="string" then option=tostring(option) end
	m.Options[option] = default~=false
	if kind~="yell" and kind~="sound" then
		if type(spell)=="number" and spell>0 and not stage and not custom then
			m.optionSpells=m.optionSpells or {}
			m.optionSpells[option]=spell
		end
		m:Option(option,pattern:gsub("%%[%d%$%.]*[sdf]","…"),default,special and "EMPHASIZE" or nil)
	end
	return setmetatable({mod=m,key=option,pattern=pattern,kind=kind,special=special,spellId=spell,
		combinedtext={}, color=colors[color] or "yellow", icon=R.iconFor(icon or (not stage and not custom and spell))},A)
end
function M:NewAnnounce(text,color,icon,default) return notice(self,"custom",text,color,icon,default) end
function M:NewSpecialWarning(text,default,_,_,_,_,_,texture,id)
	return notice(self,"custom",text,4,texture or id,default,true)
end
function M:NewPreWarnAnnounce(spell,time,color,icon,default)
	return notice(self,"prewarn",spell,color,icon,default,false,time)
end
function M:NewPhaseChangeAnnounce(color,icon) return notice(self,"stage","%s",color,icon) end
for method,kind in pairs({Spell="spell",Cast="cast",Count="count",End="ends",Fades="fades",Phase="stage",
	PrePhase="prestage",Soon="soon",Stack="stack",Target="target",TargetNoFilter="target",TargetCount="targetcount",You="you"}) do
	M["New"..method.."Announce"]=function(self,spell,color,icon,default)
		return notice(self,kind,spell,color,icon,default)
	end
end
for method in ("Adds AddsCustom Cast Close Count Defensive Dispel Dodge GTFO Interrupt InterruptCount KeepMove LookAway Move MoveAway MoveTo Reflect Run Soak Soon Spell Stack StopMove Switch Target TargetChange Taunt You"):gmatch("%S+") do
	local kind=method:lower()
	M["NewSpecialWarning"..method]=function(self,spell,default)
		return notice(self,kind,spell,4,nil,default,true)
	end
end
function M:NewSound(spell) return notice(self,"sound",spell) end
M.NewSoundClose,M.NewSoundSoon,M.NewSoundYou=M.NewSound,M.NewSound,M.NewSound
function M:NewYell(spell) return notice(self,"yell",spell) end
M.NewShortYell,M.NewShortFadesYell,M.NewYellMe=M.NewYell,M.NewYell,M.NewYell
function A:Show(...)
	if self.kind=="yell" then return self:Yell(...) end
	if self.kind=="sound" then return self:Play() end
	local bw=self.mod.bw
	bw:Message(self.key,self.color,R.format(self.pattern,...),self.icon)
	if self.special and C.db.profile.sound then
		bw:PlaySound(self.key,"alarm")
		self.played=GetTime()
	end
end
function A:Play()
	if C.db.profile.sound and (not self.played or GetTime()-self.played>0.15) then
		if self.kind=="sound" then self.mod.bw:PlaySound(false,"alert") else self.mod.bw:PlaySound(self.key,"alert") end
	end
end
function A:Yell(...) R.Chat(R.format(self.pattern,...),"SAY") end
function A:Schedule(delay,...) self.mod:Schedule(delay,self.Show,self,...) end
function A:ScheduleVoice(delay,...) self.mod:Schedule(delay,self.Play,self,...) end
function A:CancelVoice() self.mod:Unschedule(self.Play,self) end
function A:Countdown(duration)
	if not C.db.profile.announce then return end
	if duration>1000 then
		local expires=select(7,R:UnitDebuff("player",duration))
		if not expires then return end
		duration=expires-GetTime()
	end
	for i=1,3 do if duration>i then self.mod:Schedule(duration-i,R.Chat,tostring(i),"SAY") end end
end
function A:Cancel()
	self.mod:Unschedule(self.Show,self)
	self.mod:Unschedule(self.Flush,self)
	self:CancelVoice()
	self.targets=nil
	self.mod.combined[self]=nil
end
function A:Flush()
	local list=self.targets
	self.targets=nil
	self.mod.combined[self]=nil
	if list then self:Show(table.concat(list,", ")) end
end
function A:CombinedShow(delay,name)
	if not self.targets then
		self.targets=wipe(self.combinedtext)
		self.mod.combined[self]=true
		self.mod:Schedule(delay,self.Flush,self)
	end
	self.targets[#self.targets+1]=tostring(name or "?")
end
