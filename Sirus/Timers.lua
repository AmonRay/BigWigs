-- DBM_For_Sirus timer semantics on the BigWigs 434 bar and countdown APIs.
local R, C = BigWigs.Sirus, BigWigsLoader
local M, L = R.Module, R.L
local T = {}
T.__index = T

local function variance(value)
	if type(value) == "string" then
		local low, high = value:match("^v([%d%.]+)%-([%d%.]+)$")
		if low then return tonumber(high), tonumber(low) end
	end
end
local function suffix(...)
	local id = ""
	for i=1,select("#",...) do id = id.."\t"..tostring(select(i,...)) end
	return id
end
function R.format(template,...)
	local ok, text = pcall(string.format,template,...)
	if ok then return text end
	local args, i = {...},0
	return (template:gsub("%%(%d*)%$?[%d%.]*[dfs]",function(n)
		i=i+1
		return tostring(args[tonumber(n) or i] or "?")
	end))
end
local function iconFor(value)
	if not value or type(value) == "number" and value <= 8 then return "INV_Misc_QuestionMark" end
	if type(value) == "string" and value:find("DBM%-Core") then return "Spell_Nature_TimeStop" end
	return value
end
R.iconFor = iconFor
local function castTime(spell)
	-- 5.4 GetSpellInfo exposes milliseconds at index 4. Some Sirus builds
	-- provide the Wrath tuple. The portal compensates for player haste.
	local function ms(id)
		local _,_,_,cast,_,_,legacy = GetSpellInfo(id)
		if type(legacy)=="number" and legacy ~= id and legacy > 0 then return legacy end
		return tonumber(cast)
	end
	local base=ms(53142)
	return (ms(spell) or 1000) / (base and base>0 and base/10 or 1000)
end
R.castTime = castTime
local function new(m,kind,duration,...)
	if (kind=="cast" or kind=="castsource") and type(duration)=="number" and duration>1000 then
		return new(m,kind,castTime(duration),duration,...)
	end
	local spell,text,default,option,color,texture,inline,keep,voice,voiceMax = ...
	local label
	if kind=="custom" then
		label = m.localization.timers[spell]
		texture, spell, voice, voiceMax = text, nil, keep, voice
	elseif kind=="berserk" or kind=="combat" then
		local enrage = kind=="berserk"
		duration = duration or (enrage and 600 or 10)
		label = text and m.localization.timers[text] or (enrage and L.GENERIC_TIMER_BERSERK or L.GENERIC_TIMER_COMBAT)
		texture,default,spell = default or (enrage and 28131 or "Ability_Warrior_OffensiveStance"),nil,nil
		if not enrage then voice,voiceMax=1,5 end
	else
		local name = type(spell)=="number" and C.GetSpellName(spell) or spell
		label = type(text)=="string" and m.localization.timers[text] or R.format(L.AUTO_TIMER_TEXTS[kind] or "%s",name or "")
	end
	if type(label)~="string" then label=tostring(spell or kind) end
	local high,low = variance(duration)
	local index = #m.timers+1
	local key = "timer_"..index
	local isCount = kind=="cdcount" or kind=="nextcount"
	local obj = setmetatable({mod=m, kind=kind, spellId=spell, key=key, icon=iconFor(texture or spell),
		timer=high or duration, minTimer=low, pattern=label, active={}, phases={}, isCount=isCount,
		voice=voice, voiceMax=voiceMax}, T)
	local title = label:gsub("%%[%d%$%.]*[sdf]", "…")
	m:Option(key,title,default,voice and voice~=0 and "COUNTDOWN" or nil)
	if type(voiceMax)=="number" and voiceMax>0 then
		m.countdownStart=m.countdownStart or {}
		m.countdownStart[key]=voiceMax
	end
	m.timers[index]=obj
	return obj
end
for constructor,kind in pairs({
	Timer="custom", TargetTimer="target", CastTimer="cast", CastSourceTimer="castsource",
	BuffActiveTimer="active", BuffFadesTimer="fades", CDTimer="cd", CDCountTimer="cdcount",
	CDSpecialTimer="cdspecial", NextTimer="next", NextCountTimer="nextcount", PhaseTimer="stage",
	RPTimer="roleplay", AddsTimer="adds", AddsCustomTimer="addscustom", AITimer="ai",
	CombatTimer="combat", BerserkTimer="berserk",
}) do
	M["New"..constructor] = function(self, ...) return new(self,kind,...) end
end

function T:Learn(duration)
	local now = GetTime()
	if duration <= 5 then
		if self.phases[duration] then return self.phases[duration] end
		self.pending,self.since=duration,now
		return
	end
	if self.pending then
		self.phases[self.pending]=now-self.since
		self.pending=nil
	elseif self.last and now-self.last>5 then
		self.shortest = math.min(self.shortest or math.huge, now-self.last)
	end
	self.last=now
	return self.shortest
