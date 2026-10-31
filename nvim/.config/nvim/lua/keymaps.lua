-- This file does not include plugin-related keymaps

vim.keymap.set("n", "<leader>sd", vim.diagnostic.open_float, { desc = "Open diagnostic" })
vim.keymap.set("i", "<C-C>", function()
	vim.lsp.completion.get()
end)

vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Select a code action" })
vim.keymap.set("n", "<leader>cu", vim.lsp.buf.references, { desc = "List symbol references" })
vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, { desc = "Format buffer using LSP" })
vim.keymap.set("n", "<leader>cd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>cD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
vim.keymap.set("n", "<leader>ci", vim.lsp.buf.implementation, { desc = "Go to implementation" })
vim.keymap.set("n", "<leader>ct", vim.lsp.buf.type_definition, { desc = "Go to type definition" })

vim.keymap.set("n", "[b", vim.cmd.bprevious, { desc = "Go to previous buffer" })
vim.keymap.set("n", "]b", vim.cmd.bnext, { desc = "Go to next buffer" })
vim.keymap.set("n", "<leader>bd", vim.cmd.bdelete, { desc = "Close current buffer" })
vim.keymap.set("n", "<leader>bD", function()
	local current = vim.api.nvim_get_current_buf()

	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= current and vim.api.nvim_buf_is_loaded(buf) then
			vim.api.nvim_buf_delete(buf, {})
		end
	end
end, { desc = "Close all buffers except current" })
