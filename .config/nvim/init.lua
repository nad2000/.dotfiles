
if is_view ~= nil and vim.v.progname ==  "view" or is_view == 1 then
  is_view = true
end

--  enter the current millennium
vim.o.compatible = false
-- vim.o.autoread = true
-- vim.o.encoding='utf-8'
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.shell='/bin/zsh'
-- vim.o.hlsearch = true
vim.o.incsearch = true
vim.o.autochdir = true
vim.o.termguicolors = true
-- Switch between buffers without saving
-- vim.o.hidden = true
vim.opt.path:append("**")
vim.opt.scrolloff = 3
vim.opt.sidescrolloff = 3
vim.opt.wrapscan = true
vim.opt.encoding = "UTF-8"
vim.opt.splitbelow = true
-- vim.opt.clipboard:append("unnamedplus")
vim.opt.clipboard = "unnamedplus"

-- hybrid line number mode
if not is_view then
  vim.o.relativenumber = true
  vim.o.number = true
  vim.o.undofile = true
  vim.o.undodir = vim.env.HOME .. '/.vim/undo'  -- '$HOME/.vim/undo'
  vim.o.undolevels = 1000
  vim.o.undoreload = 10000
end
--
-- Leaders:
vim.g.mapleader = " " -- ","
-- vim.g.maplocalleader = "\\"

-- Automatically save the session when leaving Vim
vim_started_in_dir = vim.fn.getcwd()
-- execute "autocmd! VimLeave * mksession!" . vim_started_in_dir . "/.session.vim"
vim.cmd("autocmd! VimLeave * mksession!" .. vim_started_in_dir .. "/.session.vim")
-- ESC in trminal
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { noremap = true })

-- map key to dismiss search highlightedness
vim.keymap.set("n", "<bs>", ':noh<cr>')
-- Up, Down:
vim.keymap.set("n", "k", "gk", { noremap = true, silent = true, desc = 'Up' })
vim.keymap.set("n", "j", "gj", { noremap = true, silent = true, desc = 'Down' })

-- Switch between buffers with C-S-PageUp/PageDown:
vim.keymap.set({"i", "n"},  "<C-S-PageDown>", "<esc>:bn<cr>")
vim.keymap.set({"i", "n"},  "<C-S-PageUp>", "<esc>:bp<cr>")

-- Disable arrow keys
vim.keymap.set({"i", "n"},  "<up>", "<nop>")
vim.keymap.set({"i", "n"},  "<down>", "<nop>")
vim.keymap.set({"i", "n"},  "<left>", "<nop>")
vim.keymap.set({"i", "n"},  "<right>", "<nop>")

-- <ESC> from INSERT mode via 'jk':
vim.keymap.set({"i", "n", "v", "c"},  "jk", "<ESC>")
vim.keymap.set({"i", "n", "v", "c"},  "JK", "<ESC>")
vim.o.timeoutlen=400
vim.o.ttimeoutlen=80

-- stop c, s form yanking
vim.keymap.set({"n", "x"}, "c", '"_c')
vim.keymap.set({"n", "x"}, "s", '"_s')

vim.keymap.set("n", "<f10>", ":Goyo<cr>")
vim.keymap.set("i", "<f10>", "<c-o>:Goyo<cr>")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
vim.keymap.set("n", "<c-d>", "<c-d>zz", { remap = false})
vim.keymap.set("n", "<c-u>", "<c-u>zz", { remap = false})
vim.keymap.set("n", "<pagedown>", "<c-d>zz", { remap = false})
vim.keymap.set("n", "<pageup>", "<c-u>zz", { remap = false})
vim.keymap.set("n", "<s-down>", "<s-down>zz", { remap = false})
vim.keymap.set("n", "<s-up>", "<s-up>zz", { remap = false})
-- vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
-- vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("n", "<leader>bn", ":bn<cr>")
vim.keymap.set("n", "<leader>bp", ":bp<cr>")
vim.keymap.set("n", "<leader>sv", ":vsplit<cr>")
vim.keymap.set("n", "<leader>sh", ":split<cr>")
vim.keymap.set("n", "<Leader>e", ":Vex<cr>", { desc = "Open **netrw** file explorer" })
vim.keymap.set("n", "<Leader>ff", ":find ", { desc = "Find file in 'path'" })
-- vim.keymap.set("n", "<Leader>fg", ":Files<cr>", { desc = "FZF file finder" })
-- vim.keymap.set("n", "<Leader>fb", ":Buffers<cr>", { desc = "FZF buffer finder" })
-- vim.keymap.set("n", "<Leader>fl", ":BLines<cr>", { desc = "FZF lines in current buffer" })
-- vim.keymap.set("n", "<Leader>ft", ":Tags<cr>", { desc = "FZF tags in current project" })
vim.keymap.set("n", "<leader>pa", function() 
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	print("file: " .. path)
end, { desc = "Copy current file path to clipboard and print it out..." })

