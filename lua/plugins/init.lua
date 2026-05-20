-- =============================================================================
-- lua/plugins/init.lua
-- lazy.nvim bootstrap + plugin loader
-- =============================================================================
-- On first launch, lazy.nvim will auto-install itself.
-- After that, use :Lazy to open the plugin manager UI.
-- =============================================================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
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
  -- Each file in lua/plugins/ returns a table of plugin specs
  { import = "plugins.colorscheme" },
  { import = "plugins.treesitter"  },
  { import = "plugins.lsp"         },
  { import = "plugins.nvim-tree"   },
  { import = "plugins.editor"      },
}, {
  -- lazy.nvim options
  checker = {
    enabled = true,   -- auto-check for plugin updates
    notify  = false,  -- don't notify on startup, check manually with :Lazy
  },
  change_detection = {
    notify = false,   -- don't notify when config files change
  },
})
