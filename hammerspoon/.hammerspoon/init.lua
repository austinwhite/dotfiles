local appBindings = {
	{ "1", "Ghostty" },
	{ "2", "Zed" },
	{ "0", "Google Chrome" },
}

local function focusApp(appName, frame)
	local app = hs.application.find(appName)
	if app then
		app:activate()
		app:unhide()
	else
		hs.application.launchOrFocus(appName)
		hs.timer.doAfter(1, function()
			local launchedApp = hs.application.find(appName)
			if launchedApp then
				local win = launchedApp:mainWindow()
				if win and frame then
					win:setFrame(frame)
				elseif win then
					win:maximize()
				end
			end
		end)
		return
	end

	local win = app:mainWindow()
	if win and frame then
		win:setFrame(frame)
	elseif win then
		win:maximize()
	end
end

local function bindAppHotkey(key, appName)
	hs.hotkey.bind({ "alt" }, key, function()
		focusApp(appName)
	end)
end

for _, binding in ipairs(appBindings) do
	local key, appName = binding[1], binding[2]
	if appName and appName ~= "" then
		bindAppHotkey(key, appName)
	end
end
