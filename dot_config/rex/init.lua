-- Migrated from iTerm2 (com.googlecode.iterm2.plist)

-- GlobalKeyMap
rex.bind("ctrl+cmd+left", "pane.focus_previous")
rex.bind("ctrl+cmd+right", "pane.focus_next")
rex.bind("shift+cmd+left", "client.tab.move", { direction = "backward" })
rex.bind("shift+cmd+right", "client.tab.move", { direction = "forward" })

-- Default profile Keyboard Map
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("delete", "pane.send_key", { key = "ctrl+d" })
rex.bind("alt+backspace", "pane.send_key", { key = "alt+backspace" })
