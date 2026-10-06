return {
  {
    "nvim-mini/mini.ai",
    version = "*",
    event = "VeryLazy",
    dependencies = {
      { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
    },
    opts = function()
      local ai = require("mini.ai")

      return {
        -- How far from the cursor to search
        n_lines = 500,

        -- Prefer an object under the cursor, otherwise
        -- look forward
        search_method = "cover_or_next",

        custom_textobjects = {
          -- f = function definition
          f = ai.gen_spec.treesitter({
            a = "@function.outer",
            i = "@function.inner",
          }),

          -- c = class / module
          c = ai.gen_spec.treesitter({
            a = "@class.outer",
            i = "@class.inner",
          }),

          -- o = "block": conditionals or loops
          o = ai.gen_spec.treesitter({
            a = { "@conditional.outer", "@loop.outer" },
            i = { "@conditional.inner", "@loop.inner" },
          }),

          -- u = function invocation
          u = ai.gen_spec.function_call(),

          -- U = function invocation before dotted prefix (`bar()` in `foo.bar()`)
          U = ai.gen_spec.function_call({ name_pattern = "[%w_]" }),

          -- Whole buffer
          g = function()
            local from = { line = 1, col = 1 }
            local last = vim.fn.line("$")
            local to = { line = last, col = math.max(vim.fn.getline(last):len(), 1) }
            return { from = from, to = to }
          end,
        },
      }
    end,
  },

  {
    "nvim-mini/mini.surround",
    version = "*",
    event = "VeryLazy",
    opts = {
      mappings = {
        add = "sa",       -- visual mode, or sa{motion}{char}
        delete = "sd",    -- sd{char}
        replace = "sr",   -- sr{old}{new}
        find = "sf",      -- sf{char}
        find_left = "sF", -- sF{char}
        highlight = "sh", -- sh{char} = flash what would be affected
        update_n_lines = "sn",

        suffix_last = "l", -- sdl" = delete the PREVIOUS pair of quotes
        suffix_next = "n", -- sdn = delete the NEXT pair of quotes
      },

      n_lines = 50,
      search_method = "cover_or_next",

      -- Flash the surrounding briefly
      highlight_duration = 300,
    },
    keys = {
      -- Needed so lazy.nvim loads the plugin on first use, and so these show
      -- up in which-key with labels
      { "sa", mode = { "n", "v" },              desc = "Add surrounding" },
      { "sd", desc = "Delete surrounding" },
      { "sr", desc = "Replace surrounding" },
      { "sf", desc = "Find surrounding (right)" },
      { "sF", desc = "Find surrounding (left)" },
      { "sh", desc = "Highlight surrounding" },
    },
    init = function()
      -- Remove "s" keybind, which isn't something I use anyway
      vim.keymap.set({ "n", "x" }, "s", "<Nop>")
    end,
  },

  {
    "nvim-mini/mini.pairs",
    version = "*",
    event = "VeryLazy",
    opts = {},
  },


  {
    "nvim-mini/mini.icons",
    version = "*",
    event = "VeryLazy",
    opts = {},
  },
}
