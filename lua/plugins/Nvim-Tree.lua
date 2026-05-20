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
    dependencies = { "nvim-tree/nvim-web-devicons" },  -- pretty file icons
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
          group_empty       = true,     -- collapse single-child folders
          highlight_git     = true,     -- color filenames by git status
          full_name         = false,
          icons = {
            show = {
              file        = true,
              folder      = true,
              folder_arrow = true,
              git         = true,
            },
          },
        },

        filters = {
          dotfiles = false,   -- show dotfiles (toggle with H inside the tree)
          custom   = {
            ".git", "node_modules", ".cache", "__pycache__",
            "*.pyc", ".DS_Store",
          },
        },

        git = {
          enable  = true,
          ignore  = false,   -- show git-ignored files (dimmed)
          timeout = 400,
        },

        actions = {
          open_file = {
            quit_on_open  = false,   -- keep tree open after opening a file
            resize_window = false,
          },
        },

        -- Auto-close the tree if it's the last window left
        on_attach = function(bufnr)
          local api = require("nvim-tree.api")

          -- Load all default nvim-tree keymaps first
          api.config.mappings.default_on_attach(bufnr)
        end,
      })

      -- Close Neovim automatically if nvim-tree is the last open window
      vim.api.nvim_create_autocmd("QuitPre", {
        callback = function()
          local tree_wins = {}
          local floating_wins = {}
          local wins = vim.api.nvim_list_wins()
          for _, w in ipairs(wins) do
            local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(w))
            if bufname:match("NvimTree_") ~= nil then
              table.insert(tree_wins, w)
            end
            if vim.api.nvim_win_get_config(w).relative ~= "" then
              table.insert(floating_wins, w)
            end
          end
          if #wins - #floating_wins - #tree_wins == 0 then
            for _, w in ipairs(tree_wins) do
              vim.api.nvim_win_close(w, true)
            end
          end
        end,
      })
    end,
  },
}
