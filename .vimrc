" Enable relative line numbering
set number
set rnu

" Enable syntax highlighting
syntax enable

" Enable line wrapping
set wrap

" Set tab width
set tabstop=4
set shiftwidth=4
set expandtab

" Enable auto-indentation
set smartindent

" Search as characters are entered
set incsearch

" Highlight search results
set hlsearch

" Enable smart case search
set ignorecase
set smartcase

" Enable mouse support
set mouse=a

" Map Ctrl-l to Esc
imap <C-l> <Esc>
nmap <C-l> <Esc>

call plug#begin()
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'
Plug 'dense-analysis/ale'
Plug 'unblevable/quick-scope'
call plug#end()

