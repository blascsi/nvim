return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "helix",
		delay = function(ctx)
			return ctx.plugin and 0 or 300
		end,
		spec = {
			{ "<leader>b", group = "buffer" },
			{ "<leader>c", group = "code" },
			{ "<leader>f", group = "find" },
			{ "<leader>g", group = "git" },
			{ "<leader>h", group = "hunk" },
			{ "<leader>t", group = "toggle" },
			{ "<leader>x", group = "diagnostics" },
			{ "<leader>w", group = "window" },
			{ "s", group = "surround" },
			{ "g", group = "goto" },
			{ "g[", desc = "Start of textobject" },
			{ "g]", desc = "End of textobject" },
			{ "]", group = "next" },
			{ "[", group = "prev" },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer-local keymaps",
		},
	},
}
