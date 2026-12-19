vim.pack.add {
	Util.gh 'nvim-mini/mini.files',
}

require('mini.files').setup {}

Util.keymap {
	'-',
	function()
		MiniFiles.open(vim.api.nvim_buf_get_name(0))
	end,
	desc = 'Mini Files',
}

local map_split = function(buf_id, lhs, direction)
	local rhs = function()
		-- Make new window and set it as target
		local cur_target = MiniFiles.get_explorer_state().target_window
		local new_target = vim.api.nvim_win_call(cur_target, function()
			vim.cmd(direction .. ' split')
			return vim.api.nvim_get_current_win()
		end)

		MiniFiles.set_target_window(new_target)

		-- This intentionally doesn't act on file under cursor in favor of
		-- explicit "go in" action (`l` / `L`). To immediately open file,
		-- add appropriate `MiniFiles.go_in()` call instead of this comment.
		MiniFiles.go_in { close_on_file = true }
	end

	-- Adding `desc` will result into `show_help` entries
	local desc = 'Split ' .. direction
	vim.keymap.set('n', lhs, rhs, { buffer = buf_id, desc = desc })
end

vim.api.nvim_create_autocmd('User', {
	pattern = 'MiniFilesBufferCreate',
	callback = function(args)
		local buf_id = args.data.buf_id
		-- Tweak keys to your liking
		map_split(buf_id, '<C-s>', 'belowright horizontal')
		map_split(buf_id, '<C-v>', 'belowright vertical')
		-- map_split(buf_id, '<C-t>', 'tab')
		Util.keymap {
			'<CR>',
			function()
				MiniFiles.go_in { close_on_file = true }
			end,
			buffer = buf_id,
		}
	end,
})
