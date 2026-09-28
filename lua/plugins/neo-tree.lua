return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		cmd = "Neotree",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
		keys = {
			{ "<leader>tf", "<cmd>Neotree toggle reveal left<CR>", desc = "File tree" },
		},
		opts = {
			close_if_last_window = true,
			popup_border_style = "rounded",
			window = {
				width = 32,
				mappings = {
					["<space>"] = "none", -- don't shadow leader,
					["l"] = "open",
					["h"] = "close_node",
					["Y"] = function(state) -- copy relative path
						local path = state.tree:get_node().path
						vim.fn.setreg("+", vim.fn.fnamemodify(path, ":."))
					end,
				},
			},
			filesystem = {
				follow_current_file = { enabled = true },
				use_lubuv_file_watcher = true, -- react to changes outside of Neovim
				filtered_items = {
					hide_dotfiles = false,
					hide_gitignored = true,
				},
				default_component_configs = {
					indent = { with_expanders = true },
					git_status = {
						symbols = { added = "", modified = "", deleted = "✖", renamed = "󰁕" },
					},
				},
			},
		},
	},
}
