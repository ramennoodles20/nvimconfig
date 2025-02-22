local status, saga = pcall(require, 'lspsaga')
if (not status) then return end

saga.setup {
    server_filetype_map = {},
    lightbulb = {
        enable = true,
        virtual_text = true
    }
}


local opts = { noremap = true, silent = true }
vim.keymap.set('n', '<C-n>', '<Cmd>Lspsaga diagnostic_jump_next<cr>', opts)
vim.keymap.set('n', '<C-p>', '<Cmd>Lspsaga diagnostic_jump_prev<cr>', opts)
vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
vim.keymap.set('n', 'gd', '<Cmd>Lspsaga finder<cr>', opts)
vim.keymap.set('i', '<C-.>', '<Cmd>Lspsaga signature_help<cr>', opts)
vim.keymap.set('n', 'gp', '<Cmd>Lspsaga peek_definition<cr>', opts)
vim.keymap.set('n', 'rn', '<Cmd>Lspsaga rename<cr>', opts)
