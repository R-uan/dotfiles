require "config.lazy"
require "config.theming"
require "config.keymaps"
require "config.lsp"

vim.opt.signcolumn = "yes"
vim.opt.statuscolumn = "%l%=%s"

vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

-- Let h/l and arrow keys cross line boundaries in every mode
-- (default `b,s` only covers Backspace/Space).
vim.opt.whichwrap:append "<,>,[,],h,l"

-- IDE-ish editor behavior
vim.opt.mouse          = "a"
vim.opt.clipboard      = "unnamedplus"
vim.opt.cursorline     = true
vim.opt.scrolloff      = 8
vim.opt.sidescrolloff  = 8
vim.opt.splitright     = true
vim.opt.splitbelow     = true
vim.opt.ignorecase     = true
vim.opt.smartcase      = true
vim.opt.undofile       = true
vim.opt.updatetime     = 250
vim.opt.timeoutlen     = 400
vim.opt.confirm        = true
vim.opt.list           = true
vim.opt.listchars      = { tab = "→ ", trail = "·", nbsp = "␣" }
