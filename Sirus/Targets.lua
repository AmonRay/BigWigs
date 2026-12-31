-- Per-player lists used by Kalecgos and the Lich King. Durations come
-- from the corresponding frame sources in DBM_For_Sirus.
local R=BigWigs.Sirus
local M=R.Module
local width,height=226,19
local font="GameFontHighlightSmall"

local function paint(m,row)
	local color=m.Options.FrameClassColor and RAID_CLASS_COLORS[row.class]
	if color then row:SetStatusBarColor(color.r,color.g,color.b,0.82)
	else row:SetStatusBarColor(0.13,0.59,0.77,0.85) end
end

local function layout(m)
	local panel=m.targetPanel
	local up=m.Options.FrameUpwards
	panel:EnableMouse(not m.Options.FrameLocked)
	for i,row in ipairs(panel.rows) do
		row:ClearAllPoints()
		row:SetPoint(up and "BOTTOM" or "TOP",panel,up and "TOP" or "BOTTOM",0,(up and 1 or -1)*(1+(i-1)*(height+1)))
		paint(m,row)
	end
end

local function remove(panel,index)
	local row=table.remove(panel.rows,index)
	panel.byName[row.target]=nil
	row:Hide()
	panel.pool[#panel.pool+1]=row
end

local function update(panel,elapsed)
	panel.elapsed=panel.elapsed+elapsed
	if panel.elapsed<0.05 then return end
	panel.elapsed=0
	local now,changed=GetTime(),false
	for i=#panel.rows,1,-1 do
		local row=panel.rows[i]
		local left=row.expires-now
		if left<=0 then remove(panel,i) changed=true
		else
			row:SetValue(left)
			row.clock:SetText(math.ceil(left))
		end
	end
	if changed then layout(panel.owner) end
end

local function newPanel(m)
	local panel=CreateFrame("Frame",nil,UIParent)
	panel.owner,panel.elapsed,panel.rows,panel.pool,panel.byName=m,0,{},{},{}
	panel:SetSize(width,22)
	panel:SetFrameStrata("MEDIUM")
	panel:SetMovable(true)
	panel:SetClampedToScreen(true)
	panel:RegisterForDrag("LeftButton")
	panel:SetScript("OnDragStart",function(self)
		if not m.Options.FrameLocked then self:StartMoving() end
	end)
	panel:SetScript("OnDragStop",function(self)
		self:StopMovingOrSizing()
		local point,_,anchor,x,y=self:GetPoint()
		m.bw.db.profile.sirusPosition={point,anchor,x,y}
	end)
	local bg=panel:CreateTexture(nil,"BACKGROUND")
	bg:SetAllPoints()
	bg:SetTexture(0.03,0.06,0.11,0.94)
	local title=panel:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")
	title:SetPoint("CENTER")
	title:SetText(m.localization.miscStrings.FrameTitle or m.bw.displayName)
	panel:SetScript("OnUpdate",update)
	return panel
end

local function newRow(panel)
	local row=CreateFrame("StatusBar",nil,panel)
	row:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
	row:SetSize(width,height)
	local bg=row:CreateTexture(nil,"BACKGROUND")
	bg:SetAllPoints()
	bg:SetTexture(0.05,0.06,0.08,0.88)
	row.label=row:CreateFontString(nil,"OVERLAY",font)
	row.label:SetPoint("LEFT",row,"LEFT",5,0)
	row.label:SetWidth(width-43)
	row.label:SetJustifyH("LEFT")
	row.clock=row:CreateFontString(nil,"OVERLAY",font)
	row.clock:SetPoint("RIGHT",row,"RIGHT",-5,0)
	return row
end

function M:CreateFrame()
	if not self.targetDuration or not self.Options.ShowFrame then return end
	local panel=self.targetPanel or newPanel(self)
	self.targetPanel=panel
	panel:ClearAllPoints()
	local p=self.bw.db.profile.sirusPosition
	if p then panel:SetPoint(p[1],UIParent,p[2],p[3],p[4])
	else panel:SetPoint("CENTER",UIParent,"CENTER",240,self.id=="Kal" and 140 or -55) end
	layout(self)
	panel:Show()
end
function M:DestroyFrame()
	local panel=self.targetPanel
	if not panel then return end
	for i=#panel.rows,1,-1 do remove(panel,i) end
	panel:Hide()
end
function M:UpdateColors()
	if self.targetPanel then layout(self) end
end
M.ChangeFrameOrientation=M.UpdateColors
function M:AddEntry(name,group,class,icon)
	if not name or not self.targetDuration or not self.Options.ShowFrame then return end
	if self.id=="Kal" then class,group=group,nil end
	if not self.targetPanel or not self.targetPanel:IsShown() then self:CreateFrame() end
	local panel=self.targetPanel
	local row=panel.byName[name]
	if not row then
		row=table.remove(panel.pool) or newRow(panel)
		panel.byName[name]=row
		panel.rows[#panel.rows+1]=row
	end
	local prefix=icon and icon>0 and ("|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_%d:16|t "):format(icon) or ""
	row.target,row.class,row.expires=name,class,GetTime()+self.targetDuration
	row.label:SetText(prefix..name..(group and (" ("..group..")") or ""))
	row.clock:SetText(self.targetDuration)
	row:SetMinMaxValues(0,self.targetDuration)
	row:SetValue(self.targetDuration)
	row:Show()
	layout(self)
end
function M:RemoveEntry(name)
	local panel=self.targetPanel
	if not panel or not panel.byName[name] then return end
	for i,row in ipairs(panel.rows) do
		if row.target==name then remove(panel,i) layout(self) return end
	end
end
