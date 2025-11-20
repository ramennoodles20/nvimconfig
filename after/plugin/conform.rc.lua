local status, conform = pcall(require, "conform")
if not status then
	return
end

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "black", "isort" },
		javascript = { "prettierd", "prettier", stop_after_first = true },
		typescript = { "prettierd", "eslint_d", stop_after_first = false },
		typescriptreact = { "prettierd", "eslint_d", stop_after_first = false },
		terraform = { "terraformls" },
		sql = { "sqlfmt" },
		json = { "jq" },
	},
	format_on_save = {
		lsp_fallback = true,
		async = false,
		timeout_ms = 3000,
	},
})

local function format_with_lsp_fallback()
	local success, result = conform.format({ async = false, lsp_fallback = true, timeout_ms = 3000 })
	if not success then
		print("falling back on lsp")
		vim.lsp.buf.format({ lsp_fallback = true, async = false, timeout_ms = 3000 })
	end
end

vim.api.nvim_create_user_command("FormatWithLspFallback", format_with_lsp_fallback, {})

vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		conform.format({ bufnr = args.buf })
	end,
})
