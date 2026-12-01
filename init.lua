if vim.g.vscode then
	vim.notify("VSCode Nvim loaded :)")
else
	vim.g.base46_cache = vim.fn.stdpath("data") .. "/base46/"
	vim.g.mapleader = " "

	-- bootstrap lazy and all plugins
	local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

	if not vim.uv.fs_stat(lazypath) then
		local repo = "https://github.com/folke/lazy.nvim.git"
		vim.fn.system({ "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath })
	end

	vim.opt.rtp:prepend(lazypath)

	local lazy_config = require("configs.lazy")

	-- load plugins
	require("lazy").setup({
		{
			"NvChad/NvChad",
			lazy = false,
			branch = "v2.5",
			import = "nvchad.plugins",
		},

		{ import = "plugins" },
	}, lazy_config)

	-- load theme
	dofile(vim.g.base46_cache .. "defaults")
	dofile(vim.g.base46_cache .. "statusline")

	require("options")
	require("wezterm_interactive")
	require("nvchad.autocmds")

	vim.schedule(function()
		require("mappings")
	end)

	vim.wo.relativenumber = true

	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "tex", "typ", "markdown", "md" },
		callback = function()
			vim.opt_local.spell = true
			vim.opt_local.spelllang = "en_gb"
		end,
	})
	vim.api.nvim_set_hl(0, "Noise", { link = "Delimiter" })
end