local vim = vim
local Plug = vim.fn['plug#']
vim.call('plug#begin', "~/.vim/plugged")
if not is_view then
  Plug 'nvim-lua/plenary.nvim'
  Plug('nvim-treesitter/nvim-treesitter', { ['do'] = ':TSUpdate' })

  -- LSP Configuration and Installer
  Plug 'neovim/nvim-lspconfig' -- Collection of configurations for built-in
  Plug 'williamboman/mason.nvim'
  Plug 'williamboman/mason-lspconfig.nvim'

  -- Autocompletion Engine & Sources
  Plug 'hrsh7th/nvim-cmp'
  Plug 'hrsh7th/cmp-nvim-lsp'
  Plug 'hrsh7th/cmp-buffer'
  Plug 'hrsh7th/cmp-path'
  -- Formatting
  Plug 'stevearc/conform.nvim'

  Plug 'tpope/vim-sensible'
  Plug 'vim-syntastic/syntastic'
  Plug 'motemen/vim-help-random'
  Plug 'tpope/vim-surround'
  Plug 'tpope/vim-repeat'
  Plug 'tpope/vim-dispatch'
  Plug 'fntlnz/atags.vim' -- helps you creating and updating your tag files
  Plug 'AndrewRadev/splitjoin.vim'  -- gS - split; gJ - join
  Plug('junegunn/fzf', { dir = '~/.fzf', [ 'do' ] = './install --all' })
  Plug 'ibhagwan/fzf-lua'
  Plug 'tpope/vim-fugitive'
  Plug 'tpope/vim-commentary' -- gc - toggle, gcap - comments out paragraph
  -- Plug 'ctrlpvim/ctrlp.vim' -- active fork of 'kien/ctrlp.vim'
  -- Plug 'jalvesaq/vimcmdline'
  Plug 'majutsushi/tagbar' -- provides an easy way to browse the tags of the current file and get an overview of its structure

  -- Python
  -- Plug 'google/yapf', { 'rtp': 'plugins/vim', 'for': 'python' }
  -- Automatically sort python imports
  Plug 'fisadev/vim-isort'
  Plug 'dense-analysis/ale'

  vim.g.vim_isort_map = ''
  Plug('psf/black', { tag = '19.10b0' })
  vim.g.black_linelength = 99

  -- Python syntax checking
  vim.g.syntastic_python_checkers = {'flake8'}
  vim.g.syntastic_always_populate_loc_list = 0
  vim.g.syntastic_auto_loc_list = 0
  vim.g.syntastic_check_on_open = 1
  vim.g.syntastic_check_on_wq = 0

  -- Goose
  Plug 'azorng/goose.nvim'

  --
  -- HTML
  Plug 'alvan/vim-closetag'
  Plug 'hansemschnokeloch/vim-jinja'

  -- Git
  Plug 'airblade/vim-gitgutter'

  Plug 'github/copilot.vim'
  -- Plug 'CopilotC-Nvim/CopilotChat.nvim'
  -- Plug 'devinceble/Tortoise-Typing'

  -- Local AI Plugins
  Plug 'milanglacier/minuet-ai.nvim'
  Plug 'olimorris/codecompanion.nvim'

  Plug 'rust-lang/rust.vim'
end

Plug 'jnurmine/Zenburn'
Plug 'christoomey/vim-tmux-navigator'
-- Plug 'alexghergh/nvim-tmux-navigation'
-- Plug('Valloric/YouCompleteMe', { ['do'] = './install.py --clang-completer --gocode-completer' })
Plug 'ojroques/nvim-hardline'
Plug 'junegunn/goyo.vim'
-- Plug 'nvim-lualine/lualine.nvim'
-- If you want to have icons in your statusline choose one of these
-- Plug 'nvim-tree/nvim-web-devicons'

