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
local function stopPreview()
	BigWigs:SendMessage("BigWigs_StopBars",opts)
	BigWigs:SendMessage("BigWigs_StopCountdown",opts,"preview")
end
local function test()
	if InCombatLockdown() then return end
	local m=R.mods.LordMarrowgar
	-- Use only DBM-defined durations, with a different owner for previews.
	if not m or m.inCombat then return end
	stopPreview()
	if BigWigsLoader.db.profile.sound then
		BigWigs:SendMessage("BigWigs_Sound",opts,false,"alarm")
		BigWigs:SendMessage("BigWigs_StartCountdown",opts,nil,"preview",5.5)
	end
	BigWigs:SendMessage("BigWigs_Message",m.bw,false,m.bw.displayName,"yellow")
	for _,t in ipairs(m.timers) do
		if t.kind=="cast" or t.kind=="active" or t.kind=="cd" then
			BigWigs:SendMessage("BigWigs_StartBar",opts,t.key,(t.spellId and BigWigsLoader.GetSpellName(t.spellId) or R.format(t.pattern)).." · "..t.timer.."s",t.timer,BigWigsLoader.GetSpellTexture(t.spellId))
		end
	end
end
opts.name="BigWigs_Preview"
local panels={}
local function encounter(m)
	local panel=group(m.bw.displayName)
	panels[m]=panel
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
		if label then label=label:gsub("%$spell:(%d+)",function(id) return BigWigsLoader.GetSpellName(tonumber(id)) end) end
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
			disabled=function() return rule.group=="mark" and not BigWigsLoader.db.profile.mark end,
			desc=rule.group=="aura" and (ru and "В бою появляется подсказка. Вне боя эффект снимается автоматически." or "Warn in combat. Remove the buff automatically out of combat.") or nil,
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
	main.args.mark={type="toggle",width="full",order=3,
		name=ru and "Расставлять рейдовые метки" or "Assign raid markers",
		desc=ru and "Только для лидера и помощников. Выбор способностей доступен в настройках босса." or "Requires leader or assistant. Choose abilities in each encounter.",
		get=function() return not not BigWigsLoader.db.profile.mark end,
		set=function(_,value)
			BigWigsLoader.db.profile.mark=value
			if not value then for _,m in ipairs(R.list) do m:ClearIcons() end end
		end}
	for key,label in pairs({roleFilter=ru and "Фильтр по специализации" or "Filter by specialization",sound=ru and "Звуки" or "Sounds",announce=ru and "Объявлять в чат" or "Chat announcements"}) do
		main.args[key]={type="toggle",name=label,order=3,
			get=function() return not not BigWigsLoader.db.profile[key] end,
			set=function(_,v) BigWigsLoader.db.profile[key]=v end}
	end
	root.args.main=main
	-- Use InnK widgets when available, otherwise keep AceGUI's stock selector.
	local function widgets(node)
		if node.itemControl and not LibStub("AceGUI-3.0"):GetWidgetVersion(node.itemControl) then node.itemControl=nil end
		if node.dialogControl=="BigWigsSharedDropdown" then node.dialogControl=nil end
		for _,opt in pairs(node.args or {}) do widgets(opt) end
	end
	for name,pair in pairs(BigWigs:GetPluginOptions()) do
		if pair[1] then widgets(pair[1]) end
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
	local general=group("BigWigs")
	for key,node in pairs(root.args) do
		if key~="raids" and key~="party" then general.args[key]=node end
	end
	registry:RegisterOptionsTable("BigWigs",general)
end

