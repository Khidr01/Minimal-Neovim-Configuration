-- =============================================================================
-- lua/plugins/lsp.lua
-- =============================================================================
-- LSP stack for Neovim 0.11+ using the native vim.lsp.config API:
--   mason.nvim          → installs/manages LSP servers
--   mason-lspconfig     → auto-installs servers via mason
--   nvim-lspconfig      → provides server definitions (still needed as a source)
--   nvim-cmp            → completion engine
--   LuaSnip             → snippet engine
-- =============================================================================

return {

    -- -------------------------------------------------------------------------
    -- Mason: LSP server installer
    -- -------------------------------------------------------------------------
    {
        "williamboman/mason.nvim",
        cmd   = "Mason",
        build = ":MasonUpdate",
        config = function()
            require("mason").setup({
                ui = {
                    icons = {
                        package_installed   = "✓",
                        package_pending     = "➜",
                        package_uninstalled = "✗",
                    },
                },
            })
        end,
    },

    -- -------------------------------------------------------------------------
    -- Mason-lspconfig: auto-install servers
    -- -------------------------------------------------------------------------
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    -- Web
                    "ts_ls",        -- TypeScript / JavaScript
                    "html",         -- HTML
                    "cssls",        -- CSS / SCSS / LESS
                    "emmet_ls",     -- Emmet abbreviations

                    -- Backend / general
                    "pyright",      -- Python
                    "lua_ls",       -- Lua
                    "intelephense", -- PHP
                    "jdtls",        -- Java
                    "omnisharp",    -- C#
                    "clangd",       -- C / C++
                    "rust_analyzer",-- Rust
                    "gopls",        -- Go

                    -- Data / config
                    "jsonls",       -- JSON
                    "yamlls",       -- YAML
                    "taplo",        -- TOML
                },
                automatic_installation = true,
            })
        end,
    },

    -- -------------------------------------------------------------------------
    -- nvim-lspconfig: server definitions + setup
    -- -------------------------------------------------------------------------
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- ── Helper: default setup for simple servers ──────────────────────
            local function setup(server, opts)
                opts = opts or {}
                opts.capabilities = capabilities
                vim.lsp.config(server, opts)
                vim.lsp.enable(server)
            end

            -- ── Default servers (no special config needed) ────────────────────
            local default_servers = {
                "ts_ls", "html", "cssls", "pyright", "intelephense",
                "jdtls", "omnisharp", "clangd", "rust_analyzer", "gopls",
                "jsonls", "yamlls", "taplo",
            }
            for _, server in ipairs(default_servers) do
                setup(server)
            end

            -- ── Per-server overrides ──────────────────────────────────────────

            -- lua_ls: suppress "vim is undefined" warnings in this config
            setup("lua_ls", {
                settings = {
                    Lua = {
                        runtime     = { version = "LuaJIT" },
                        workspace   = { checkThirdParty = false },
                        diagnostics = { globals = { "vim" } },
                        telemetry   = { enable = false },
                    },
                },
            })

            -- emmet_ls: enable for all web filetypes
            setup("emmet_ls", {
                filetypes = {
                    "html", "css", "scss", "javascript", "javascriptreact",
                    "typescript", "typescriptreact", "php",
                },
            })

            -- ── Diagnostic appearance ─────────────────────────────────────────
            vim.diagnostic.config({
                virtual_text     = true,
                signs            = true,
                underline        = true,
                update_in_insert = false,
                severity_sort    = true,
                float = {
                    border = "rounded",
                    source = true,
                },
            })
        end,
    },

    -- -------------------------------------------------------------------------
    -- nvim-cmp: completion engine
    -- -------------------------------------------------------------------------
    {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "rafamadriz/friendly-snippets",
        },
        config = function()
            local cmp     = require("cmp")
            local luasnip = require("luasnip")

            require("luasnip.loaders.from_vscode").lazy_load()

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },

                window = {
                    completion    = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },

                mapping = cmp.mapping.preset.insert({
                    ["<C-k>"]     = cmp.mapping.select_prev_item(),
                    ["<C-j>"]     = cmp.mapping.select_next_item(),
                    ["<C-b>"]     = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"]     = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"]     = cmp.mapping.abort(),
                    ["<CR>"]      = cmp.mapping.confirm({ select = false }),
                    ["<Tab>"]     = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expandable() then
                            luasnip.expand()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),

                sources = cmp.config.sources({
                    { name = "nvim_lsp", priority = 1000 },
                    { name = "luasnip",  priority = 750  },
                    { name = "buffer",   priority = 500  },
                    { name = "path",     priority = 250  },
                }),

                formatting = {
                    format = function(entry, item)
                        local source_names = {
                            nvim_lsp = "[LSP]",
                            luasnip  = "[Snip]",
                            buffer   = "[Buf]",
                            path     = "[Path]",
                        }
                        item.menu = source_names[entry.source.name] or ""
                        return item
                    end,
                },
            })

            cmp.setup.cmdline({ "/", "?" }, {
                mapping = cmp.mapping.preset.cmdline(),
                sources = { { name = "buffer" } },
            })

            cmp.setup.cmdline(":", {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources(
                    { { name = "path" } },
                    { { name = "cmdline" } }
                ),
            })
        end,
    },
}
