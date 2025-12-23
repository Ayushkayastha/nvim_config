return {
	'folke/snacks.nvim',

	config = function()
		require('snacks').setup {
			scroll = {},
			lazygit = {},
			notifier = {},
			toggle = {},
			zen = {},
			indent = {},
			animate = {},
			dashboard = {
				enabled = true,
				preset = {

					keys = {
						{ icon = " ", key = "f", desc = "Find File", action = ":Telescope find_files" },
						{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
						{ icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
						{ icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
						{ icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
						{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
						{ icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
						{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
					}


				},
			},
		}
		local map = function(keys, func, desc, mode)
			mode = mode or 'n'
			vim.keymap.set(mode, keys, func, { desc = 'Snacks: ' .. desc })
		end

		map('<leader>gl', function()
			Snacks.lazygit()
		end, 'lazygit')
		map('<leader>nh', function()
			Snacks.notifier.show_history()
		end, 'Notification History')
		map('<leader>bd', function()
			Snacks.bufdelete()
		end, 'Buffer Delete')
		map('<leader>nd', function()
			Snacks.notifier.hide()
		end, 'Buffer Delete')

		Snacks.toggle.animate():map '<leader>tA'
		Snacks.toggle.zen():map '<leader>tz'
		Snacks.toggle.indent():map '<leader>ti'
		Snacks.toggle.inlay_hints():map '<leader>th'
		-- vim.keymap.set('n', '<', rhs, opts?)
	end,
}
