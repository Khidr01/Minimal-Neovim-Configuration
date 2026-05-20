-- =============================================================================
-- init.lua
-- Entry point for the Neovim configuration.
-- =============================================================================

-- Leader key must be set BEFORE anything else is loaded,
-- so that all keymaps pick it up correctly.
vim.g.mapleader      = " "
vim.g.maplocalleader = " "

-- =============================================================================
-- CORE CONFIG
-- =============================================================================

require("config.options")   -- lua/config/options.lua
require("config.keymaps")   -- lua/config/keymaps.lua

-- =============================================================================
-- PLUGINS
-- =============================================================================
-- Uncomment the line below once you've set up a plugin manager (e.g. lazy.nvim).
require("plugins")        -- lua/plugins/init.lua  (or plugins.lua)
