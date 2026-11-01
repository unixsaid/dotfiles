vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Select a code action" })
vim.keymap.set("n", "<leader>cu", vim.lsp.buf.references, { desc = "List symbol references" })
vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, { desc = "Format buffer using LSP" })
vim.keymap.set("n", "<leader>cd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>cD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
vim.keymap.set("n", "<leader>ci", vim.lsp.buf.implementation, { desc = "Go to implementation" })
vim.keymap.set("n", "<leader>ct", vim.lsp.buf.type_definition, { desc = "Go to type definition" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client or not client:supports_method("textDocument/completion") then
			return
		end

		local chars = {}
		for i = 32, 126 do
			chars[#chars + 1] = string.char(i)
		end
		client.server_capabilities.completionProvider.triggerCharacters = chars

		vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
	end,
})
