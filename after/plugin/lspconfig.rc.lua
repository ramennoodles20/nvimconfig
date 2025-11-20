local status, nvim_lsp = pcall(require, "lspconfig")
if not status then
	return
end
local protocol = require("vim.lsp.protocol")

local attatch_rename = function(client, bufnr)
	if client.server_capabilities.renameProvider then
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = bufnr })
		vim.notify("rename provider attatched")
	end
end

nvim_lsp.lua_ls.setup({
	on_attach = attatch_rename,
	settings = {
		Lua = {
			format = {
				enable = true,
				defaultConfig = {
					indent_style = "space",
					indent_size = "2",
				},
			},
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
		},
	},
})

nvim_lsp.pyright.setup({
	on_attach = attatch_rename,
	handlers = {
		["textDocument/publishDiagnostics"] = function() end,
	},
})

nvim_lsp.ruff.setup({
	on_attach = attatch_rename,
	filetypes = { "python", "py" },
})

nvim_lsp.terraformls.setup({
	on_attach = attatch_rename,
	filetypes = { "terraform", "tf", "terraform-vars" },
})

nvim_lsp.dockerls.setup({
	on_attach = attatch_rename,
})

nvim_lsp.docker_compose_language_service.setup({
	on_attach = attatch_rename,
	filetypes = { "yml", "yaml" },
})

nvim_lsp.html.setup({
	on_attach = attatch_rename,
})

nvim_lsp.bashls.setup({
	on_attach = attatch_rename,
})

nvim_lsp.ts_ls.setup({
	on_attach = function(client, bufnr)
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false
		client.server_capabilities.semanticTokensProvider = false
		attatch_rename(client, bufnr)
	end,
})

nvim_lsp.postgres_lsp.setup({})

nvim_lsp.groovyls.setup({
	on_attach = attatch_rename,
	cmd = {
		"java",
		"-jar",
		vim.fn.expand(
			"$HOME/.local/share/nvim/mason/packages/groovy-language-server/build/libs/groovy-language-server-all.jar"
		),
	},
})
