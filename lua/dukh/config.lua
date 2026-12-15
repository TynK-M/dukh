local M = {
	style = "nochnitsa",
}

function M.setup(opts)
	opts = opts or {}
	M.style = opts.style or M.style
end

return M
