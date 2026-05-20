-- =============================================================================
-- keymaps.lua
-- =============================================================================
-- A clean, organized keymap config. Each section is self-contained so you can
-- easily add, remove, or comment out entire groups as your setup evolves.
-- =============================================================================

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Helper to merge extra options (e.g. a description) with the defaults
local function o(desc, extra)
  return vim.tbl_extend("force", opts, { desc = desc }, extra or {})
end

-- Leader key (set in init.lua or options.lua, but declared here as reference)
-- vim.g.mapleader = " "

-- =============================================================================
-- GENERAL
-- =============================================================================

-- Better escape from insert mode
map("i", "jk", "<ESC>", o("Escape insert mode"))

-- Clear search highlights
map("n", "<Esc>", ":nohlsearch<CR>", o("Clear search highlights"))

-- Save and quit shortcuts
map("n", "<leader>w", ":w<CR>",  o("Save file"))
map("n", "<leader>q", ":q<CR>",  o("Quit"))
map("n", "<leader>Q", ":qa!<CR>", o("Force quit all"))

-- Move selected lines up/down in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", o("Move selection down"))
map("v", "K", ":m '<-2<CR>gv=gv", o("Move selection up"))

-- Keep cursor centered when scrolling
map("n", "<C-d>", "<C-d>zz", o("Scroll down (centered)"))
map("n", "<C-u>", "<C-u>zz", o("Scroll up (centered)"))

-- Keep cursor centered when cycling through search results
map("n", "n", "nzzzv", o("Next search result (centered)"))
map("n", "N", "Nzzzv", o("Prev search result (centered)"))

-- Paste without overwriting the register (great for repeated pastes)
map("v", "p", '"_dP', o("Paste without yanking selection"))

-- Yank to system clipboard
map({ "n", "v" }, "<leader>y", '"+y', o("Yank to clipboard"))
map("n", "<leader>Y", '"+Y',          o("Yank line to clipboard"))

-- =============================================================================
-- WINDOW / SPLIT NAVIGATION
-- =============================================================================

-- Navigate splits with Ctrl + hjkl (no need for Ctrl-W prefix)
map("n", "<C-h>", "<C-w>h", o("Move to left split"))
map("n", "<C-l>", "<C-w>l", o("Move to right split"))
map("n", "<C-j>", "<C-w>j", o("Move to lower split"))
map("n", "<C-k>", "<C-w>k", o("Move to upper split"))

-- Resize splits with arrow keys
map("n", "<C-Up>",    ":resize -2<CR>",          o("Shrink split height"))
map("n", "<C-Down>",  ":resize +2<CR>",           o("Grow split height"))
map("n", "<C-Left>",  ":vertical resize -2<CR>",  o("Shrink split width"))
map("n", "<C-Right>", ":vertical resize +2<CR>",  o("Grow split width"))

-- Create splits
map("n", "<leader>sv", ":vsplit<CR>", o("Split vertically"))
map("n", "<leader>sh", ":split<CR>",  o("Split horizontally"))
map("n", "<leader>se", "<C-w>=",      o("Equalize split sizes"))
map("n", "<leader>sx", ":close<CR>",  o("Close current split"))

-- =============================================================================
-- FILE EXPLORER (nvim-tree)
-- =============================================================================

map("n", "<leader>e",  ":NvimTreeToggle<CR>",   o("Toggle file explorer"))
map("n", "<leader>ef", ":NvimTreeFocus<CR>",    o("Focus file explorer"))
map("n", "<leader>er", ":NvimTreeRefresh<CR>",  o("Refresh file explorer"))
map("n", "<leader>ec", ":NvimTreeCollapse<CR>", o("Collapse file explorer"))

-- =============================================================================
-- TELESCOPE (fuzzy finder)
-- =============================================================================

-- The <leader>f namespace = "find"
map("n", "<leader>ff", ":Telescope find_files<CR>",              o("Find files"))
map("n", "<leader>fg", ":Telescope live_grep<CR>",               o("Live grep"))
map("n", "<leader>fb", ":Telescope buffers<CR>",                 o("Find open buffers"))
map("n", "<leader>fh", ":Telescope help_tags<CR>",               o("Find help tags"))
map("n", "<leader>fr", ":Telescope oldfiles<CR>",                o("Recent files"))
map("n", "<leader>fc", ":Telescope commands<CR>",                o("Find commands"))
map("n", "<leader>fk", ":Telescope keymaps<CR>",                 o("Browse keymaps"))
map("n", "<leader>fd", ":Telescope diagnostics<CR>",             o("Find diagnostics"))
map("n", "<leader>fs", ":Telescope lsp_document_symbols<CR>",    o("Document symbols"))
map("n", "<leader>fw", ":Telescope grep_string<CR>",             o("Find word under cursor"))

-- =============================================================================
-- LSP
-- =============================================================================
-- These are applied globally here. If you prefer per-buffer LSP keymaps,
-- move them into your LSP on_attach callback instead.

-- The <leader>l namespace = "lsp"
map("n", "gd",         vim.lsp.buf.definition,      o("Go to definition"))
map("n", "gD",         vim.lsp.buf.declaration,     o("Go to declaration"))
map("n", "gr",         vim.lsp.buf.references,      o("Find references"))
map("n", "gi",         vim.lsp.buf.implementation,  o("Go to implementation"))
map("n", "K",          vim.lsp.buf.hover,            o("Hover documentation"))
map("n", "<C-s>",      vim.lsp.buf.signature_help,  o("Signature help"))

map("n", "<leader>lr", vim.lsp.buf.rename,            o("Rename symbol"))
map("n", "<leader>la", vim.lsp.buf.code_action,       o("Code actions"))
map("n", "<leader>lf", vim.lsp.buf.format,            o("Format file"))
map("n", "<leader>lt", vim.lsp.buf.type_definition,   o("Type definition"))

-- Diagnostics
map("n", "<leader>ld", vim.diagnostic.open_float,    o("Line diagnostics"))
map("n", "[d",         vim.diagnostic.goto_prev,     o("Prev diagnostic"))
map("n", "]d",         vim.diagnostic.goto_next,     o("Next diagnostic"))

-- =============================================================================
-- BUFFERS
-- =============================================================================

map("n", "<Tab>",   ":bnext<CR>",     o("Next buffer"))
map("n", "<S-Tab>", ":bprevious<CR>", o("Prev buffer"))
map("n", "<leader>bd", ":bdelete<CR>",  o("Close buffer"))

-- =============================================================================
-- ADD YOUR OWN SECTIONS BELOW
-- =============================================================================
-- Suggested namespaces to keep things tidy:
--   <leader>g  → Git (e.g. Gitsigns, Fugitive)
--   <leader>t  → Terminal (e.g. toggleterm)
--   <leader>d  → Debugger (e.g. nvim-dap)
--   <leader>u  → UI toggles (e.g. colorcolumn, wrap, relativenumber)
--
-- Example:
-- map("n", "<leader>gg", ":LazyGit<CR>", o("Open LazyGit"))
