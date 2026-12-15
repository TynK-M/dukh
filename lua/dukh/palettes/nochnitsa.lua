local M = {
	-- Core
	bg = "#2A1725",
	fg = "#B8B0B9",
	muted = "#848484",

	-- Accents
	accent = "#864099",
	secondary = "#AF47D5",

	-- Syntax
	keyword = "#AC70BC",
	punctuation = "#AC70BC",
	macro = "#AC70BC",
	string = "#A3C99A",
	func = "#A9C7E8",
	type = "#829FC5",
	constant = "#C69B5B",
	comment = "#89818A",
	error = "#D98291",
	operator = "#848484",

	-- Editor
	cursor = "#848484",
	cursor_line = "#30202C",
	cursor_column = "#30202C",
	selection = "#493044",
	line_number = "#89818A",
	current_line_number = "#B8B0B9",
	nontext = "#848484",
	whitespace = "#848484",
	sign_column = "#89818A",

	-- Search
	search = "#79452B",
	inc_search = "#C69B5B",
	cur_search = "#C69B5B",
	substitute = "#C69B5B",

	-- Matching
	match_paren_fg = "#AC70BC",
	match_paren_bg = "#30202C",

	-- Floating windows
	float_bg = "#2A1725",
	float_border = "#89818A",
	float_title = "#AC70BC",

	-- Completion menu
	completion_bg = "#2A1725",
	completion_fg = "#B8B0B9",
	completion_selected_bg = "#30202C",
	completion_selected_fg = "#B8B0B9",
	completion_scrollbar_bg = "#30202C",
	completion_thumb_bg = "#89818A",
	completion_kind = "#A9C7E8",
	completion_extra = "#89818A",

	-- Statusline
	statusline_bg = "#30202C",
	statusline_fg = "#B8B0B9",
	statusline_inactive_bg = "#2A1725",
	statusline_inactive_fg = "#89818A",
	statusline_mode_bg = "#AC70BC",
	statusline_mode_fg = "#2A1725",

	-- NvimTree
	nvimtree_fg = "#B8B0B9",
	nvimtree_bg = "#2A1725",
	nvimtree_folder = "#829FC5",
	nvimtree_folder_icon = "#829FC5",
	nvimtree_opened_folder = "#829FC5",
	nvimtree_root = "#89818A",
	nvimtree_indent = "#89818A",

	-- Git
	git_added = "#A3C99A",
	git_changed = "#C69B5B",
	git_deleted = "#D98291",

	-- Diagnostics
	diagnostic_error = "#D98291",
	diagnostic_warning = "#C69B5B",
	diagnostic_info = "#A9C7E8",
	diagnostic_hint = "#A3C99A",

	-- LSP references
	lsp_reference = "#30202C",
	lsp_reference_write = "#30202C",
}

return M