-- Makrddonw support:
Plug('iamcco/markdown-preview.nvim', { ['do'] = 'cd app && npx --yes yarn install' })
-- Plug 'brianhuster/live-preview.nvim'
Plug 'MeanderingProgrammer/render-markdown.nvim'
vim.call('plug#end')

-- 1. Initialize Mason to automatically manage clangd
require('mason').setup()
require('mason-lspconfig').setup({
  ensure_installed = { 'clangd' }
})
-- 2. Configure the Autocompletion Engine (nvim-cmp)
local cmp = require('cmp')
cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept completion item
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
  }, {
    { name = 'buffer' },
    { name = 'path' },
  })
})
-- 3. Define the Clangd configuration settings
vim.lsp.config('clangd', {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders",
    "--fallback-style=llvm",
  },
  init_options = {
    fallbackFlags = { "-std=c23" }
  },
  -- Pass autocomplete capabilities to the native config framework
  capabilities = require('cmp_nvim_lsp').default_capabilities()
})

-- 4. Automatically start and attach clangd to C/C++ filetypes
vim.lsp.enable('clangd')
-- 5. Establish global keyboard shortcuts for code navigation
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    local opts = { buffer = ev.buf }
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts) -- Go to definition
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)        -- Show hover details
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts) -- Rename variable
    vim.keymap.set({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, opts) -- Code actions
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
  end,
})

-- 6. Setup auto-formatting on save via clang-format
require('conform').setup({
  formatters_by_ft = {
    c = { "clang-format" },
    cpp = { "clang-format" },
  },
  --[[ 
  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  }, 
  --]]
  format_on_save = function(bufnr)
    -- Skip formatting if disabled globally or for this specific buffer
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end

    -- Optional: Always skip auto-formatting for C/C++ files
    local ignore_filetypes = { c = true, cpp = true }
    if ignore_filetypes[vim.bo[bufnr].filetype] then
      return
    end

    return { timeout_ms = 500, lsp_format = "fallback" }
  end,
})
vim.api.nvim_create_user_command("FormatDisable", function(args)
  if args.bang then
    -- :FormatDisable! disables globally
    vim.g.disable_autoformat = true
  else
    -- :FormatDisable disables for the current buffer only
    vim.b.disable_autoformat = true
  end
end, { desc = "Disable autoformat-on-save", bang = true })

vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, { desc = "Re-enable autoformat-on-save" })

-- Default configuration with all available options
require('goose').setup({
  prefered_picker = nil,                     -- 'telescope', 'fzf', 'mini.pick', 'snacks', if nil, it will use the best available picker
  default_global_keymaps = true,             -- If false, disables all default global keymaps
  keymap = {
    global = {
      toggle = '<leader>gg',                 -- Open goose. Close if opened
      open_input = '<leader>gi',             -- Opens and focuses on input window on insert mode
      open_input_new_session = '<leader>gI', -- Opens and focuses on input window on insert mode. Creates a new session
      open_output = '<leader>go',            -- Opens and focuses on output window
      toggle_focus = '<leader>gt',           -- Toggle focus between goose and last window
      close = '<leader>gq',                  -- Close UI windows
      toggle_fullscreen = '<leader>gf',      -- Toggle between normal and fullscreen mode
      select_session = '<leader>gs',         -- Select and load a goose session
      goose_mode_chat = '<leader>gmc',       -- Set goose mode to `chat`. (Tool calling disabled. No editor context besides selections)
      goose_mode_auto = '<leader>gma',       -- Set goose mode to `auto`. (Default mode with full agent capabilities)
      goose_mode_approve = '<leader>gmp',    -- Set goose mode to `approve`. (Manual approval for all tool usage)
      goose_mode_smart_approve = '<leader>gms', -- Set goose mode to `smart_approve`. (Risk-based tool usage approval)
      configure_provider = '<leader>gp',     -- Quick provider and model switch from predefined list
      open_config = '<leader>g.',            -- Open goose config file
      inspect_session = '<leader>g?',        -- Inspect current session as JSON
      diff_open = '<leader>gd',              -- Opens a diff tab of a modified file since the last goose prompt
      diff_next = '<leader>g]',              -- Navigate to next file diff
      diff_prev = '<leader>g[',              -- Navigate to previous file diff
      diff_close = '<leader>gc',             -- Close diff view tab and return to normal editing
      diff_revert_all = '<leader>gra',       -- Revert all file changes since the last goose prompt
      diff_revert_this = '<leader>grt',      -- Revert current file changes since the last goose prompt
    },
    window = {
      submit = '<cr>',                     -- Submit prompt (normal mode)
      submit_insert = '<cr>',              -- Submit prompt (insert mode)
      close = '<esc>',                     -- Close UI windows
      stop = '<C-c>',                      -- Stop goose while it is running
      next_message = ']]',                 -- Navigate to next message in the conversation
      prev_message = '[[',                 -- Navigate to previous message in the conversation
      mention_file = '@',                  -- Pick a file and add to context. See File Mentions section
      toggle_pane = '<tab>',               -- Toggle between input and output panes
      prev_prompt_history = '<up>',        -- Navigate to previous prompt in history
      next_prompt_history = '<down>'       -- Navigate to next prompt in history
    }
  },
  ui = {
    window_type = "float",                 -- float|split
    window_width = 0.35,                   -- Width as percentage of editor width
    input_height = 0.15,                   -- Input height as percentage of window height
    fullscreen = false,                    -- Start in fullscreen mode (default: false)
    layout = "right",                      -- right|left|center (float window only)
    floating_height = 0.8,                 -- Height as percentage of editor height for "center" layout
    display_model = true,                  -- Display model name on top winbar
    display_goose_mode = false             -- Display mode on top winbar: auto|chat|approve|smart_approve
  },
  providers = {
    --[[
    Define available providers and their models for quick model switching
    anthropic|azure|bedrock|databricks|google|groq|ollama|openai|openrouter
    Example:
    openrouter = {
      "anthropic/claude-3.5-sonnet",
      "openai/gpt-4.1",
    },
    ollama = {
      "cogito:14b"
    }
    --]]
  },
  system_instructions = ""    -- Provide additional system instructions to customize the agent's behavior
})

