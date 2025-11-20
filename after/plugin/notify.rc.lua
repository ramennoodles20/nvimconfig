local status, notify = pcall(require, "notify")
if not status then
	return
end
require("notify").setup({
	background_colour = "#c815e8",
})
vim.notify = notify
