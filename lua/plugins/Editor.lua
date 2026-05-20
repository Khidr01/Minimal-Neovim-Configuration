-- =============================================================================
-- lua/plugins/editor.lua
-- =============================================================================
-- Quality-of-life editor plugins:
--   nvim-autopairs  → auto-close brackets, quotes, tags
--   Comment.nvim    → toggle line and block comments
-- =============================================================================

return {

  -- -------------------------------------------------------------------------
  -- Autopairs
  -- -------------------------------------------------------------------------
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",   -- only load when you start typing
    config = function()
      local autopairs = require("nvim-autopairs")
      local Rule      = require("nvim-autopairs.rule")

      autopairs.setup({
        check_ts        = true,   -- use Treesitter to avoid pairing inside strings/comments
        ts_config       = {
          lua  = { "string" },
          javascript = { "template_string" },
          typescript = { "template_string" },
        },
        disable_filetype = { "TelescopePrompt", "vim" },
        fast_wrap = {
          map           = "<M-e>",    -- Alt+e to fast-wrap the next word in a pair
          chars         = { "{", "[", "(", '"', "'" },
          pattern       = [=[[%'%"%>%]%)%}%,]]=],
          offset        = 0,
          end_key       = "$",
          keys          = "qwertyuiopzxcvbnmasdfghjkl",
          check_comma   = true,
          highlight     = "PmenuSel",
          highlight_grey= "LineNr",
        },
      })

      -- Make autopairs play nicely with nvim-cmp:
      -- pressing Enter on a completion item also closes the pair correctly
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      local ok, cmp = pcall(require, "cmp")
      if ok then
        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
      end

      -- Extra rules for web dev -----------------------------------------------

      -- Auto-close JSX/TSX tags: type <Foo and get <Foo></Foo>
      autopairs.add_rule(Rule("<", ">", { "typescript", "typescriptreact",
                                          "javascript", "javascriptreact" }))

      -- Space inside braces: {|} → { | }
      local brackets = { { "(", ")" }, { "[", "]" }, { "{", "}" } }
      autopairs.add_rules({
        Rule(" ", " ")
          :with_pair(function(opts_)
            local pair = opts_.line:sub(opts_.col - 1, opts_.col)
            return vim.tbl_contains({
              brackets[1][1] .. brackets[1][2],
              brackets[2][1] .. brackets[2][2],
              brackets[3][1] .. brackets[3][2],
            }, pair)
          end),
      })
      for _, bracket in pairs(brackets) do
        autopairs.add_rules({
          Rule(bracket[1] .. " ", " " .. bracket[2])
            :with_pair(function() return false end)
            :with_move(function(opts_) return opts_.prev_char:match(".%" .. bracket[2]) ~= nil end)
            :use_key(bracket[2]),
        })
      end
    end,
  },

  -- -------------------------------------------------------------------------
  -- Comment.nvim
  -- -------------------------------------------------------------------------
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      -- Adds JSX/TSX comment context awareness
      "JoosepAlviste/nvim-ts-context-commentstring",
    },
    config = function()
      -- ts-context-commentstring setup (new API)
      require("ts_context_commentstring").setup({
        enable_autocmd = false,
      })

      require("Comment").setup({
        -- pre_hook makes Comment.nvim use the right comment style per context
        -- e.g. {/* JSX comment */} inside JSX, // elsewhere in TS files
        pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
      })
    end,
    -- Default keymaps provided by Comment.nvim (no extra config needed):
    --   gcc  → toggle line comment
    --   gbc  → toggle block comment
    --   gc   → toggle comment (visual mode / motion)
    --   gb   → toggle block comment (visual mode / motion)
  },
}
