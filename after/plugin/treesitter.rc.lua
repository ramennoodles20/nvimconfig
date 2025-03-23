local status, ts = pcall(require, "nvim-treesitter.configs")
if (not status) then return end

ts.setup {
    indent = { enable = true },
    highlight = {
        enable = true,
        disable = { "help", "vimdoc" },
    },
    ensure_installed = {
        "tsx",
        "typescript",
        "toml",
        "json",
        "yaml",
        "css",
        "html",
        "lua",
        "python"
    },
    context_commentstring = {
        enable         = true,
        enable_autocmd = false,
    }
}

local parser_config = require "nvim-treesitter.parsers".get_parser_configs()
parser_config.tsx.filetype_to_parsername = { "javascript", "typescript.tsx" }

-- Customize variable highlighting
vim.api.nvim_set_hl(0, "@variable", {
    fg = "#399190",    -- Color (using Catppuccin as example)
    italic = false,    -- Make it italic
    bold = false,      -- No bold
    underline = false, -- No underline
})

-- For parameters specifically
vim.api.nvim_set_hl(0, "@variable.parameter", {
    fg = "#fab387", -- Different color for parameters
    italic = true,
    bold = true
})

-- For parameters specifically
vim.api.nvim_set_hl(0, "@variable.member", {
    fg = "#9c68e3", -- Different color for parameters
    italic = true,
    bold = false
})

vim.api.nvim_set_hl(0, "@module.python", {
    fg = "#917539",
})

-- For built-in variables
vim.api.nvim_set_hl(0, "@variable.builtin.python", {
    fg = "#f38ba8", -- Special color for built-ins like 'self'
    bold = true,
})
