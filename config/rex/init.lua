-- Pane bindings migrated from config/wezterm/config/pane.lua.
-- Docs: https://www.superlogical.com/rex/docs/customize/keyboard-shortcuts

-- Open the command palette with Cmd+K instead of Cmd+Shift+P.
rex.unbind('cmd+shift+p', 'client.palette.toggle')
rex.bind('cmd+k', 'client.palette.toggle')

-- Clear the terminal while keeping Cmd+K for the command palette.
rex.bind('cmd+shift+k', 'com.superlogical.terminal.clear')

-- Split right/down using the current pane's shell context.
rex.bind('ctrl+\\', 'pane.split', { direction = 'right' })
rex.bind('ctrl+alt+\\', 'pane.split', { direction = 'down' })
rex.bind('cmd+w', 'pane.close')

-- Maximize/restore the active pane (overrides Rex's best-fit split shortcut).
rex.bind('cmd+enter', 'pane.zoom')

-- Vim-style navigation; stop at the layout edge rather than wrapping.
rex.bind('ctrl+h', 'pane.focus', { direction = 'left', wrap = false })
rex.bind('ctrl+j', 'pane.focus', { direction = 'down', wrap = false })
rex.bind('ctrl+k', 'pane.focus', { direction = 'up', wrap = false })
rex.bind('ctrl+l', 'pane.focus', { direction = 'right', wrap = false })

-- Move the active pane with Ctrl+Shift and vim-style directions.
rex.bind('ctrl+shift+h', 'pane.move', { direction = 'left' })
rex.bind('ctrl+shift+j', 'pane.move', { direction = 'down' })
rex.bind('ctrl+shift+k', 'pane.move', { direction = 'up' })
rex.bind('ctrl+shift+l', 'pane.move', { direction = 'right' })

-- Same directions as WezTerm. Rex measures amount as a percentage of the
-- split, whereas WezTerm uses terminal cells.
rex.bind('ctrl+-', 'pane.resize', { direction = 'left', amount = 5 })
rex.bind('ctrl+=', 'pane.resize', { direction = 'right', amount = 5 })
rex.bind('ctrl+alt+-', 'pane.resize', { direction = 'down', amount = 5 })
rex.bind('ctrl+alt+=', 'pane.resize', { direction = 'up', amount = 5 })
