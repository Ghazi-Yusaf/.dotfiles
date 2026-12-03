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

-- When the browser plugin opens KeePassXC, focus it
kpxc = hs.window.filter.new{KeePassXC = {allowRoles = '*', allowTitles = '^Unlock Database'}}
  :subscribe(hs.window.filter.windowVisible, function(popup) popup:focus() end)
