" ########  plugin stuff under this line  ########
" install instructions are here: https://github.com/junegunn/vim-plug
call plug#begin()

" The default plugin directory will be as follows:
"   - Vim (Linux/macOS): '~/.vim/plugged'
"   - Vim (Windows): '~/vimfiles/plugged'
"   - Neovim (Linux/macOS/Windows): stdpath('data') . '/plugged'
" You can specify a custom plugin directory by passing it as the argument
"   - e.g. `call plug#begin('~/.vim/plugged')`
"   - Avoid using standard Vim directory names like 'plugin'
" Make sure you use single quotes


"    Plug 'tpope/vim-sensible'
    Plug 'preservim/nerdtree'
    Plug 'wojciechkepka/vim-github-dark'
    Plug 'vim-airline/vim-airline'

call plug#end()

" ########  plugin stuff above this line  ########




" my initial settings mostly copied from freeCodeCamp.org

set nocompatible
filetype on
filetype plugin on
filetype indent on

colorscheme ghdark
" colorscheme slate


set termguicolors

" Add relative line numbers
set relativenumber

" Add line numbers
set number

" Turn syntax highlighting on.
syntax on

" Highlight cursor line horizontally
" set cursorline

" Highlight cursor line vertically
"" set cursorcolumn

" Set shift width to 4 spaces.
set shiftwidth=4

" Set tab width to 4 columns.
set tabstop=4

" Use space characters instead of tabs.
set expandtab

" While searching though a file incrementally highlight matching characters as you type.
set incsearch

" Show the mode you are on the last line.
set showmode

" Show matching words during a search.
set showmatch

" Use highlighting when doing a search.
set hlsearch

" Set the commands to save in history default number is 20.
set history=1000

" Enable auto completion menu after pressing TAB.
set wildmenu

" Make wildmenu behave like similar to Bash completion.
set wildmode=list:longest

" There are certain files that we would never want to edit with Vim.
" Wildmenu will ignore files with these extensions.
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx


" this will hopefully highlight statusbar depending on mode
" it works with built-in themes, but not ghdark :-(
augroup ModeAwareHighlight
  autocmd!
  autocmd InsertEnter * hi StatusLine guibg=red ctermbg=red
  autocmd InsertLeave * hi StatusLine guibg=blue ctermbg=blue
augroup END

" Exit Vim if NERDTree is the only window remaining in the only tab.
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | call feedkeys(":quit\<CR>:\<BS>") | endif

" If another buffer tries to replace NERDTree, put it in the other window, and bring back NERDTree.
autocmd BufEnter * if winnr() == winnr('h') && bufname('#') =~ 'NERD_tree_\d\+' && bufname('%') !~ 'NERD_tree_\d\+' && winnr('$') > 1 |
    \ let buf=bufnr() | buffer# | execute "normal! \<C-W>w" | execute 'buffer'.buf | endif

