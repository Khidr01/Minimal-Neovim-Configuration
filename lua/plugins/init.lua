-- =============================================================================
-- lua/plugins/init.lua
-- lazy.nvim bootstrap + plugin loader
-- =============================================================================
-- On first launch, lazy.nvim will auto-install itself.
-- After that, use :Lazy to open the plugin manager UI.
-- =============================================================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- vim.uv is the modern replacement for vim.loop (Neovim 0.10+)
local uv = vim.uv or vim.loop

if not uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { import = "plugins.colorscheme" },
  { import = "plugins.treesitter"  },
  { import = "plugins.lsp"         },
  { import = "plugins.nvim-tree"   },
  { import = "plugins.editor"      },
}, {
  checker = {
    enabled = true,
    notify  = false,
  },
  change_detection = {
    notify = false,
  },
})