vim.g.atags_build_commands_list = {
  "[[ $PWD != $HOME ]] && cd " .. vim_started_in_dir,
  "[[ $PWD != $HOME ]] && ctags --exclude=pgdata --exclude=static --exclude='*.css' --exclude='*.pyx'  --exclude='.*' --exclude='*.sqlite*' --exclude=staticfiles --exclude='private-media' --exclude='*.sqlite*' --exclude=$HOME --exclude='*.html' --exclude='*.js' --exclude='*.pxd' --exclude='*.pxi' -R -f tags.tmp",
  "[[ $PWD != $HOME ]] && LC_ALL=C awk 'length($0) < 400' tags.tmp > tags",
  "[[ $PWD != $HOME ]] && rm tags.tmp"
}
vim.g.closetag_filenames = "*.html,*.xhtml,*.phtml,*.js" -- for 'alvan/vim-closetag'

-- Nvim specific key mappings (for term). NB! it will conflit with FZF.
-- Enter term with 'A'
vim.cmd [[
  autocmd BufWinEnter,WinEnter term://* startinsert!
  tnoremap <silent> <c-h> <c-\><c-n>:TmuxNavigateLeft<cr>
  tnoremap <silent> <c-j> <c-\><c-n>:TmuxNavigateDown<cr>
  tnoremap <silent> <c-k> <c-\><c-n>:TmuxNavigateUp<cr>
  tnoremap <silent> <c-l> <c-\><c-n>:TmuxNavigateRight<cr>
  " tnoremap <silent> <c-\> <c-\><c-n>:TmuxNavigatePrevious<cr>
  tnoremap jk <c-\><c-n>
  tnoremap <c-s-PageDown> <c-\><c-n>:bn<cr>
  tnoremap <c-s-PageUp> <c-\><c-n>:bp<cr>
]]

-- Styling:
-- vim.g.zenburn_transparent = 0
vim.g.zenburn_color_also_Ignore = 1
vim.g.zenburn_unified_CursorColumn = 1
vim.g.zenburn_italic_Comment = 1
vim.g.zenburn_subdued_LineNr = 1
vim.g.zenburn_enable_TagHighlight = 1
vim.cmd.colorscheme("zenburn")
if not is_view then
  vim.o.colorcolumn = "80"
  -- vim.cmd "hi ColorColumn cterm=none ctermbg=darkgrey guibg=darkgrey"
  -- vim.cmd "hi ColorColumn cterm=none ctermbg=darkgrey guibg=darkgrey"
  vim.cmd "hi ColorColumn guibg=#434443 ctermbg=238 cterm=none"
