vim.pack.add({
	{ src = "https://github.com/ibhagwan/fzf-lua" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
}, { confirm = false })

local fzf = require("fzf-lua")

fzf.setup()

local map = vim.keymap.set

map("n", "<leader>ss", fzf.builtin, { desc = "fzf-lua" })
map("n", "<leader>sf", function()
	fzf.files({ hidden = true })
end, { desc = "files (all)" })
map("n", "<leader>sg", fzf.live_grep, { desc = "grep" })
map("n", "<leader>sn", function()
	fzf.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "config" })
map("n", "<leader><leader>", fzf.buffers, { desc = "buffers" })
