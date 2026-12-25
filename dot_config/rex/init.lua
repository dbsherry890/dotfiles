-- Rex config, ported from ~/.tmux.conf. Docs: https://www.superlogical.com/rex/docs/
-- After editing: `rex config check` then `rex config reload` (Rex doesn't watch this file).
-- Look, mouse, fonts, tab bar and theme live in the app's Settings (Cmd+,), not here.
-- tmux-resurrect/continuum aren't needed: Rex restores sessions on its own.

local P = "ctrl+space>"   -- tmux-style prefix, same as tmux

-- Send Ctrl+Space through to the program (nvim completion, etc.): press it twice
rex.bind(P .. "ctrl+space", "pane.send_key", { key = "ctrl+space" })

-- Splits: prefix | and prefix -
rex.bind(P .. "shift+\\", "pane.split", { direction = "right" })
rex.bind(P .. "-",        "pane.split", { direction = "down" })

-- Tabs (tmux windows)
rex.bind(P .. "c", "client.tab.new")
rex.bind(P .. "n", "client.tab.next")
rex.bind(P .. "p", "client.tab.previous")
rex.bind(P .. "\\", "client.tab.previous")   -- tmux: last window (closest Rex has)
for i = 1, 9 do
  rex.bind(P .. tostring(i), "client.tab.goto", { index = i })
end

-- Panes
rex.bind(P .. "z", "pane.zoom")
rex.bind(P .. "m", "pane.zoom")
rex.bind(P .. "x", "pane.close")

-- Resize: prefix h/j/k/l nudges once; prefix shift+r enters a resize mode
-- (h/j/k/l repeat, = balances, escape exits), like tmux's `bind -r`.
for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind(P .. key, "pane.resize", { direction = dir, amount = 3 })
  rex.bind("resize/" .. key, "pane.resize", { direction = dir, amount = 3 })
end
rex.mode("resize", { exclusive = true })
rex.bind(P .. "shift+r", "client.mode.enter", { name = "resize" })
rex.bind("resize/=", "pane.balance")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("resize/enter", "client.mode.exit")

-- UNVERIFIED: focus pane with Alt+arrows (tmux: bind -n M-Left ...).
-- Rex documents rex.session.focus_direction but not its arguments. Uncomment,
-- then run `rex config check`; see `rex -C <client> actions` for built-ins.
-- for key, dir in pairs({ left = "left", right = "right", up = "up", down = "down" }) do
--   rex.bind("alt+" .. key, function() rex.session.focus_direction{ direction = dir }; return true end)
-- end
