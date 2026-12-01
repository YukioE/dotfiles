vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
require("keymaps")
require("autocmds")
require("lsp")

require("plugins.base16")
require("plugins.oil")
require("plugins.which-key")
require("plugins.telescope")
require("plugins.blink")
require("plugins.autopairs")
require("plugins.autotags")
require("plugins.lualine")
require("plugins.gitsigns")

-- vim.cmd("cd ~")

--vim.pack.update()

local ok, matugen = pcall(require, "matugen")
if ok then
	matugen.setup()
end

local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end
