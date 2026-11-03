return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- Inherit LazyVim's main-branch setup, build, and load events.
    opts = {
      ensure_installed = {
        "astro",
        "bash",
        "blade",
        "c",
        "comment",
        "cpp",
        "css",
        "diff",
        "elixir",
        "eex",
        "heex",
        "git_rebase",
        "gitcommit",
        "gitignore",
        "html",
        "javascript",
        "jsdoc",
        "json",
        "json5",
        "latex",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "regex",
        "rust",
        "svelte",
        "tsx",
        "typescript",
        "yaml",
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    opts = {
      select = {
        lookahead = true,
      },
    },
    keys = {
      {
        "af",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Around function",
      },
      {
        "if",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Inside function",
      },
      {
        "ac",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Around class",
      },
      {
        "ic",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Inside class",
      },
    },
  },
  {
    "folke/flash.nvim",
    keys = {
      {
        "gnn",
        function()
          require("flash").treesitter({ actions = { ["<C-Space>"] = "next", ["<BS>"] = "prev" } })
        end,
        mode = { "n", "x", "o" },
        desc = "Treesitter incremental selection",
      },
    },
  },
}
