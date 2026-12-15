local config = require("dukh.config")

local M = {}

function M.setup(opts)
	config.setup(opts)
end

function M.load()
	local style = config.style

	local palette = require("dukh.palettes." .. style)
	local theme = require("dukh.themes." .. style)

	vim.cmd("highlight clear")

	if vim.fn.exists("syntax_on") then
		vim.cmd("syntax reset")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = "dukh"

	theme.setup(palette)
end

return M
