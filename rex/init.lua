-- REX Nvim Navigator
require("rex-navigator").setup()

-- TMUX Bindings
rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("ctrl+space>n", "client.tab.next")
rex.bind("ctrl+space>p", "client.tab.previous")
-- % and " on a US layout
rex.bind("ctrl+space>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+space>-", "pane.split", { direction = "down" })
rex.bind("ctrl+space>z", "pane.zoom")
rex.bind("ctrl+space>x", "pane.close")

-- Press Ctrl+space twice to send one to the terminal
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
