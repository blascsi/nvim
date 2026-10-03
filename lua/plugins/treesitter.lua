return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local parsers = {
        "bash",
        "c",
        "comment",
        "css",
        "diff",
        "dockerfile",
        "elixir",
        "gitcommit",
        "git_rebase",
        "graphql",
        "html",
        "javascript",
        "json",
        "lua",
        "luadoc",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      }

      -- Only install what's missing, so startup isn't a reinstall every time
      local installed = require("nvim-treesitter.config").get_installed()
      local missing = vim.iter(parsers)
          :filter(function(p) return not vim.tbl_contains(installed, p) end)
          :totable()
      if #missing > 0 then
        require("nvim-treesitter").install(missing)
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang then return end
          if not vim.treesitter.language.add(lang) then return end

          vim.treesitter.start(args.buf, lang) -- highlighting
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end
  }
}