end
vim.o.showcmd = false
vim.o.cursorline = true
vim.o.showmatch = true  -- show mattching part of the pair for [] {} and ()

vim.cmd [[
  hi Search cterm=NONE ctermfg=black ctermbg=blue
  hi Comment gui=italic cterm=italic
  hi SpellBad cterm=underline
]]

vim.keymap.set("n", "<S-h>", function()
    if vim.o.laststatus ==  0 or vim.o.cmdheight == 0 then
        --  vim.o.showmode = true
        vim.o.ruler = true
        vim.o.showcmd = true
        vim.o.laststatus = 2
        vim.o.cmdheight = 1
    else
        -- vim.o.showmode = false
        vim.o.ruler = false
        vim.o.showcmd = false
        vim.o.laststatus = 0
        vim.o.cmdheight = 0
    end
end)

vim.keymap.set("i", "<C-J>", 'copilot#Accept("\\<CR>")', {
    expr = true,
    replace_keycodes = false
})
vim.g.copilot_no_tab_map = true

-- Setup for Ollama
require("minuet").setup({
  provider = "openai_fim_compatible",
  provider_options = {
    openai_fim_compatible = {
      api_key = "TERM",
      name = "Ollama",
      end_point = "http://localhost:11434/v1/completions",
      model = "qwen2.5-coder:7b",
      optional = { max_tokens = 128, top_p = 0.9 },
    },
  },
  virtualtext = {
    -- Set to {} if you only want local completions when pressing a shortcut
    auto_trigger_ft = {}, 
    keymap = {
      accept = "<M-y>", -- Alt+y accepts local Ollama suggestion (leaves <Tab> for Copilot)
      next = "<M-]>",
      prev = "<M-[>",
    },
  },
})


-- TODO: migrate to vim.api.nvim_create_autocmd
-- Tab settings:

