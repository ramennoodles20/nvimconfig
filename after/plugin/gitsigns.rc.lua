local status, gitsigns = pcall(require, "gitsigns")
if (not status) then return end

gitsigns.setup({
    -- Optional config
    signs = {
        add          = { text = '│' },
        change       = { text = '│' },
        delete       = { text = '_' },
        topdelete    = { text = '‾' },
        changedelete = { text = '~' },
    },
    -- Enable line blame on hover
    current_line_blame = true,
})
