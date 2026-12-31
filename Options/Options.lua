-- MoP AceConfig host for the live plugin option tables and encounter toggles.
local _,ns=...
local R=BigWigs.Sirus
local ru=GetLocale()=="ruRU"
local dialog=LibStub("AceConfigDialog-3.0")
local registry=LibStub("AceConfigRegistry-3.0")
local opts,anchors={},false
local function group(name,order)
	return {type="group",name=name,order=order,args={}}
end
local function move()
	anchors=not anchors
	BigWigs:SendMessage(anchors and "BigWigs_StartConfigureMode" or "BigWigs_StopConfigureMode")
end
local function test()
	if InCombatLockdown() then return end
	local m=R.mods.LordMarrowgar
	-- Use only DBM-defined durations, with a different owner for previews.
	if not m or m.inCombat then return end
	BigWigs:SendMessage("BigWigs_StopBars",opts)
	BigWigs:SendMessage("BigWigs_Message",m.bw,false,m.bw.displayName,"yellow")
	for _,t in ipairs(m.timers) do
		if t.kind=="cast" or t.kind=="active" then
			BigWigs:SendMessage("BigWigs_StartBar",opts,t.key,R.format(t.pattern),t.timer,BigWigsLoader.GetSpellTexture(t.spellId))
		end
	end
end
opts.name="BigWigs_Preview"
local function encounter(m)
	local panel=group(m.bw.displayName)
	local function toggle(key, name, order)
		local t={type="toggle",name=name,order=order,width="full"}
		function t.get() return m.bw.db.profile.toggles[key]~=0 end
		function t.set(_,enable)
			local flags=m.bw.toggleDefaults[key]
			if flags==0 then flags=m.bw.toggleDisabled[key] end
			m.bw.db.profile.toggles[key]=enable and flags or 0
		end
		return t
	end
	for i,entry in ipairs(m.keys) do
		local key=entry[1]
		local label=m.labels[key]
		if m.roles[key] then label=label.." |cff999999("..m.roles[key]..")|r" end
		if key:find("^timer_") then label="|cff55cfff"..label.."|r" end
		panel.args["entry"..i]=toggle(key,label,i)
	end
	local function setting(key,rule)
		local label=rule.label
		if not label or label==key then
			local titles={
				ShowFrame=ru and "Показывать список целей" or "Show targets",
				FrameUpwards=ru and "Добавлять строки вверх" or "Grow upwards",
				FrameLocked=ru and "Закрепить окно" or "Lock frame",
				FrameClassColor=ru and "Цвета классов" or "Class colors",
			}
			label=titles[key] or key
		end
		return {type="toggle",width="full",name=label,order=rule.group=="frame" and 0 or 10000,
			get=function() return not not m.Options[key] end,
			set=function(_,value)
				m.bw.db.profile.sirusOptions[key]=value
				m:ApplySetting(key,value)
			end}
	end
	for key,rule in pairs(m.settings or {}) do panel.args["sirus_"..key]=setting(key,rule) end
	if m.targetDuration then
		panel.args.preview={type="execute",name=ru and "Показать или скрыть окно" or "Toggle frame preview",order=0.1,
			disabled=function() return m.inCombat or not m.Options.ShowFrame end,
			func=function()
				if m.targetPanel and m.targetPanel:IsShown() then m:DestroyFrame()
				else m:AddEntry(UnitName("player"),m.id=="Kal" and select(2,UnitClass("player")) or 1,select(2,UnitClass("player"))) end
			end}
	end
	return panel
end
function opts:Build()
	local root=group("BigWigs • sirus-reborn")
	local main=group("Sirus Reborn",0)
	main.args.test={type="execute",name=ru and "Проверить полосы" or "Test bars",func=test,order=1}
	main.args.anchors={type="execute",name=ru and "Переместить блоки" or "Toggle anchors",func=move,order=2}
	for key,label in pairs({roleFilter=ru and "Фильтр по специализации" or "Filter by specialization",sound=ru and "Звуки" or "Sounds",announce=ru and "Объявлять в чат" or "Chat announcements"}) do
		main.args[key]={type="toggle",name=label,order=3,
			get=function() return not not BigWigsLoader.db.profile[key] end,
			set=function(_,v) BigWigsLoader.db.profile[key]=v end}
	end
	main.args.legend={type="description",order=4,name=ru and "В списках боссов таймеры выделены голубым. Белым показаны предупреждения." or "Timers appear in blue and warnings in white."}
	root.args.main=main
	for name,pair in pairs(BigWigs:GetPluginOptions()) do
		if pair[1] then root.args[name]=pair[1] end
	end
	local raids,party=group(ru and "Рейды" or "Raids",10),group("LittleWigs",11)
	root.args.raids=raids
	for i,p in ipairs(R.AddOns) do
		local list=group(p.name,i)
		local parent=p.kind=="RAID" and raids or party
		for j,m in ipairs(p.modules) do
			if #m.keys>0 or m.settings then
				local tab=p.kind=="PARTY" and m.tab and p.subTabs[m.tab]
				local page=list
				if tab then
					local k="d"..m.tab
					list.args[k]=list.args[k] or group(tab,m.tab)
					page=list.args[k]
				end
				page.args["boss"..j]=encounter(m)
			end
		end
		if next(list.args) then parent.args["pack"..i]=list end
	end
	if next(party.args) then root.args.party=party end
	root.args.profiles=LibStub("AceDBOptions-3.0"):GetOptionsTable(BigWigsLoader.db)
	root.args.profiles.order=20
	self.config=root
	registry:RegisterOptionsTable("BigWigs",root)
end
function opts:IsOpen() return dialog.OpenFrames.BigWigs~=nil end
function opts:Close()
	BigWigs:SendMessage("BigWigs_StopConfigureMode")
	anchors=false
	dialog:Close("BigWigs")
end
function opts:Open()
	if not self.config then self:Build() end
	dialog:Open("BigWigs")
end
local function slash(input)
	if input=="test" then test()
	elseif input=="move" then move()
	elseif input=="stop" then BigWigs:SendMessage("BigWigs_StopBars",opts)
	elseif input=="status" then BigWigs:Print(("sirus-reborn • %d / %d • %s"):format(#R.AddOns,#R.list,R.zone or "?"))
	elseif opts:IsOpen() then opts:Close() else opts:Open() end
end
BigWigsAPI.RegisterSlashCommand("/bw",slash)
BigWigsAPI.RegisterSlashCommand("/bigwigs",slash)
BigWigsAPI.RegisterSlashCommand("/lw",slash)
local button=LibStub("LibDataBroker-1.1"):NewDataObject("BigWigs",{
	type="launcher",label="BigWigs",icon="Interface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid",
	OnClick=function(_,key) if key=="RightButton" then move() else slash("") end end,
	OnTooltipShow=function(tt) tt:AddLine("BigWigs • sirus-reborn") tt:AddLine("/bw  •  /bw move  •  /bw test") end,
})
BigWigsLoader.RegisterMessage(opts,"BigWigs_CoreEnabled",function()
	BigWigsIconDB=BigWigsIconDB or {}
	LibStub("LibDBIcon-1.0"):Register("BigWigs",button,BigWigsIconDB)
end)
BigWigsOptions=opts
