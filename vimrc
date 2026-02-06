" Settings mostly copied from freeCodeCamp.org

set nocompatible

" Enable True Color support (Crucial for Ghostty!)
set termguicolors

" Force Vim to use the correct escape sequences for True Color
" (This fixes the issue where colors/cursor settings are ignored in Ghostty/TMUX)
let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"

filetype on
filetype plugin on
filetype indent on

" ######################################################
" ##############  vim-plug section start  ##############

" copied from https://github.com/junegunn/vim-plug/wiki/tutorial to set up
" plugins
" Plugins will be downloaded under the specified directory.
call plug#begin(has('nvim') ? stdpath('data') . '/plugged' : '~/.vim/plugged')

" Declare the list of plugins.
 Plug 'tpope/vim-sensible'
 Plug 'junegunn/seoul256.vim'
 Plug 'wojciechkepka/vim-github-dark'
 Plug 'vim-airline/vim-airline'
 Plug 'vim-airline/vim-airline-themes'

" List ends here. Plugins become visible to Vim after this call.
call plug#end()

" ##############  vim-plug section end  ################
" ######################################################

" Enable airline
let g:airline_powerline_fonts = 1 " If you have patched fonts, otherwise 0
let g:airline_theme='ghdark' " Or just 'dark'

" set to highlight cursor number
set cursorline
set cursorlineopt=number
autocmd ColorScheme * highlight CursorLineNr cterm=bold term=bold gui=bold

" Set cursor to Light Grey block with Black text for readability
autocmd ColorScheme * highlight Cursor guifg=Black guibg=LightGrey ctermfg=Black ctermbg=LightGrey

" Enable blinking
" set guicursor=
" set guicursor+=n-v-c:blinkon1-blinkoff400

" Set color scheme.
"" colorscheme default
colorscheme ghdark

" Add relative line numbers.
" remove "relative" for standard numbering
set relativenumber

" Add line number shown on current line
set number

" Turn syntax highlighting on.
syntax on

" Highlight cursor line vertically
"" set cursorcolumn

" Set status bar at bottom to two rows
set laststatus=2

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
