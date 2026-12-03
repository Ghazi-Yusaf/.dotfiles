-- ⌘§ (Command + §): Show/Toggle VSCode Terminal
hs.hotkey.bind({"cmd"}, "§", function()
  local vscode = hs.application.get("com.microsoft.VSCode")

  if vscode and vscode:isFrontmost() then
    -- VS Code is the frontmost app, so either show the terminal, or hide it if already open
    hs.eventtap.keyStroke({"ctrl", "alt", "cmd"}, "y")
  else
    -- VSCode is not the frontmost app, so wait up to 5 seconds for VS Code to open and focus the terminal
    hs.application.open("com.microsoft.VSCode", 5, true)
    hs.eventtap.keyStroke({"ctrl", "alt", "cmd"}, "t")
  end
end)

-- Focuses KeePassXC on open, and minimises KeePassXC when switching apps.
local kpxc = "KeePassXC"

kpxcFilter = hs.window.filter.new(false):setAppFilter(kpxc, {allowRoles = '*'})
kpxcFilter:subscribe(hs.window.filter.windowVisible, function(win)
  if not win:isStandard() then win:focus() end
end)

kpxcWatcher = hs.application.watcher.new(function(name, event, app)
  if name == kpxc and event == hs.application.watcher.deactivated then
    for _, win in ipairs(app:allWindows()) do
      if win:isStandard() then win:minimize() end
    end
  end
end)
kpxcWatcher:start()
