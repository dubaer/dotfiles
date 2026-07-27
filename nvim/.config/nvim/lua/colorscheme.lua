local schemes = { "tokyonight", "catppuccin", "default" }

for _, scheme in ipairs(schemes) do
	if pcall(vim.cmd.colorscheme, scheme) then
		return
	end
end

vim.notify("No configured colorscheme could be loaded", vim.log.levels.WARN)
