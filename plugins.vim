let s:vim_cfg_path = fnamemodify($MYVIMRC, ':p:h')

packadd nvim.undotree
packadd nvim.difftool

call plug#begin(s:vim_cfg_path . '/plugged')

" Required by: telescope, copilot, codeium.nvim, neo-tree, cmake-tools.nvim
Plug 'nvim-lua/plenary.nvim'

" color schemes
Plug 'ishan9299/nvim-solarized-lua' " Has treesitter support
Plug 'folke/tokyonight.nvim'

Plug 'MunifTanjim/nui.nvim'  " dependency of neo-tree
Plug 'nvim-neo-tree/neo-tree.nvim'

if g:config_use_lightline
    Plug 'itchyny/lightline.vim'
else
    Plug 'nvim-lualine/lualine.nvim'
endif

Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tomtom/tcomment_vim'

Plug 'tpope/vim-dispatch'
" Plug 'radenling/vim-dispatch-neovim'
Plug 'datanoise/vim-dispatch-neovim'  " More maintained fork
Plug 'ilyachur/cmake4vim'

Plug 'sindrets/diffview.nvim'

if g:config_use_coc
    Plug 'neoclide/coc.nvim', {'branch': 'release'}
endif

if g:config_use_nvimlsp
    Plug 'mason-org/mason.nvim'
    Plug 'mason-org/mason-lspconfig.nvim'
    Plug 'WhoIsSethDaniel/mason-tool-installer.nvim'
    Plug 'neovim/nvim-lspconfig'
    Plug 'p00f/clangd_extensions.nvim'
    Plug 'nvimdev/lspsaga.nvim'
    Plug 'seblyng/nvim-echo-diagnostics'
    Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}  " Needed for hover highlighting
    Plug 'antosha417/nvim-lsp-file-operations'
    Plug 'chrisgrieser/nvim-lsp-endhints'
    Plug 'xzbdmw/colorful-menu.nvim'
    Plug 'barreiroleo/ltex_extra.nvim'
    Plug 'VidocqH/lsp-lens.nvim'
    " Plug 'Fildo7525/pretty_hover'
    Plug 'rmagatti/goto-preview'
    Plug 'chrisgrieser/nvim-rulebook'
    Plug 'rachartier/tiny-code-action.nvim'

    Plug 'nvim-neotest/nvim-nio'  " required by nvim-dap-ui

    Plug 'mfussenegger/nvim-dap'
    Plug 'LiadOz/nvim-dap-repl-highlights'
    Plug 'jonathan-elize/dap-info.nvim'
    Plug 'lucaSartore/nvim-dap-exception-breakpoints'

    Plug 'Jorenar/nvim-dap-disasm'
    " Plug 'igorlfs/nvim-dap-view'  " lighter alternative to nvim-dap-ui, but doesn't have a good call stack view at the moment
    Plug 'rcarriga/nvim-dap-ui'
    Plug 'theHamsta/nvim-dap-virtual-text'

    " Autocompletion
    Plug 'Saghen/blink.cmp', { 'tag': 'v1.9.1' }  " 1.10.0+ is bugged again and crashes nvim because of frizbee
    Plug 'rafamadriz/friendly-snippets'
    " Plug 'Saghen/blink.compat'
    " Plug 'quangnguyen30192/cmp-nvim-ultisnips'
    if g:config_use_copilot
        " Plug 'fang2hou/blink-copilot'
        Plug 'pxwg/blink-cmp-copilot-chat'
    endif
endif

" Automatically save session on quit
Plug 'rmagatti/auto-session'

" Automatically expand width of the current window
Plug 'anuvyklack/middleclass'  " dependency of windows.nvim
Plug 'anuvyklack/windows.nvim'
Plug 's1n7ax/nvim-window-picker'


" Edit the quickfix/location list freely
Plug 'itchyny/vim-qfedit'

Plug 'folke/lazydev.nvim'
Plug 'folke/trouble.nvim'
Plug 'folke/snacks.nvim'
Plug 'folke/paint.nvim'  " Easy custom highlight patterns
Plug 'stevearc/overseer.nvim'
Plug 'stevearc/conform.nvim'
Plug 'tommcdo/vim-exchange'
Plug 'NMAC427/guess-indent.nvim'
Plug 'Raimondi/delimitMate'

" Alternative to gitgutter, faster and works correctly with autocrlf false on Windows
Plug 'lewis6991/gitsigns.nvim'
" Plug 'airblade/vim-gitgutter'

Plug 'jeetsukumaran/vim-buffergator', { 'on': 'BuffergatorOpen' }
Plug 'majutsushi/tagbar', { 'on': 'TagbarOpen' }
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'

if !g:config_use_telescope
    Plug 'ctrlpvim/ctrlp.vim'
