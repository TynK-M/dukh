local M = {}

function M.setup(p)
	vim.o.background = "dark"

	local highlights = {
		-- Editor
		Normal = { fg = p.fg, bg = p.bg },
		NormalNC = { fg = p.fg, bg = p.bg },
		NormalFloat = { fg = p.fg, bg = p.float_bg },
		FloatBorder = { fg = p.float_border, bg = p.float_bg },
		FloatTitle = { fg = p.keyword, bg = p.float_bg, bold = true },

		EndOfBuffer = { fg = p.bg },
		NonText = { fg = p.muted },
		Whitespace = { fg = p.muted },

		Cursor = { fg = p.bg, bg = p.cursor },
		lCursor = { fg = p.bg, bg = p.cursor },
		CursorLine = { bg = p.cursor_line },
		CursorColumn = { bg = p.cursor_column },

		LineNr = { fg = p.line_number },
		CursorLineNr = { fg = p.current_line_number, bold = true },
		SignColumn = { fg = p.line_number, bg = p.bg },

		Visual = { bg = p.selection },
		VisualNOS = { bg = p.selection },

		Search = { fg = p.fg, bg = p.search },
		IncSearch = { fg = p.bg, bg = p.constant },
		CurSearch = { fg = p.bg, bg = p.constant, bold = true },
		Substitute = { fg = p.bg, bg = p.constant },

		MatchParen = {
			fg = p.keyword,
			bg = p.cursor_line,
			bold = true,
		},

		WinSeparator = { fg = p.float_border },
		VertSplit = { fg = p.float_border },

		-- Popup and completion menu
		Pmenu = {
			fg = p.completion_fg,
			bg = p.completion_bg,
		},
		PmenuSel = {
			fg = p.completion_selected_fg,
			bg = p.completion_selected_bg,
		},
		PmenuSbar = { bg = p.cursor_line },
		PmenuThumb = { bg = p.float_border },
		PmenuKind = { fg = p.func },
		PmenuKindSel = {
			fg = p.func,
			bg = p.completion_selected_bg,
		},
		PmenuExtra = { fg = p.comment },
		PmenuExtraSel = {
			fg = p.comment,
			bg = p.completion_selected_bg,
		},

		-- Statusline
		StatusLine = {
			fg = p.statusline_fg,
			bg = p.statusline_bg,
		},
		StatusLineNC = {
			fg = p.statusline_inactive_fg,
			bg = p.statusline_inactive_bg,
		},
		DukhMode = {
			fg = p.statusline_mode_fg,
			bg = p.statusline_mode_bg,
			bold = true,
		},

		-- Basic syntax groups
		Comment = { fg = p.comment, italic = true },
		Constant = { fg = p.constant },
		String = { fg = p.string },
		Character = { fg = p.string },
		Number = { fg = p.constant },
		Boolean = { fg = p.constant },
		Float = { fg = p.constant },

		Identifier = { fg = p.fg },
		Function = { fg = p.func },

		Statement = { fg = p.keyword },
		Conditional = { fg = p.keyword },
		Repeat = { fg = p.keyword },
		Label = { fg = p.keyword },
		Operator = { fg = p.operator },
		Keyword = { fg = p.keyword },
		Exception = { fg = p.keyword },

		PreProc = { fg = p.macro },
		Include = { fg = p.macro },
		Define = { fg = p.macro },
		Macro = { fg = p.macro },
		PreCondit = { fg = p.macro },

		Type = { fg = p.type },
		StorageClass = { fg = p.keyword },
		Structure = { fg = p.type },
		Typedef = { fg = p.type },

		Special = { fg = p.punctuation },
		SpecialChar = { fg = p.string },
		Tag = { fg = p.punctuation },
		Delimiter = { fg = p.punctuation },
		SpecialComment = { fg = p.comment },
		Debug = { fg = p.constant },

		Underlined = { underline = true },
		Bold = { bold = true },
		Italic = { italic = true },
		Error = { fg = p.error, bold = true },
		Todo = { fg = p.constant, bold = true },

		-- NvimTree
		NvimTreeFolderName = { fg = p.type },
		NvimTreeFolderIcon = { fg = p.type },
		NvimTreeOpenedFolderName = { fg = p.type },
		NvimTreeRootFolder = { fg = p.comment, bold = true },
		NvimTreeIndentMarker = { fg = p.comment },
		NvimTreeNormal = { fg = p.fg, bg = p.bg },
		NvimTreeNormalNC = { fg = p.fg, bg = p.bg },

		-- Treesitter: variables and identifiers
		["@variable"] = { fg = p.fg },
		["@variable.builtin"] = { fg = p.fg },
		["@variable.parameter"] = { fg = p.fg },
		["@variable.member"] = { fg = p.fg },
		["@property"] = { fg = p.fg },

		-- Treesitter: functions
		["@function"] = { fg = p.func },
		["@function.call"] = { fg = p.func },
		["@function.builtin"] = { fg = p.func },
		["@function.method"] = { fg = p.func },
		["@function.method.call"] = { fg = p.func },
		["@constructor"] = { fg = p.type },

		-- Treesitter: keywords
		["@keyword"] = { fg = p.keyword },
		["@keyword.function"] = { fg = p.keyword },
		["@keyword.operator"] = { fg = p.keyword },
		["@keyword.return"] = { fg = p.keyword },
		["@keyword.conditional"] = { fg = p.keyword },
		["@keyword.repeat"] = { fg = p.keyword },
		["@keyword.exception"] = { fg = p.keyword },
		["@conditional"] = { fg = p.keyword },
		["@repeat"] = { fg = p.keyword },

		-- Treesitter: types and attributes
		["@type"] = { fg = p.type },
		["@type.builtin"] = { fg = p.type },
		["@attribute"] = { fg = p.macro },
		["@attribute.builtin"] = { fg = p.macro },
		["@annotation"] = { fg = p.macro },

		-- Treesitter: literals
		["@string"] = { fg = p.string },
		["@string.documentation"] = { fg = p.string },
		["@string.escape"] = { fg = p.string, bold = true },
		["@character"] = { fg = p.string },
		["@number"] = { fg = p.constant },
		["@number.float"] = { fg = p.constant },
		["@boolean"] = { fg = p.constant },
		["@constant"] = { fg = p.constant },
		["@constant.builtin"] = { fg = p.constant },

		-- Treesitter: comments, operators and punctuation
		["@comment"] = { fg = p.comment, italic = true },
		["@operator"] = { fg = p.operator },
		["@punctuation"] = { fg = p.punctuation },
		["@punctuation.delimiter"] = { fg = p.punctuation },
		["@punctuation.bracket"] = { fg = p.punctuation },
		["@punctuation.special"] = { fg = p.punctuation },

		["@macro"] = { fg = p.macro },
		["@markup"] = { fg = p.fg },
		["@markup.heading"] = { fg = p.keyword, bold = true },
		["@markup.link"] = { fg = p.func, underline = true },
		["@markup.raw"] = { fg = p.string },

		-- LSP semantic tokens
		["@lsp.type.class"] = { fg = p.type },
		["@lsp.type.enum"] = { fg = p.type },
		["@lsp.type.interface"] = { fg = p.type },
		["@lsp.type.struct"] = { fg = p.type },
		["@lsp.type.type"] = { fg = p.type },
		["@lsp.type.typeParameter"] = { fg = p.type },

		["@lsp.type.function"] = { fg = p.func },
		["@lsp.type.method"] = { fg = p.func },
		["@lsp.type.property"] = { fg = p.fg },
		["@lsp.type.variable"] = { fg = p.fg },
		["@lsp.type.parameter"] = { fg = p.fg },
		["@lsp.type.keyword"] = { fg = p.keyword },
		["@lsp.type.macro"] = { fg = p.macro },
		["@lsp.type.enumMember"] = { fg = p.constant },
		["@lsp.type.namespace"] = { fg = p.type },

		-- LSP references
		LspReferenceText = { bg = p.lsp_reference },
		LspReferenceRead = { bg = p.lsp_reference },
		LspReferenceWrite = {
			bg = p.lsp_reference_write,
			bold = true,
		},

		LspSignatureActiveParameter = {
			fg = p.constant,
			bold = true,
		},

		-- Diagnostics
		DiagnosticError = { fg = p.diagnostic_error },
		DiagnosticWarn = { fg = p.diagnostic_warning },
		DiagnosticInfo = { fg = p.diagnostic_info },
		DiagnosticHint = { fg = p.diagnostic_hint },
		DiagnosticOk = { fg = p.diagnostic_hint },

		DiagnosticVirtualTextError = { fg = p.diagnostic_error },
		DiagnosticVirtualTextWarn = { fg = p.diagnostic_warning },
		DiagnosticVirtualTextInfo = { fg = p.diagnostic_info },
		DiagnosticVirtualTextHint = { fg = p.diagnostic_hint },

		DiagnosticSignError = { fg = p.diagnostic_error },
		DiagnosticSignWarn = { fg = p.diagnostic_warning },
		DiagnosticSignInfo = { fg = p.diagnostic_info },
		DiagnosticSignHint = { fg = p.diagnostic_hint },

		DiagnosticUnderlineError = {
			undercurl = true,
			sp = p.diagnostic_error,
		},
		DiagnosticUnderlineWarn = {
			undercurl = true,
			sp = p.diagnostic_warning,
		},
		DiagnosticUnderlineInfo = {
			undercurl = true,
			sp = p.diagnostic_info,
		},
		DiagnosticUnderlineHint = {
			undercurl = true,
			sp = p.diagnostic_hint,
		},

		DiagnosticFloatingError = { fg = p.diagnostic_error },
		DiagnosticFloatingWarn = { fg = p.diagnostic_warning },
		DiagnosticFloatingInfo = { fg = p.diagnostic_info },
		DiagnosticFloatingHint = { fg = p.diagnostic_hint },

		-- Git and diff
		DiffAdd = { fg = p.git_added },
		DiffChange = { fg = p.git_changed },
		DiffDelete = { fg = p.git_deleted },
		DiffText = { fg = p.git_changed, bold = true },

		GitSignsAdd = { fg = p.git_added },
		GitSignsChange = { fg = p.git_changed },
		GitSignsDelete = { fg = p.git_deleted },
	}

	for group, settings in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, settings)
	end
end

return M
