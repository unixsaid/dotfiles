-- Automatically disable search highlighting after 'updatetime' and when going to insert mode.
vim.cmd("packadd! nohlsearch")

vim.pack.add({
	"https://github.com/vague-theme/vague.nvim",

	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",

	"https://github.com/nvim-treesitter/nvim-treesitter",

	"https://github.com/stevearc/conform.nvim",

	"https://github.com/nvim-mini/mini.nvim",
})

-- vague.nvim

vim.cmd.colorscheme("vague")

-- mason.nvim

local mason = require("mason")

mason.setup({})

-- mason-lspconfig.nvim

local mason_lspconfig = require("mason-lspconfig")

mason_lspconfig.setup({})

-- nvim-treesitter

local nvim_treesitter = require("nvim-treesitter")

nvim_treesitter.setup({})

vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

-- conform.nvim

local conform_nvim = require("conform")

conform_nvim.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		html = { "superhtml" },
		php = { "pint" },
		zig = { "zigfmt" },
	},

	format_on_save = {
		timeout_ms = 500,
		lsp_fallback = true,
	},
})

-- mini.icons

local mini_icons = require("mini.icons")

mini_icons.setup({})

-- mini.tabline

local mini_tabline = require("mini.tabline")

mini_tabline.setup({})

-- mini.pick

local mini_pick = require("mini.pick")
local mini_pick_builtin = mini_pick.builtin

mini_pick.setup({})

vim.keymap.set("n", "<leader>ff", mini_pick_builtin.files, { desc = "Pick file" })
vim.keymap.set("n", "<leader>fg", mini_pick_builtin.grep, { desc = "Pick grep" })
vim.keymap.set("n", "<leader>fl", mini_pick_builtin.grep_live, { desc = "Pick grep live" })
vim.keymap.set("n", "<leader>fh", mini_pick_builtin.help, { desc = "Pick help" })
vim.keymap.set("n", "<leader>fb", mini_pick_builtin.buffers, { desc = "Pick buffers" })
vim.keymap.set("n", "<leader>fc", mini_pick_builtin.cli, { desc = "Pick CLI" })
vim.keymap.set("n", "<leader>fr", mini_pick_builtin.resume, { desc = "Resume last pick" })

-- mini.clue

local mini_clue = require("mini.clue")

mini_clue.setup({
	triggers = { { mode = { "n", "x" }, keys = "<Leader>" } },
	clues = {
		mini_clue.gen_clues.square_brackets(),
		mini_clue.gen_clues.builtin_completion(),
		mini_clue.gen_clues.g(),
		mini_clue.gen_clues.marks(),
		mini_clue.gen_clues.registers(),
		mini_clue.gen_clues.windows(),
		mini_clue.gen_clues.z(),
	},
	window = {
		delay = 100,
	},
})
