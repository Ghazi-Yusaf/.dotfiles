-- ⌘§ (Command + §): Hide/Unhide WezTerm
hs.hotkey.bind({"cmd"}, "§", function()
  local wez = hs.application.find("WezTerm", true)
  if not wez then
    hs.application.launchOrFocus("WezTerm")
  else
    if wez:isFrontmost() then
      wez:hide()
    else
      wez:activate()
    end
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
