-- =============================================================================
-- lua/plugins/colorscheme.lua
-- =============================================================================
-- Using Tokyo Night — a clean, modern dark theme that works great in terminals.
-- To switch themes, replace the plugin repo and the colorscheme name below.
--
-- Popular alternatives:
--   "catppuccin/nvim"           → vim.cmd("colorscheme catppuccin")
--   "rose-pine/neovim"          → vim.cmd("colorscheme rose-pine")
--   "EdenEast/nightfox.nvim"    → vim.cmd("colorscheme nightfox")
-- =============================================================================

return {
  {
    "folke/tokyonight.nvim",
    lazy    = false,    -- load immediately — it's the colorscheme
    priority = 1000,   -- load before everything else
    opts = {
      style       = "night",  -- night | storm | day | moon
      transparent = true,     -- let the terminal background show through
      styles = {
        comments = { italic = true },
        keywords = { italic = true },
        sidebars = "transparent",  -- nvim-tree, etc.
        floats   = "transparent",  -- hover docs, completion window, etc.
      },
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd("colorscheme tokyonight")
    end,
  },
}
