-- =============================================================================
-- lua/plugins/nvim-tree.lua
-- =============================================================================
-- File explorer sidebar.
-- Your keymaps (<leader>e, <leader>ef, etc.) are already wired in keymaps.lua.
-- Inside the tree, use:
--   a  → create file/folder   (end name with / for a folder)
--   d  → delete
--   r  → rename
--   x  → cut   |  c → copy  |  p → paste
--   H  → toggle hidden files
--   ?  → full keymap help
-- =============================================================================

return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd           = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeRefresh" },
    config = function()

      -- Disable netrw (Vim's built-in explorer) — nvim-tree replaces it
      vim.g.loaded_netrw       = 1
      vim.g.loaded_netrwPlugin = 1

      require("nvim-tree").setup({
        sort_by = "case_sensitive",

        view = {
          width           = 35,
          side            = "left",
          preserve_window_proportions = true,
        },

        renderer = {
          group_empty   = true,
          highlight_git = true,
          full_name     = false,
          icons = {
            show = {
              file         = true,
              folder       = true,
              folder_arrow = true,
              git          = true,
            },
          },
        },

        filters = {
          dotfiles = false,
          custom   = {
            ".git", "node_modules", ".cache", "__pycache__",
            "*.pyc", ".DS_Store",
          },
        },

        git = {
          enable  = true,
          ignore  = false,
          timeout = 400,
        },

        actions = {
          open_file = {
            quit_on_open  = false,
            resize_window = false,
          },
        },

        on_attach = function(bufnr)
          local api = require("nvim-tree.api")
          api.config.mappings.default_on_attach(bufnr)
        end,
      })

      -- Auto-quit Neovim if nvim-tree is the only window left
      vim.api.nvim_create_autocmd("QuitPre", {
        callback = function()
          local wins = vim.api.nvim_list_wins()

          -- Filter out floating windows and nvim-tree windows
          local real_wins = vim.tbl_filter(function(w)
            -- skip floating windows
            if vim.api.nvim_win_get_config(w).relative ~= "" then
              return false
            end
            -- skip nvim-tree windows
            local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(w))
            if bufname:match("NvimTree_") then
              return false
            end
            return true
          end, wins)

          -- Only close nvim-tree if there are no real windows left
          if #real_wins == 0 then
            -- Use vim.schedule to avoid the E444 "last window" error
            vim.schedule(function()
              vim.cmd("NvimTreeClose")
            end)
          end
        end,
      })
    end,
  },
}