endif
Plug 'kshenoy/vim-signature'
Plug 'dense-analysis/ale'
" Plug 'Shougo/vimproc.vim' " TODO: Is this obsolete?
Plug 'dhruvasagar/vim-table-mode'
Plug 'kana/vim-textobj-indent'
Plug 'kana/vim-textobj-user'
Plug 'gaving/vim-textobj-argument'
Plug 'vim-scripts/ReplaceWithRegister'
Plug 'junegunn/vim-easy-align'
Plug 'osyo-manga/vim-over'
Plug 'farmergreg/vim-lastplace'
Plug 'romainl/vim-cool'  " improved hlsearch
Plug 'dominikduda/vim_current_word'
Plug 'lambdalisue/suda.vim'
Plug 'inkarkat/vim-ingo-library'
Plug 'inkarkat/vim-EnhancedJumps'
Plug 'MattesGroeger/vim-bookmarks'
Plug 'J-Cowsert/classlayout.nvim'
Plug 'evilwaveforms/disenchant'

" Scrollbar with diagnostics and search markers
if g:config_use_scrollbar
    Plug 'petertriho/nvim-scrollbar'
endif

" Move function arguments (and other delimited-by-something items) left and right.
Plug 'AndrewRadev/sideways.vim'

" Easy text exchange operator
Plug 'tommcdo/vim-exchange'

" Preview colours in source code while editing
" Plug 'ap/vim-css-color'

Plug 'rcarriga/nvim-notify'

" Required by barbar.nvim, dashboard-nvim and lsp stuff, neo-tree
Plug 'kyazdani42/nvim-web-devicons'

Plug 'nvim-telescope/telescope.nvim'
Plug 'nvim-telescope/telescope-ui-select.nvim'

" Fix CursorHold performance
" FIXME: Maybe remove, apparently not needed anymore
" Plug 'antoinemadec/FixCursorHold.nvim'

" Buffer bar
Plug 'romgrk/barbar.nvim'

Plug 'sakhnik/nvim-gdb'

if g:config_use_copilot
    " Plug 'github/copilot.vim'
    " Plug 'samodostal/copilot-client.lua'
    Plug 'zbirenbaum/copilot.lua'
    " Plug 'ravitemer/mcphub.nvim', { 'do': 'npm install -g mcp-hub@latest' }
    " Plug 'ravitemer/codecompanion-history.nvim'
    " Plug 'olimorris/codecompanion.nvim'
    Plug 'CopilotC-Nvim/CopilotChat.nvim'
elseif g:config_use_codeium
    Plug 'Exafunction/codeium.vim', { 'branch': 'main' }
endif

if g:config_use_dashboard
    " Startup screen
    " Plug 'mhinz/vim-startify'

    " Startup screen
    " Requires nvim-web-devicons
    Plug 'nvimdev/dashboard-nvim'
endif

if g:use_vim_omnisharp
    Plug 'OmniSharp/omnisharp-vim'
    Plug 'Shougo/echodoc.vim'
endif

" filetype stuff {{{
Plug 'vimperator/vimperator.vim'
Plug 'neoclide/jsonc.vim'
Plug 'mphe/vim-gdscript4'
Plug 'withgod/vim-sourcepawn'

Plug 'derekwyatt/vim-fswitch', { 'for': ['c', 'cpp'] }
Plug 'derekwyatt/vim-protodef', { 'for': ['c', 'cpp'] }
Plug 'tmhedberg/SimpylFold', { 'for': ['python', 'gdscript'] }
Plug 'Vimjas/vim-python-pep8-indent', { 'for': ['python', 'gdscript'] }
Plug 'vim-python/python-syntax', { 'for': ['python'] }

Plug 'lervag/vimtex', { 'for': 'tex' }

" If you don't have nodejs and yarn
" use pre build, add 'vim-plug' to the filetype list so vim-plug can update this plugin
" see: https://github.com/iamcco/markdown-preview.nvim/issues/50
Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}
" If you have nodejs
" Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }
Plug 'MeanderingProgrammer/render-markdown.nvim'

Plug 'tpope/vim-liquid', { 'for': 'liquid' }  " jekyll

" Plug 'mingchaoyan/vim-shaderlab'
Plug 'tikhomirov/vim-glsl', { 'for': 'glsl' }

Plug 'captbaritone/better-indent-support-for-php-with-html', { 'for': 'php' }
" Plug 'mattn/emmet-vim'  " Disabled because it adds keybindings with <c-y> prefix

" should be unnecessary because vim and neovim have qml support integrated now, but for some reason it doesn't work for me
Plug 'peterhoeg/vim-qml', { 'for': 'qml' }

Plug 'weirongxu/plantuml-previewer.vim', { 'for': 'plantuml' }
Plug 'mzlogin/vim-markdown-toc', { 'for': 'markdown' }  " Generate TOC in markdown files
Plug 'JafarDakhan/vim-gml', { 'for': 'gml' }
Plug 'shiracamus/vim-syntax-x86-objdump-d'
Plug 's3rvac/vim-syntax-jira'

" Interact with jupyter from neovim
Plug 'benlubas/molten-nvim', { 'do': ':UpdateRemotePlugins', 'for': 'python' }

" }}}


call plug#end()
