-- =============================================================================
-- lua/plugins/treesitter.lua
-- =============================================================================
-- Treesitter provides accurate syntax highlighting, indentation, and code
-- understanding for all your languages.
-- Run :TSUpdate to update parsers, :TSInstallInfo to see parser status.
-- =============================================================================

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build  = ":TSUpdate",   -- auto-update parsers on install/update
    event  = { "BufReadPre", "BufNewFile" },  -- load when opening a file
    config = function()
      require("nvim-treesitter.configs").setup({

        -- Parsers to install automatically
        ensure_installed = {
          -- Web
          "html", "css", "javascript", "typescript", "tsx", "json", "jsonc",

          -- Backend / general
          "python", "lua", "php",
          "java", "c_sharp",
          "c", "cpp", "rust", "go",
          "sql",

          -- Config / tooling
          "bash", "dockerfile", "yaml", "toml", "markdown", "markdown_inline",
          "vim", "vimdoc", "query",   -- Neovim internals
        },

        sync_install    = false,  -- install parsers async
        auto_install    = true,   -- auto-install missing parsers when opening files

        highlight = {
          enable  = true,
          additional_vim_regex_highlighting = false,
        },

        indent = {
          enable = true,   -- treesitter-based indentation (replaces smartindent for most files)
        },

        -- Incremental selection: grow/shrink selection by syntax node
        incremental_selection = {
          enable  = true,
          keymaps = {
            init_selection   = "<C-space>",
            node_incremental = "<C-space>",
            scope_incremental = false,
            node_decremental = "<bs>",
          },
        },
      })
    end,
  },
}
