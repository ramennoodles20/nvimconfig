local status, telescope = pcall(require, "telescope")
if not status then
	return
end

local actions = require("telescope.actions")

local function telescope_buffer_dir()
	return vim.fn.expand("%:p:g")
end

local fb_actions = require("telescope").extensions.file_browser.actions

telescope.setup({
	defaults = {
		mappings = {
			n = {
				["q"] = actions.close,
			},
		},
	},
	pickers = {
		lsp_references = {
			include_declaration = false,
			include_current_line = false,
			fname_width = 50,
			trim_text = true,
			show_line = false,
		},
	},
	extensions = {
		file_browser = {
			theme = "dropdown",
			mappings = {
				["i"] = {
					["<C-w>"] = function()
						vim.cmd("normal vbd")
					end,
				},
				["n"] = {
					-- your custom normal mode mappings
					["N"] = fb_actions.create,
					["h"] = fb_actions.goto_parent_dir,
					["/"] = function()
						vim.cmd("startinsert")
					end,
				},
			},
		},
		fzf = {
			fuzzy = true, -- false will only do exact matching
			override_generic_sorter = true, -- override the generic sorter
			override_file_sorter = true, -- override the file sorter
			case_mode = "smart_case", -- or "ignore_case" or "respect_case" the default case_mode is "smart_case"
		},
	},
})

telescope.load_extension("file_browser")
telescope.load_extension("fzf")
telescope.load_extension("notify")
