-- =============================================================================
-- options.lua
-- =============================================================================
-- Core Neovim settings. All options use the vim.opt API for consistency.
-- Organized into sections so it's easy to find and extend anything later.
-- =============================================================================

local opt = vim.opt

-- =============================================================================
-- INDENTATION
-- =============================================================================

opt.tabstop     = 4      -- A tab character looks like 4 spaces
opt.shiftwidth  = 8      -- >> and << shift by 4 spaces
opt.softtabstop = 8      -- Tab in insert mode inserts 4 spaces
opt.expandtab   = true   -- Always insert spaces, never tab characters
opt.smartindent = false   -- Auto-indent new lines based on syntax
opt.autoindent  = true   -- Carry indent from previous line

-- =============================================================================
-- LINE NUMBERS
-- =============================================================================

opt.number         = true  -- Show absolute line number on the current line
opt.relativenumber = false  -- Show relative numbers on all other lines

-- =============================================================================
-- APPEARANCE
-- =============================================================================

opt.cursorline  = true   -- Highlight the line the cursor is on
opt.signcolumn  = "yes"  -- Always show the sign column (prevents layout shifts)
opt.colorcolumn = "80"   -- Subtle guide at 80 chars (remove if you find it noisy)
opt.scrolloff   = 12      -- Keep 12 lines above/below cursor when scrolling
opt.sidescrolloff = 8    -- Keep 8 columns left/right when side-scrolling
opt.wrap        = false  -- Don't wrap long lines (horizontal scroll instead)
opt.showmode    = false  -- Mode is already shown by statusline plugins
opt.cmdheight   = 1      -- Command bar height
opt.pumheight   = 10     -- Max items visible in the completion popup

-- Whitespace characters (shown because you enabled it)
opt.list        = true
opt.listchars   = {
	tab      = "→ ",   -- Tabs (won't appear since expandtab is on, but just in case)
	trail    = "·",    -- Trailing spaces
	nbsp     = "␣",    -- Non-breaking spaces
	extends  = "»",    -- Line continues beyond right edge
	precedes = "«",    -- Line continues beyond left edge
}

-- =============================================================================
-- SEARCH
-- =============================================================================

opt.hlsearch   = true   -- Highlight all matches after a search
opt.incsearch  = true   -- Show matches incrementally as you type
opt.ignorecase = true   -- Case-insensitive search by default ...
opt.smartcase  = true   -- ... unless the pattern contains an uppercase letter

-- =============================================================================
-- SPLITS
-- =============================================================================

opt.splitright = true   -- Vertical splits open to the right
opt.splitbelow = true   -- Horizontal splits open below

-- =============================================================================
-- FILES & ENCODING
-- =============================================================================

opt.encoding     = "utf-8"
opt.fileencoding = "utf-8"
opt.undofile     = false  -- No persistent undo (enable & set undodir if you want it later)
opt.swapfile     = false  -- No swap files
opt.backup       = false  -- No backup files
opt.autoread     = true   -- Reload file if changed outside Neovim

-- =============================================================================
-- EDITOR BEHAVIOR
-- =============================================================================

opt.mouse       = "a"        -- Enable mouse support in all modes
opt.clipboard   = "unnamedplus" -- Sync Neovim's default register with system clipboard
opt.updatetime  = 250        -- Faster CursorHold events (used by LSP hover, gitsigns)
opt.timeoutlen  = 500        -- ms to wait for a mapped key sequence to complete
opt.completeopt = { "menuone", "noselect" } -- Completion: show menu, don't auto-select
opt.backspace   = { "indent", "eol", "start" } -- Sensible backspace behavior

-- Folding (manual by default; switch to "expr" if you add nvim-ufo or treesitter folds)
opt.foldmethod = "manual"
opt.foldenable = false   -- Start with all folds open
opt.shadafile = "NONE"

-- =============================================================================
-- COLORS
-- =============================================================================

-- Using default terminal colors (as selected).
-- If you ever switch to a true-color theme, uncomment the lines below:
-- opt.termguicolors = true

-- =============================================================================
-- ADD YOUR OWN SECTIONS BELOW
-- =============================================================================
-- Some popular additions when your config grows:
--
-- opt.termguicolors = true          -- enable when adding a colorscheme
-- opt.undofile      = true          -- persistent undo across sessions
-- opt.undodir       = os.getenv("HOME") .. "/.vim/undodir"
-- opt.spelllang     = { "en_us" }   -- spell checking language
-- opt.spell         = true          -- enable spell checking
-- opt.conceallevel  = 2             -- needed for some markdown/note plugins