-- autoindent - indent when moving to the next line while writing code
-- expandtab - expand tabs into spaces
-- shiftwidth=n - when using the >> or << commands, shift lines by n spaces
vim.cmd [[
function SqlFormatter()
  set noai
  " set mappings...
  " make sure 'sqlparse' is installed: pip install sqlparse
  map ,pt  :%!sqlformat --reindent --keywords upper --identifiers lower -<CR>
endfunction
function SetVimPresentationMode()
  nnoremap <buffer> <Right> :n<CR>
  nnoremap <buffer> <Left> :N<CR>
  if !exists('#goyo')
    Goyo
  endif
endfunction
augroup FileTypes
  au!
  au BufNewFile,BufRead *.html,*.htm,*.shtml,*.stm set ft=jinja
  au BufWritePre *.py,*.c,*.php,*.html :%s/\s+$//ge
  " au BufWritePre *.py execute ':Black'
  au BufWritePost * call atags#generate()
  au BufNewFile,BufRead Jenkinsfile setf groovy
  au BufNewFile,BufRead *.slide call SetVimPresentationMode()
  au FileType html setl sw=2 sts=2 et | command HtmlBeautify :%!html-beautify --indent-size 2 --wrap-line-length 0 --unformatted pre,code,span --extra-liners pre,code,span --indent-with-tabs=false --preserve-newlines=true --max-preserve-newlines=10 --brace-style=collapse --end-with-newline --indent-inner-html=true --indent-scripts=normal --space-in-empty-paren=true --space-in-tag=true --wrap-attributes=auto --wrap-attributes-indent-size=2 --e4x=false --jslint-happy=false --keep-array-indentation=false --break-chained-methods=false --comma-first=false --operator-position=before-newline --indent-level=2 --indent-char=' ' --extra-liners=pre,code,span | command Paginate %s/\ \{10,\}\(\d\+\)\S*$/<!-- Page: \1 -->\r<a id="page-\1" title="Page \1"><\/a>\r<span role="doc-pagebreak" id="pg\1" aria-label="\1" title="Page \1" \/>\r<span xml:id="page\1" epub:type="pagebreak" aria-label="\1" title="Page \1" \/>/ | command BreakIntoParagraphs %s/^  /<\/p>\r\r<p>\r    /gc
  au FileType jinja,html,xhtml setl sw=2 sts=2 et | vmap <Leader>i S<i> | vmap <Leader>b S<b> | vmap <Leader>u S<u> | nmap <Leader>i ysiw<i> | nmap <Leader>b ysiw<b> | nmap <Leader>u ysiw<u>
  au Filetype python set ts=8 sts=4 sw=4 sr et ai | iabbrev <buffer> iff if:<esc>i
  au Filetype python nnoremap <LocalLeader>i :!isort %<CR><CR>  " Import re-sorting (https://github.com/timothycrosley/isort)
  au FileType python nnoremap <LocalLeader>= :0,$!yapf<CR>  " Code formating with YAPF (https://github.com/google/yapf)
  " au FileType python vmap <c-s-y> :call yapf#YAPF()<cr>
  " au FileType python imap <c-s-y> <c-o>:call yapf#YAPF()<cr>
  au FileType python nmap <c-s-b> <c-o>:keepmarks Black<cr>
  au FileType python imap <c-s-b> <c-o>:keepmarks Black<cr>
  " au FileType python let g:ale_linters = {'python': ['flake8']}
  au FileType javascript setlocal sw=2 | iabbrev <buffer> iff if ()<esc>i
  au FileType javascript noremap <buffer>  <c-f> :call JsBeautify()<cr>
  au FileType json noremap <buffer> <c-f> :call JsonBeautify()<cr>
  au FileType jsx noremap <buffer> <c-f> :call JsxBeautify()<cr>
  au FileType html noremap <buffer> <c-f> :call HtmlBeautify()<cr>
  au FileType css noremap <buffer> <c-f> :call CSSBeautify()<cr>
  au FileType javascript vnoremap <buffer>  <c-f> :call RangeJsBeautify()<cr>
  au FileType json vnoremap <buffer> <c-f> :call RangeJsonBeautify()<cr>
  au FileType jsx vnoremap <buffer> <c-f> :call RangeJsxBeautify()<cr>
  au FileType html vnoremap <buffer> <c-f> :call RangeHtmlBeautify()<cr>
  au FileType css vnoremap <buffer> <c-f> :call RangeCSSBeautify()<cr>
  au Filetype sh set ts=8 sts=2 sw=2 sr et ai nowrap
  au Filetype vim setlocal ts=8 sts=2 sw=2 sr et ai nowrap
  au Filetype go setlocal ts=4 sts=4 sw=4 sr noet
  au FileType yaml setlocal ts=2 sts=2 sw=2 et ai
  au FileType lua setlocal ts=2 sts=2 sw=2 et ai
  au FileType go nmap <Leader>r <Plug>(go-run)
  au FileType go nmap <Leader>b <Plug>(go-build)
  au FileType go nmap <Leader>t <Plug>(go-test)
  au FileType go nmap <Leader>c <Plug>(go-coverage)
  au FileType go nmap <Leader>gb <Plug>(go-doc-browser)
  au FileType go nmap <Leader>s <Plug>(go-implements)
  au FileType go nmap <Leader>i <Plug>(go-info)
  au FileType sql call SqlFormatter()
  """ au Filetype cpp set sts=2 sw=2 sr et cino=:0,g0,(0,Ws,l1
  """ au Filetype cpp ClangFormatAutoEnable
  "autocmd FileType tex set autoindent
  " Set the make program (rubber)
  au FileType tex set makeprg=rubber\ --inplace\ --maxerr\ 1\ \ --pdf\ --short\ --quiet\ --force\ %
  " Mappings for compiling Latex file
  au FileType tex nmap <buffer> <C-T> :!latexmk -pdf %<CR>
  "autocmd FileType tex nmap <buffer> <C-T> :!rubber --pdf --force --short %<CR>
  au FileType tex nmap <buffer> T :!open -a Skim %<.pdf %<.pdf<CR><CR>
  " au FileType tex nmap <buffer> C :!rubber --clean<CR>
  " Skeleton files
  " au! BufNewFile * silent! 0r ~/.vim/skel/template.%
augroup END
" let g:ale_fix_on_save = 1
nmap <F8> :TagbarToggle<CR>
]]
vim.g.ale_linters = {
    python = {'ruff'},
}
vim.g.ale_fixers = {
    python = {'ruff', 'remove_trailing_lines', 'trim_whitespace'},
}
vim.g.ale_fix_on_save = 1
vim.g.ale_lint_on_text_changed = 'always'
vim.g.ale_lint_on_save = 1
vim.g.ale_python_flake8_executable = ''
vim.g.ale_python_pylint_executable = ''
vim.g.ale_python_pycodestyle_executable = ''
-- C23 complient:
vim.g.ale_c_gcc_options = '-std=c23 -Wall'
vim.g.ale_c_cc_options = '-std=c23 -Wall'
vim.g.ale_c_clang_options = '-std=c23 -Wall'
vim.g.ale_c_cppcheck_options = '--std=c23'
vim.g.ale_linters_ignore = {
  c = { 'clangcheck' },
  cpp = { 'clangcheck' },
}


