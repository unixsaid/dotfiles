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