-- BigWigs 434 Options/Options.lua. Reborn's DBM packs supply the zone tree
-- and option keys in place of load-on-demand encounter addons.
local AceGUI=LibStub("AceGUI-3.0")
local L=BigWigsAPI:GetLocale("BigWigs")
local configFrame,lastTabSelected
local selected,expanded={},{}
local tiers={
	AQ20=1,AQ40=1,BWL=1,MC=1,ZG=1,Azeroth=1,
	BlackTemple=2,Gruul=2,Hyjal=2,Karazhan=2,Magtheridon=2,Outland=2,
	Serpentshrine=2,Sunwell=2,TheEye=2,ZulAman=2,
	["Party-Classic"]=1,["Party-BC"]=2,["Party-WotLK"]=3,
	SirusKeys=4,TolGarodePrison=4,WorldBoss=4,WorldEvents=4,
}
local function zones(party)
	local tree,lookup={},{}
	for i,title in ipairs({ru and "Классика" or "Classic","Burning Crusade","Wrath of the Lich King","Sirus"}) do
		tree[i]={value="t"..i,text=title,children={}}
	end
	for i,p in ipairs(R.AddOns) do
		if (p.kind~="RAID")==party then
			local key=p.modId:sub(5)
			for _,m in ipairs(p.modules) do
				if panels[m] then
					local tab=(p.kind=="PARTY" or key=="ChamberOfAspects") and m.tab
					local tier=key=="ChamberOfAspects" and tab==3 and 4 or tiers[key] or 3
					local id=i.."-"..(tab or 0)
					if not lookup[id] then
						local title=tab and p.subTabs[tab] or p.name
						if key=="SirusKeys" then title=title.." +" end
						local list=tree[tier].children
						list[#list+1]={text=title,value=id}
						lookup[id]={}
					end
					table.insert(lookup[id],m)
				end
			end
		end
	end
	for i=#tree,1,-1 do
		if #tree[i].children==0 then table.remove(tree,i)
		else table.sort(tree[i].children,function(a,b) return a.text<b.text end) end
	end
	return tree,lookup
end

local function abilities(m)
	local rows,byKey={},{}
	local function add(id,key,opt)
		local groupKey=id or key
		local row=byKey[groupKey]
		if not row then
			row={id=id,name=id and BigWigsLoader.GetSpellName(id) or opt.name,entries={}}
			rows[#rows+1]=row
			byKey[groupKey]=row
		end
		table.insert(row.entries,opt)
	end
	local args=panels[m].args
	for i,entry in ipairs(m.keys) do
		local key=entry[1]
		local id=m.optionSpells and m.optionSpells[key]
		local idx=tonumber(key:match("^timer_(%d+)$"))
		local timer=idx and m.timers[idx]
		if timer and timer.kind~="stage" then id=timer.spellId end
		add(type(id)=="number" and id>0 and id or nil,key,args["entry"..i])
	end
	for key,opt in pairs(args) do
		if key:match("^sirus_") or key=="preview" then add(nil,key,opt) end
	end
	return rows
end

local function showToggleOptions(scroll,m)
	scroll:ReleaseChildren()
	scroll:PauseLayout()
	for _,row in ipairs(abilities(m)) do
		local first=row.entries[1]
		if first.type=="execute" then
			local btn=AceGUI:Create("Button")
			btn:SetText(first.name)
			btn:SetFullWidth(true)
			btn:SetDisabled(first.disabled())
			btn:SetCallback("OnClick",first.func)
			scroll:AddChild(btn)
		else
			local check=AceGUI:Create("CheckBox")
			check:SetLabel("|cffffd100"..row.name.."|r")
			check:SetRelativeWidth(0.82)
			local desc=row.id and BigWigsLoader.GetSpellDescription(row.id)
			if row.id then check:SetImage(BigWigsLoader.GetSpellTexture(row.id),0.07,0.93,0.07,0.93) end
			if not desc or desc=="" then desc=first.desc or first.name end
			check:SetDescription(desc)
			local function refresh()
				local count=0
				for _,opt in ipairs(row.entries) do if opt.get() then count=count+1 end end
				check:SetTriState(count>0 and count<#row.entries)
				if count>0 and count<#row.entries then check:SetValue(nil) else check:SetValue(count>0) end
			end
			refresh()
			check:SetDisabled(first.disabled and first.disabled() or false)
			local details={}
			check:SetCallback("OnValueChanged",function(_,_,v)
				for i,opt in ipairs(row.entries) do
					opt.set(nil,v==true)
					if details[i] then details[i]:SetValue(opt.get()) end
				end
				refresh()
			end)
			scroll:AddChild(check)
			local more=AceGUI:Create("Button")
			more:SetText(expanded[row.entries[1]] and "<<" or ">>")
			more:SetRelativeWidth(0.17)
			more:SetCallback("OnClick",function()
				expanded[first]=not expanded[first]
				showToggleOptions(scroll,m)
			end)
			scroll:AddChild(more)
			if expanded[first] then
				if row.id then
					local label=AceGUI:Create("Label")
					label:SetText("    "..L.optionsKey:format(row.id))
					label:SetFullWidth(true)
					scroll:AddChild(label)
				end
				for i,opt in ipairs(row.entries) do
					local child=AceGUI:Create("CheckBox")
					child:SetLabel("    "..opt.name)
					child:SetFullWidth(true)
					child:SetValue(opt.get())
					child:SetDisabled(opt.disabled and opt.disabled() or false)
					child:SetCallback("OnValueChanged",function(_,_,v) opt.set(nil,v) refresh() end)
					scroll:AddChild(child)
					details[i]=child
				end
			end
		end
	end
	scroll:ResumeLayout()
	scroll:DoLayout()
end

local function onTabGroupSelected(widget,_,value)
	widget:ReleaseChildren()
	lastTabSelected=value
	if value=="options" then
		local container=AceGUI:Create("SimpleGroup")
		container:SetFullHeight(true)
		container:SetFullWidth(true)
		widget:AddChild(container)
		dialog:Open("BigWigs",container)
		return
	end
	local tree,lookup=zones(value=="littlewigs")
	if not tree[1] then return end
	local group=AceGUI:Create("TreeGroup")
	group:SetLayout("Flow")
	group:SetFullWidth(true)
	group:SetFullHeight(true)
	group:SetTreeWidth(210,true)
	group:SetTree(tree)
	widget:AddChild(group)
	local function selectZone(self,_,path)
		local list=lookup[path:match("[^\001]+$")]
		if not list then return end
		self:ReleaseChildren()
		local head=AceGUI:Create("Heading")
		head:SetText(L.selectEncounter)
		head:SetRelativeWidth(0.45)
		self:AddChild(head)
		local dropdown=AceGUI:Create("Dropdown")
		dropdown:SetRelativeWidth(0.54)
		local names,order={},{}
		for i,m in ipairs(list) do names[i]=m.bw.displayName order[i]=i end
		dropdown:SetList(names,order)
		self:AddChild(dropdown)
		local scroll=AceGUI:Create("ScrollFrame")
		scroll:SetLayout("Flow")
		scroll:SetFullWidth(true)
		scroll:SetFullHeight(true)
		self:AddChild(scroll)
		local function choose(_,_,i)
			selected[value]={path,i}
			dropdown:SetValue(i)
			scroll:SetScroll(0)
			showToggleOptions(scroll,list[i])
		end
		dropdown:SetCallback("OnValueChanged",choose)
		local old=selected[value]
		choose(nil,nil,old and old[1]==path and old[2] or 1)
	end
	group:SetCallback("OnGroupSelected",selectZone)
	local old=selected[value]
	group:SelectByValue(old and old[1] or tree[1].value.."\001"..tree[1].children[1].value)
end

function opts:IsOpen() return configFrame~=nil end
function opts:Close()
	if configFrame then configFrame:Hide() end
end
function opts:Open()
	if configFrame then return end
	if not self.config then self:Build() end
	local bw=AceGUI:Create("Frame")
	configFrame=bw
	bw:SetTitle("BigWigs")
	bw:SetStatusText(" BigWigs 434  •  sirus-reborn")
	bw:SetWidth(858)
	bw:SetHeight(660)
	bw:EnableResize(false)
	bw:SetLayout("Flow")
	bw:SetCallback("OnClose",function(widget)
		configFrame=nil
		self.tabs=nil
		if anchors then move() end
		BigWigs:SendMessage("BigWigs_CloseGUI")
		AceGUI:Release(widget)
	end)
	local intro=AceGUI:Create("Label")
	intro:SetFullWidth(true)
	intro:SetText(L.introduction)
	bw:AddChild(intro)
	local function button(text,fn)
		local btn=AceGUI:Create("Button")
		btn:SetRelativeWidth(0.5)
		btn:SetText(text)
		btn:SetCallback("OnClick",fn)
		bw:AddChild(btn)
	end
	button(ru and "Задать положение индикаторов оповещений" or "Toggle anchors",move)
	button(L.testBarsBtn,test)
	local tabs=AceGUI:Create("TabGroup")
	tabs:SetLayout("Flow")
	tabs:SetFullWidth(true)
	tabs:SetFullHeight(true)
	local items={{text=L.options,value="options"},{text=L.raidBosses,value="bigwigs"}}
	if self.config.args.party then items[3]={text=L.dungeonBosses,value="littlewigs"} end
	tabs:SetTabs(items)
	tabs:SetCallback("OnGroupSelected",onTabGroupSelected)
	self.tabs=tabs
	bw:AddChild(tabs)
	tabs:SelectTab(lastTabSelected or "options")
	bw:Show()
	BigWigs:SendMessage("BigWigs_OpenGUI")
end
-- Exercise the installed MoP frame, animation driver and AceTimer together.
-- Keep the diagnostic bar distinct from active encounter and preview bars.
local checking
function opts:Check()
	if checking or InCombatLockdown() then return end
	local m=R.mods.LordMarrowgar
	if not m or m.inCombat then return end
	local timer
	for _,t in ipairs(m.timers) do
		if t.spellId==69076 and t.kind=="active" then timer=t break end
	end
	if not timer or not GetSpellInfo(69076) then
		BigWigs:Print(ru and "Недоступны данные заклинания 69076" or "Missing spell data for 69076")
		return
	end
	local label=(ru and "Проверка — " or "Check — ")..GetSpellInfo(69076)
	local total=timer.timer
	local count=0
	for _,boss in ipairs(R.list) do count=count+#boss.timers end
	checking=true
	BigWigs:SendMessage("BigWigs_StartBar",m.bw,false,label,total,BigWigsLoader.GetSpellTexture(69076))
	local before=m.bw:BarTimeLeft(label)
	BigWigsLoader.CTimerAfter(1.5,function()
		checking=false
		local after=m.bw:BarTimeLeft(label)
		BigWigs:SendMessage("BigWigs_StopBar",m.bw,label)
		local ok=before>0 and after>0 and after<before and m.bw:BarTimeLeft(label)==0
		local result=ok and "|cff30e08dOK|r" or "|cffff4444FAIL|r"
		local template=ru and "%s • пакетов %d • модулей %d • таймеров %d • полоса %.1f → %.1f"
			or "%s • packs %d • modules %d • timers %d • bar %.1f → %.1f"
		BigWigs:Print(template:format(result,#R.AddOns,#R.list,count,before,after))
		self.lastCheck=ok
	end)
end
local function slash(input)
	if input=="check" then opts:Check()
	elseif input=="test" then test()
	elseif input=="move" then move()
	elseif input=="stop" then stopPreview()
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