if is_view then
  vim.keymap.set("n", "Q", "gq")
  vim.keymap.set("n", "q", "gq")
  -- vim.keymap.set("n", " ", "<c-d>", { noremap = true, silent = true })
  vim.keymap.set("n", " ", "<c-d>")
  vim.o.showmode = false
  vim.o.number = false
  vim.o.list = false
  vim.o.modifiable = false
else
  require('hardline').setup {}
  require 'nvim-treesitter'.setup {
    -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
    install_dir = vim.fn.stdpath('data') .. '/site',

    ensure_installed = { "c", "cpp", "python", "lua", "javascript", "html", "htmldjango", "css", "json", "yaml", "go" },

    -- Install parsers synchronously (only applied to `ensure_installed`)
    sync_install = false,
    
    -- Automatically install missing parsers when entering buffer
    auto_install = true,

    highlight = {
      enable = true, -- false will disable the whole extension
      additional_vim_regex_highlighting = false,
    },
    
    -- Optional: Enable indentation
    indent = { enable = true },
  }

  -- require("CopilotChat").setup()
  -- Why YCM is so user unfiendly:
  vim.g.ycm_confirm_extra_conf = 0
  vim.g.ycm_collect_identifiers_from_tags_files = 1 -- Let YCM read tags from Ctags file
  vim.g.ycm_use_ultisnips_completer = 1 -- Default 1, just ensure
  vim.g.ycm_seed_identifiers_with_syntax = 1 -- Completion for programming language's keyword
  vim.g.ycm_complete_in_comments = 1 -- Completion in comments
  vim.g.ycm_complete_in_strings = 1 -- Completion in string
  vim.g.ycm_global_ycm_extra_conf = "~/.vim/.ycm_c-c++_conf.py"
end

-- Cipboard for all operations
-- set clipboard+=unnamedplus  " better to user '*' or '+' register
if vim.fn.has('wsl') == 1 then
  if vim.fn.executable('clip.exe') then
    vim.g.clipboard = {
      name = 'clip-wsl',
      copy = {
        ['+'] = 'clip.exe',
        ['*'] = 'clip.exe',
      },
      paste = {
        ['+'] = 'powershell.exe -c Get-Clipboard -Raw',
        ['*'] = 'powershell.exe -c Get-Clipboard -Raw',
      },
      cache_enabled = 0,
    }
  elseif vim.fn.executable('win32yank.exe') then
    vim.g.clipboard = {
      name = 'win32yank-wsl',
      copy = {
        ['+'] = 'win32yank.exe -i --crlf',
        ['*'] = 'win32yank.exe -i --crlf',
      },
      paste = {
        ['+'] = 'win32yank.exe -o --lf',
        ['*'] = 'win32yank.exe -o --lf',
      },
      cache_enabled = 0,
    }
  else
    vim.g.clipboard = {
      name = 'myClipboard',
      copy = {
          ['+'] = {'tmux', 'load-buffer', '-'},
          ['*'] = {'tmux', 'load-buffer', '-'},
        },
      paste = {
          ['+'] = {'tmux', 'save-buffer', '-'},
          ['*'] = {'tmux', 'save-buffer', '-'},
      },
      cache_enabled = 1,
    }
  end
end

-- Go to the last cursor location when a file is opened
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function()
    local last_pos_line = vim.fn.line("''")
    local total_lines = vim.fn.line("$")
    if last_pos_line > 0 and last_pos_line <= total_lines then
      vim.cmd("normal! g`\"")
    end
  end,
})

--[[
Zoom-in/out:
^w_ -- increases the hight to the max
^w| -- increases the width to the max
]]
-- noremap Zz <c-w>_ \| <c-w>\|
vim.keymap.set({"n", "o", "s", "v"}, "Zz", "<c-w>_ | <c-w>|")
-- ^w= -- makes all windows the same height & width
-- noremap Zo <c-w>=
vim.keymap.set({"n", "o", "s", "v"}, "Zo", " <c-w>=")
-- vim: set ts=8 sts=2 sw=2 et ai:
