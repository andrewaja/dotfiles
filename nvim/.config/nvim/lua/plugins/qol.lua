return {
	--[[{ --Helpful extra keys, might remove
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{"<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer Local Keymaps (which-key)"},
		},
	}, --]]

	--Does work, just needed most recent neovim version
	--[[{
		"rcarriga/nvim-notify",
		lazy = false,
		opts = {
			stages = "fade_in_slide_out",
			timeout = 3000,
		},
		config = function(_, opts)
			notif = require("notify")
			notif.setup(opts)

			vim.notify = notif
		end,
	}, --]]

	{ --Override the default notifications
		"folke/noice.nvim",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		opts = {
			lsp = { enabled = false }, --no lsp
			cmdline = { view = "cmdline" }, --default, cause I prefer that
		},
	}, --]]

	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false, --keys would otherwise make it lazy, and bigfile needs it at startup
		keys = {
			{"<leader>bd", function() Snacks.bufdelete() end, desc = "Close current buffer, keep the window layout"},
		},
		opts = {
			bigfile = {
				notify = true,
				size = 1 * 1024 * 1024,
				line_length = 1500,
			},
		},
	},

	{ --Ctrl-h/j/k/l moves between nvim splits and, past the last split, into
	  --the next tmux pane. The tmux half is in ~/.tmux.conf. Outside tmux it
	  --only moves between splits.
		"christoomey/vim-tmux-navigator",
		init = function()
			--tmux can't see an nvim running over ssh, so nvim tells it through
			--the title (OSC 2, which reaches tmux's pane_title even over ssh):
			--"nvim:" plus the directions it can still move, then the file,
			--e.g. "nvim:hl init.lua". tmux sends the key to nvim only if the
			--direction is listed, and moves panes itself otherwise.
			vim.opt.title = true
			local function update()
				if vim.api.nvim_win_get_config(0).relative ~= "" then return end --floats
				local dirs = ""
				for _, d in ipairs({"h", "j", "k", "l"}) do
					if vim.fn.winnr(d) ~= vim.fn.winnr() then dirs = dirs .. d end
				end
				vim.opt.titlestring = "nvim:" .. dirs .. " %t"
			end
			update()
			vim.api.nvim_create_autocmd({"VimEnter", "WinEnter", "WinNew", "WinClosed", "TabEnter", "VimResized"}, {
				callback = function() vim.schedule(update) end, --WinClosed fires before the close
			})
		end,
		cmd = {
			"TmuxNavigateLeft",
			"TmuxNavigateDown",
			"TmuxNavigateUp",
			"TmuxNavigateRight",
		},
		keys = {
			{"<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Split or tmux pane left"},
			{"<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Split or tmux pane down"},
			{"<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Split or tmux pane up"},
			{"<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Split or tmux pane right"},
		},
	},

	--[[{ --Doesn't work?
		"laytan/cloak.nvim",
		opts = {
			enabled = true,
			cloak_character = "*",
			cloak_length = nil,

			highlight_group = 'Comment',

			try_all_patterns = true,
			cloak_telescope = false, --don't have it
			cloak_on_leave = true,

			patterns = {
				file_pattern = '.env*',
				cloak_pattern = "=.+",
				replace = nil,
			},
		},
	}, --]]


	--[[{ //Idk if it's very necessary
		"rachartier/tiny-glimmer.nvim",
		event = "VeryLazy",
		priority = 10,
		opts = {
			autoreload = true,
			overwrite = {
				paste = {
					enabled = false,
				},
			},
		},
	}, --]]
}
