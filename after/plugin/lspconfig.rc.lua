local status, nvim_lsp = pcall(require, 'lspconfig')
if (not status) then return end
local protocol = require('vim.lsp.protocol')


local on_attach = function(client, bufnr)
    if client.server_capabilities.documentFormattingProvider then
        vim.api.nvim_command [[augroup Format]]
        vim.api.nvim_command [[autocmd! * <<buffer>>]]
        vim.api.nvim_command [[autocmd BufWritePre <buffer> lua vim.lsp.buf.format()]]
        vim.api.nvim_command [[augroup END]]
    end
    if client.server_capabilities.renameProvider then
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = bufnr })
    end
end

nvim_lsp.lua_ls.setup {
    on_attach = on_attach,
    settings = {
        Lua = {
            format = {
                enable = true,
                defaultConfig = {
                    indent_style = "space",
                    indent_size = "2",
                }
            },
            diagnostics = {
                globals = { 'vim' }
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false
            }
        }
    }
}

nvim_lsp.pyright.setup {
    handlers = {
        ['textDocument/publishDiagnostics'] = function() end
    }
}

nvim_lsp.ruff.setup {
    on_attach = on_attach,
    filetypes = { "python", "py" }
}

nvim_lsp.terraformls.setup {
    on_attach = on_attach,
    filetypes = { "terraform", "tf", "terraform-vars" }
}

nvim_lsp.dockerls.setup {
    on_attach = on_attach,

}

nvim_lsp.docker_compose_language_service.setup {
    on_attach = on_attach,
    filetypes = { "yml", "yaml" }
}

nvim_lsp.html.setup {
    on_attach = on_attach
}

nvim_lsp.bashls.setup {
    on_attach = on_attach
}

nvim_lsp.ts_ls.setup {
    on_attach = function(client, bufnr)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
        client.server_capabilities.semanticTokensProvider = false
        on_attach(client, bufnr)
    end,
}
