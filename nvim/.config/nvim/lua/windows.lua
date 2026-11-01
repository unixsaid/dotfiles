vim.keymap.set("n", "<leader>ws", vim.cmd.split, { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>wv", vim.cmd.vsplit, { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>wd", vim.cmd.close, { desc = "Close current window" })
vim.keymap.set("n", "<leader>wo", vim.cmd.only, { desc = "Close all windows except current" })

vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize +2<cr>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize -2<cr>", { desc = "Increase window width" })
vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })

vim.keymap.set("n", "<A-h>", "<C-w>h", { desc = "Focus left" })
vim.keymap.set("n", "<A-j>", "<C-w>j", { desc = "Focus down" })
vim.keymap.set("n", "<A-k>", "<C-w>k", { desc = "Focus up" })
vim.keymap.set("n", "<A-l>", "<C-w>l", { desc = "Focus right" })