end
function T:Stop(...)
	local all = select("#",...)==0
	local id = suffix(...)
	for k,bar in pairs(self.active) do
		if all or k == id then
			self.mod.bw:StopBar(bar.text)
			self.active[k] = nil
		end
	end
end
function T:Start(value,...)
	local high,low=variance(value)
	if value and type(value)~="number" and not high then return self:Start(nil,value,...) end
	if not high then
		if value and value>0 then high=value
		else
			high=self.timer+(value or 0)
			low=self.minTimer and math.max(0,self.minTimer+(value or 0))
		end
	end
	if self.kind=="ai" then high=self:Learn(high) end
	if not high or high<=0 then return end
	local id = suffix(...)
	local text = R.format(self.pattern,...)
	local guid = ...
	if R:IsNonPlayableGUID(guid) then text=text.." ["..guid:sub(-4).."]" end
	if low then text=text..(" (%g–%g)"):format(low,high) end
	if self.isCount then self:Stop() elseif self.active[id] then self:Stop(...) end
	local now=GetTime()
	for k,bar in pairs(self.active) do if bar.expires<=now then self.active[k]=nil end end
	self.active[id]={text=text,expires=now+high,total=high}
	local bw=self.mod.bw
	bw:Bar(self.key, high, text, self.icon)
	if self.kind=="berserk" then
		for _,n in ipairs({600,300,180,60,30,10}) do
			if high>n and (n~=600 or high>660) then self.mod:Schedule(high-n,self.Warn,self,n) end
		end
	end
end
T.Show=T.Start
function T:Warn(n)
	self.mod.bw:Message(self.key,"red",self.pattern.." — "..BigWigsAPI.SecondsToTime(n),self.icon)
end
function T:Schedule(delay,...) return self.mod:Schedule(delay,self.Start,self,...) end
function T:Unschedule(...) self.mod:Unschedule(self.Start,self,...) end
function T:Cancel(...)
	self:Stop(...)
	self:Unschedule(...)
	self.mod:Unschedule(self.Warn,self)
end
function T:Restart(value,...)
	if self.isCount then self:Cancel() else self:Cancel(...) end
	self:Start(value,...)
end
function T:GetRemaining(...)
	local bar=self.active[suffix(...)]
	return bar and math.max(0,bar.expires-GetTime()) or 0
end
function T:IsStarted(...) return self:GetRemaining(...)>0 end
function T:GetTime(...)
	local bar=self.active[suffix(...)]
	local left=self:GetRemaining(...)
	if left==0 then return 0,0 end
	return bar.total-left,bar.total
end
function T:Update(elapsed,total,...)
	local id=suffix(...)
	total=total or (self.active[id] and self.active[id].total) or self.timer
	self:Stop(...)
	if total<=elapsed then return end
	self:Start(total-elapsed,...)
	if self.active[id] then self.active[id].total=total end
end
function T:AddTime(sec,...)
	local elapsed,total=self:GetTime(...)
	self:Update(elapsed,total+sec,...)
end
function T:RemoveTime(sec,...) self:AddTime(-sec,...) end
function T:DelayUntilCastEnds(sec,...)
	local left=self:GetRemaining(...)
	if left>0 and left<sec then self:AddTime(sec-left,...) end
end
function T:UpdateIcon(icon) self.icon=iconFor(icon) end
function T:UpdateName(name)
	self.pattern=name
	if self:IsStarted() then self:Update(self:GetTime()) end
end
function T:SetColor() end
function M:Stop()
	self:DestroyFrame()
	self:ClearIcons()
	self:Unschedule()
	for notice in pairs(self.combined) do notice.targets=nil end
	wipe(self.combined)
	for _,timer in ipairs(self.timers) do
		timer:Stop()
		timer.last,timer.pending=nil,nil
	end
	self.bw:SendMessage("BigWigs_StopBars",self.bw)
end

-- Cross-boss achievement and respawn bars use their own lifetime.
local extras={}
function R.Bars:GetBar(name)
	local b=extras[name]
	if b and b.expires>GetTime() then return b end
	extras[name]=nil
end
function R.Bars:CancelBar(name)
	BigWigs:SendMessage("BigWigs_StopBar",R,name)
	extras[name]=nil
end
function R.Bars:CreateBar(duration,name,icon)
	if not duration or duration<=0 then return end
	local b={expires=GetTime()+duration}
	function b:Cancel() R.Bars:CancelBar(name) end
	extras[name]=b
	BigWigs:SendMessage("BigWigs_StartBar",R,false,name,duration,icon or "Interface\\Icons\\Spell_Nature_TimeStop")
	return b
end
function R:CreatePizzaTimer(...) return R.Bars:CreateBar(...) end
function R.Bars:Clear()
	for name in pairs(extras) do self:CancelBar(name) end
end
