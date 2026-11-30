vim.pack.add {
	Util.gh 'mfussenegger/nvim-lint',
}

local lint = require 'lint'

lint.linters_by_ft = {
	fish = { 'fish' },
	vim = { 'vint' },
	bash = { 'shellcheck' },
	zsh = { 'shellcheck' },
	sh = { 'shellcheck' },
	php = { 'phpcs' },
}

Util.autocmd({ 'BufReadPost', 'InsertLeave', 'TextChanged' }, {
	group = 'lint',
	callback = function(args)
		if args.event == 'BufReadPost' then
			vim.schedule(function()
				require('lint').try_lint()
			end)
			return
		end

		require('lint').try_lint()
	end,
})
