return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		dashboard = {
			enabled = true,
			preset = {
				header = [[
888       888         d8b 888                 888               888    888                    
888   o   888         Y8P 888                 888               888    888                    
888  d8b  888             888                 888               888    888                    
888 d888b 888 888d888 888 888888 .d88b.       88888b.   .d88b.  888888 888888 .d88b.  888d888 
888d88888b888 888P"   888 888   d8P  Y8b      888 "88b d8P  Y8b 888    888   d8P  Y8b 888P"   
88888P Y88888 888     888 888   88888888      888  888 88888888 888    888   88888888 888     
8888P   Y8888 888     888 Y88b. Y8b.          888 d88P Y8b.     Y88b.  Y88b. Y8b.     888     
888P     Y888 888     888  "Y888 "Y8888       88888P"   "Y8888   "Y888  "Y888 "Y8888  888     

                   .d888 888                                          
                  d88P"  888                                          
                  888    888                                          
.d8888b   .d88b.  888888 888888 888  888  888  8888b.  888d888 .d88b. 
88K      d88""88b 888    888    888  888  888     "88b 888P"  d8P  Y8b
"Y8888b. 888  888 888    888    888  888  888 .d888888 888    88888888
     X88 Y88..88P 888    Y88b.  Y88b 888 d88P 888  888 888    Y8b.    
 88888P'  "Y88P"  888     "Y888  "Y8888888P"  "Y888888 888     "Y8888 
]],
				keys = {
					{ icon = " ", key = "f", desc = "Find file", action = ":lua Snacks.dashboard.pick('files')" },
					{ icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
					{
						icon = " ",
						key = "g",
						desc = "Grep",
						action = ":lua Snacks.dashboard.pick('live_grep')",
					},
					{ icon = " ", key = "r", desc = "Recent files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
					{ icon = " ", key = "G", desc = "Lazygit", action = ":lua Snacks.lazygit()" },
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', { cwd = vim.fn.stdpath('config') })",
					},
					{
						icon = " ",
						key = "l",
						desc = "Lazy",
						action = ":Lazy",
						enabled = package.loaded.lazy ~= nil,
					},
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
		},
		bigfile = { enabled = true }, -- disable heavy features on huge files
		quickfile = { enabled = true }, -- render the file before loading plugins
		input = { enabled = true }, -- prettier vim.ui.input
		notifier = { enabled = true, timeout = 3000 },
		indent = { enabled = true },
		scope = { enabled = true },
		words = { enabled = true }, -- highlight other references to the word under the cursor
		picker = {
			enabled = true,
			matcher = { frequency = true },
		},
		lazygit = {
			configure = true, -- make lazygit match the editor's color scheme
		},
		terminal = {
			win = { style = "terminal" },
		},
		styles = {
			-- Making terminal floating
			terminal = {
				position = "float",
				border = "rounded",
				width = 0.85,
				height = 0.8,
				backdrop = 60,
			},
		},
	},
	keys = {
		-- Find
		{
			"<leader><space>",
			function()
				Snacks.picker.smart()
			end,
			desc = "Smart find files",
		},
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "Files",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>fr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Recent files",
		},
		{
			"<leader>fh",
			function()
				Snacks.picker.help()
			end,
			desc = "Help pages",
		},
		{
			"<leader>fk",
			function()
				Snacks.picker.keymaps()
			end,
			desc = "Keymaps",
		},
		{
			"<leader>fc",
			function()
				Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Config files",
		},

		-- Git
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},
		{
			"<leader>gl",
			function()
				Snacks.lazygit.log()
			end,
			desc = "Lazygit log",
		},
		{
			"<leader>gf",
			function()
				Snacks.lazygit.log_file()
			end,
			desc = "Lazygit file history",
		},
		{
			"<leader>gb",
			function()
				Snacks.picker.git_branches()
			end,
			desc = "Branches",
		},

		-- Misc
		{
			"<leader>wm",
			function()
				Snacks.zen.zoom()
			end,
			desc = "Maximise window",
		},
		{
			"<leader>bD",
			function()
				Snacks.bufdelete()
			end,
			desc = "Delete buffer, keep window",
		},
		{
			"<leader>.",
			function()
				Snacks.scratch()
			end,
			desc = "Scratch buffer",
		},
		{
			"<leader>tt",
			function()
				Snacks.terminal()
			end,
			desc = "Toggle terminal",
		},
	},
}
