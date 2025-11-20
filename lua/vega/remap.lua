local nnoremap = require("vega.keymap").nnoremap
local inoremap = require("vega.keymap").inoremap
local nmap = require("vega.keymap").nmap
local xnoremap = require("vega.keymap").xnoremap

inoremap("jj", "<Esc>")
inoremap("<C-t>", "<C-r>+")

nnoremap("≤", "<cmd>vertical resize -5<CR>")
nnoremap("≥", "<cmd>vertical resize +5<CR>")
nnoremap("<A-Up>", "<cmd>resize -5<CR>")
nnoremap("<A-Down>", "<cmd>resize +5<CR>")

nnoremap("<leader>pv", "<cmd>Oil<CR>")
nnoremap("<C-e>", ":source ~/.config/nvim/init.lua<CR>")

nnoremap("<leader>cf", "<cmd>let @+ = expand('%:p')<CR>", { desc = "Copy file path" })
nnoremap("<leader>cn", "<cmd>let @+ = expand('%:t')<CR>", { desc = "Copy file name" })

nnoremap("<leader>ff", "<cmd>Telescope find_files<CR>")
nnoremap("<leader>fh", "<cmd>Telescope find_files hidden=true<CR>")
nnoremap("<leader>fb", "<cmd>Telescope file_browser<CR>")
nnoremap("<leader>df", "<cmd>Telescope lsp_definitions<CR>")
nnoremap("<leader>rf", "<cmd>Telescope lsp_references<CR>")
nnoremap("<leader>lg", "<cmd>Telescope live_grep<CR>")

nnoremap("<leader>tt", "<cmd>:tabnew<cr>")
nnoremap("<leader>tq", "<cmd>:tabc<cr>")
nnoremap("<leader>tn", "<cmd>:tabn<cr>")
nnoremap("<leader>tp", "<cmd>:tabp<cr>")

nnoremap("<leader>db", "<cmd>:DBUI<cr>")

nnoremap("<leader>va", "<cmd>:Vista nvim_lsp<cr>")
nnoremap("<leader>vc", "<cmd>:Vista!!<cr>")

nnoremap("<leader>hh", "<cmd>:lua require('harpoon.ui').toggle_quick_menu()<CR>")
nnoremap("<leader>hm", "<cmd>:lua require('harpoon.mark').add_file()<CR>")
nnoremap("<leader>hn", "<cmd>:lua require('harpoon.ui').nav_next()<CR>")
nnoremap("<leader>hp", "<cmd>:lua require('harpoon.ui').nav_prev()<CR>")

nnoremap("<C-d>", "<C-d>zz")
nnoremap("<C-u>", "<C-u>zz")
nnoremap("<C-b>", "<C-^>")
nnoremap("<leader>o", "o<esc>")
nnoremap("<leader>O", "O<esc>")
nnoremap("x", '"_x')
nnoremap("dw", 'vb"_d')

-- Paste over selection without yanking deleted text
xnoremap("p", '"_dP')

nnoremap("<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>")
nnoremap("K", "<cmd>lua vim.lsp.buf.hover()<CR>")
nnoremap("<C-f>", "<cmd>:FormatWithLspFallback<CR>")

nnoremap("<leader>t", "<cmd>:lua vim.diagnostic.open_float()<CR>")

nnoremap("<leader>gs", "<cmd>Gitsigns preview_hunk<CR>")
nnoremap("<leader>ga", "<cmd>Gitsigns preview_hunk_inline<CR>")
nnoremap("<leader>gr", "<cmd>Gitsigns reset_hunk<CR>")
nnoremap("<leader>gp", "<cmd>Gitsigns prev_hunk<CR>")
nnoremap("<leader>gn", "<cmd>Gitsigns next_hunk<CR>")
nnoremap("<leader>gq", "<cmd>Git difftool<CR>")

nnoremap("[w", "<cmd>:copen<CR>")
nnoremap("[q", "<cmd>:cclose<CR>")
nnoremap("[a", "<cmd>:cnext<CR>")
nnoremap("[d", "<cmd>:cprev<CR>")

nnoremap("<F5>", ":lua require'dap'.continue()<CR>")
nnoremap("<F10>", ":lua require'dap'.step_over()<CR>")
nnoremap("<F11>", ":lua require'dap'.step_into()<CR>")
nnoremap("<F12>", ":lua require'dap'.step_out()<CR>")
nnoremap("<leader>b", ":lua require'dap'.toggle_breakpoint()<CR>")
nnoremap("<leader>B", ":lua require'dap'.set_breakpoint(vim.fn.input('[Breakpoint condition > ]')<CR>")
nnoremap("<leader>dr", ":lua require'dap'.repl.open()<CR>")

nnoremap("<leader>dui", ":lua require'dapui'.toggle()<CR>")
nnoremap("<leader>B", ":lua require'dap'.set_breakpoint(vim.fn.input('[Breakpoint condition > ]')<CR>")
nnoremap("<leader>dr", ":lua require'dap'.repl.open()<CR>")

nnoremap("<leader>dui", ":lua require'dapui'.toggle()<CR>")
nnoremap("<leader>B", ":lua require'dap'.set_breakpoint(vim.fn.input('[Breakpoint condition > ]')<CR>")
nnoremap("<leader>dr", ":lua require'dap'.repl.open()<CR>")

nnoremap("<leader>dui", ":lua require'dapui'.toggle()<CR>")
nnoremap("<leader>B", ":lua require'dap'.set_breakpoint(vim.fn.input('[Breakpoint condition > ]')<CR>")
nnoremap("<leader>dr", ":lua require'dap'.repl.open()<CR>")

nnoremap("<leader>dui", ":lua require'dapui'.toggle()<CR>")
nnoremap("<leader>B", ":lua require'dap'.set_breakpoint(vim.fn.input('[Breakpoint condition > ]')<CR>")
nnoremap("<leader>dr", ":lua require'dap'.repl.open()<CR>")

nnoremap("<leader>dui", ":lua require'dapui'.toggle()<CR>")
nnoremap("<leader>B", ":lua require'dap'.set_breakpoint(vim.fn.input('[Breakpoint condition > ]')<CR>")
nnoremap("<leader>dr", ":lua require'dap'.repl.open()<CR>")

nnoremap("<leader>dui", ":lua require'dapui'.toggle()<CR>")
nnoremap("<C-g>", ":Git<CR>")

-- only set ctrl l and h if the buffer is a diff buffer

-- vim.api.nvim_create_autocmd("BufWinEnter", {
-- 	callback = function(args)
-- 		-- Defer to next event loop tick
-- 		vim.defer_fn(function()
-- 			if vim.api.nvim_win_get_option(0, "diff") then
-- 				vim.keymap.del("n", "<C-l>")
-- 				vim.keymap.set(
-- 					"n",
-- 					"<leader>h",
-- 					":diffget //2<CR>",
-- 					{ buffer = args.buf, desc = "Get diff from right" }
-- 				)
-- 				vim.keymap.set("n", "<leader>l", ":diffget //3<CR>", { buffer = args.buf, desc = "Get diff from left" })
-- 				vim.notify("<leader>-L and <leader>-H for diffget are now enabled")
-- 			end
-- 		end, 50) -- Delay 50ms
-- 	end,
-- })
