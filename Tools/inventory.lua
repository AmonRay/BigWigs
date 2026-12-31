-- Test process only. Observe the actual objects made by DBM constructors,
-- including calls that use computed IDs and aliases. The live client never
-- loads this file. Stage numbers and custom labels are not spell IDs.
local methods = BigWigs.Sirus.Module
local function observe(create)
	return function(m, ...)
		local obj = create(m, ...)
		if type(obj) == "table" and type(obj.spellId) == "number" and obj.spellId > 0
			and obj.kind ~= "custom" and obj.kind ~= "stage" and obj.kind ~= "prestage" then
			m.journal = m.journal or {}
			local id = obj.spellId
			local flags = m.journal[id] or {}
			m.journal[id] = flags
			local key = obj.timer and "timer" or obj.kind == "sound" and "sound"
				or obj.kind == "yell" and "yell" or "warning"
			flags[key] = true
		end
		return obj
	end
end
for name, fn in pairs(methods) do
	if name:match("^New") and type(fn) == "function" then methods[name] = observe(fn) end
end
