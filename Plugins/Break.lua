-------------------------------------------------------------------------------
-- Module Declaration
--

local plugin, L = BigWigs:NewPlugin("Break")
if not plugin then return end

-------------------------------------------------------------------------------
-- Initialization
do
	function plugin:OnPluginEnable()

		self:RegisterMessage("BigWigs_PluginComm")


		local tbl = BigWigs3DB.breakTime
		if tbl then -- Break time present, resume it
			self:SimpleTimer(function() -- Timers aren't fully functional until 1 frame after loading is done, we need to make sure we're not in an initial loading screen
				self:SimpleTimer(function()
					local prevTime, seconds, nick, isDBM = tbl[1], tbl[2], tbl[3], tbl[4]
					local curTime = time()
					if curTime-prevTime >= seconds then
						BigWigs3DB.breakTime = nil
					else
						self:StartBreak(seconds-(curTime-prevTime), nick, isDBM, true)
					end
				end, 0)
			end, 0)
		end
	end
end

-------------------------------------------------------------------------------
-- Event Handlers
--

local IsEncounterInProgress = BigWigsLoader.IsEncounterInProgress
do
	local function Print60()
		plugin:SendMessage("BigWigs_Message", plugin, nil, L.breakMinutes:format(1), "yellow", "Interface\\Icons\\INV_Misc_Fork&Knife")
	end
	local function Print30()
		plugin:SendMessage("BigWigs_Message", plugin, nil, L.breakSeconds:format(30), "orange", "Interface\\Icons\\INV_Misc_Fork&Knife")
	end
	local function Print10()
		plugin:SendMessage("BigWigs_Message", plugin, nil, L.breakSeconds:format(10), "orange", "Interface\\Icons\\INV_Misc_Fork&Knife")
	end
	local function Print5()
		plugin:SendMessage("BigWigs_Message", plugin, nil, L.breakSeconds:format(5), "orange", "Interface\\Icons\\INV_Misc_Fork&Knife")
	end
	local function PrintFinished()
		plugin:SendMessage("BigWigs_Message", plugin, nil, L.breakFinished, "red", "Interface\\Icons\\INV_Misc_Fork&Knife")
		plugin:SendMessage("BigWigs_Sound", plugin, nil, "Long")
		BigWigs3DB.breakTime = nil
	end

	function plugin:StartBreak(seconds, nick, isDBM, reboot)
		if not reboot then
			if seconds > 0 and IsEncounterInProgress() then return end
		end

		if BigWigs3DB.breakTime then
			self:CancelAllTimers()
			if seconds == 0 then
				BigWigs3DB.breakTime = nil
				BigWigs:Print(L.breakStopped:format(nick))
				plugin:SendMessage("BigWigs_StopBar", plugin, L.breakBar)
				plugin:SendMessage("BigWigs_StopBreak", plugin, seconds, nick, isDBM, reboot)
				return
			end
		elseif seconds == 0 then
			return
		end

		if not reboot then
			BigWigs3DB.breakTime = {time(), seconds, nick, isDBM}
		end

		BigWigs:Print(L.breakStarted:format(isDBM and "DBM" or "BigWigs", nick))

		if seconds > 30 then
			plugin:ScheduleTimer(Print30, seconds - 30)
		end
		if seconds > 10 then
			plugin:ScheduleTimer(Print10, seconds - 10)
		end
		if seconds > 5 then
			plugin:ScheduleTimer(Print5, seconds - 5)
		end
		plugin:ScheduleTimer(PrintFinished, seconds)

		if seconds > 119 then -- 2min
			plugin:ScheduleTimer(Print60, seconds - 60)
		end
		if seconds > 239 then -- 4min
			local half = seconds / 2
			local m = half % 60
			local halfMin = (half - m) / 60
			plugin:ScheduleTimer(function() self:SendMessage("BigWigs_Message", plugin, nil, L.breakMinutes:format(halfMin), "yellow", "Interface\\Icons\\INV_Misc_Fork&Knife") end, half + m)
		end

		plugin:SendMessage("BigWigs_Message", plugin, nil, seconds < 61 and L.breakSeconds:format(seconds) or L.breakMinutes:format(seconds/60), "green", "Interface\\Icons\\INV_Misc_Fork&Knife")
		if not reboot then
			plugin:SendMessage("BigWigs_Sound", plugin, nil, "Long")
		end
		plugin:SendMessage("BigWigs_StartBar", plugin, nil, L.breakBar, seconds, "Interface\\Icons\\INV_Misc_Fork&Knife")
		plugin:SendMessage("BigWigs_StartBreak", plugin, seconds, nick, isDBM, reboot, L.breakBar, "Interface\\Icons\\INV_Misc_Fork&Knife")
	end
end

function plugin:BigWigs_PluginComm(_, msg, seconds, sender)
	if msg == "Break" then self:StartBreak(seconds, sender) end
end

BigWigsAPI.RegisterSlashCommand("/break", function(input)
	if not plugin:IsEnabled() then BigWigs:Enable() end
	local minutes = tonumber(input)
	if not minutes or minutes < 0 or minutes > 60 or (minutes > 0 and minutes < 1) then
		BigWigs:Print(L.wrongBreakFormat)
		return
	end
	BigWigsLoader.SendGroupTimer("Break", math.floor(minutes * 60 + 0.5))
end)
