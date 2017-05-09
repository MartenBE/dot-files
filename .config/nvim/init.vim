
" set $XDG_CONFIG_HOME to ~/.config
let $NVIM_TUI_ENABLE_TRUE_COLOR=1
if $COLORTERM ==? "truecolor"
    set termguicolors
endif

set ruler " show current row and column
set number " show line numbers
set autoread " check if the file has been changed
set encoding=utf-8 " enable UTF-8 support
set hlsearch
set incsearch
set ignorecase
set smartcase
set gdefault
set hidden " Hides buffers instead of closing them
set nobackup
set noswapfile
set clipboard+=unnamedplus

colorscheme martijn-vim-colorscheme

syntax on

" http://vim.wikia.com/wiki/VimTip83
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab

set colorcolumn=80

call plug#begin('~/.config/nvim/plugged')
    Plug 'vim-airline/vim-airline'
    Plug 'vim-airline/vim-airline-themes'
    Plug 'scrooloose/nerdtree', { 'on':  'NERDTreeToggle' } " filetree
    Plug 'Yggdroot/indentLine'
    Plug 'tomtom/tcomment_vim'
    " Plug 'Valloric/YouCompleteMe' " syntax
    Plug 'djoshea/vim-autoread' " auto-update changed files
    Plug 'bronson/vim-trailing-whitespace'
    Plug 'Shougo/deoplete.nvim', { 'do': ':UpdateRemotePlugins' }
    Plug 'vim-scripts/occur.vim'
call plug#end()

autocmd BufEnter * silent! lcd %:p:h " Set the working directory to the current file

" *** keymap ******************************************************************
" http://vim.wikia.com/wiki/Mapping_keys_in_Vim_-_Tutorial_(Part_1)

let mapleader = "\<SPACE>"
" let commandkey = :
" noremap ; :
" noremap : ;

nmap <silent> <leader>ev :edit $MYVIMRC<CR> " Quickly edit the vimrc file
nmap <silent> <leader>sv :source $MYVIMRC<CR> " Quickly reload the vimrc file>

nmap <Leader>s :split<CR>
nmap <Leader>v :vsplit<CR>
map <Leader>f mzgg=G`z " Format buffer
nmap <Leader><Tab> :bn<CR>
nmap <Leader>d :bd<CR>

" *** vim-airline *************************************************************

" let g:airline#extensions#tabline#enabled = 1
let g:airline_theme = 'jellybeans'
let g:airline_symbols_ascii = 1
let g:airline_detect_modified = 1

" *** nerdtree ****************************************************************

let NERDTreeShowHidden=1 " Show hidden files
" autocmd vimenter * NERDTree " Show tree on boot
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif " Close vim if tree is the last open window

map <Leader>tn :NERDTreeToggle<CR>

" *** indentLine **************************************************************

map <Leader>tig :IndentGuidesToggle<CR>

" *** tcomment ****************************************************************

map <Leader>c :TComment<CR>
map <Leader>cb :TCommentBlock<CR>

" *** deoplete ****************************************************************

" $ cflags -R -V . --fields+=language (???)

let g:deoplete#enable_at_startup = 1

" *** YouCompleteMe ***********************************************************

"let g:ycm_global_ycm_extra_conf = $XDG_CONFIG_HOME . '/nvim/plugged/YouCompleteMe/third_party/ycmd/cpp/ycm/.ycm_extra_conf.py'

"map <Leader>gd :YouCompleteMe GoToDefinition<CR>
"map <Leader>gd :YouCompleteMe GoToDeclaration<CR>

" *** vim-trailing-whitespace *************************************************

map <Leader>dw :FixWhitespace<CR>

