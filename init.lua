-- SOME REASONABLE ENOUGH DEFAULTS
vim.opt.number = true
vim.opt.undofile = true
-- tab width
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 0

-- LazyVim for plugin management https://lazy.folke.io/installation
require("config.lazy")

-- Remaps for Copilot
-- Use Ctrl+J to accept suggestions
vim.keymap.set("i", "<C-J>", "copilot#Accept('\\<CR>')", { expr = true, replace_keycodes = false })
vim.g.copilot_no_tab_map = true

-- Use CTRL-L to accept just the next line
vim.keymap.set("i", "<C-K>", "<Plug>(copilot-accept-line)")
