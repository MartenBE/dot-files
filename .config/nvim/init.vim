
" set $XDG_CONFIG_HOME to ~/.config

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

colorscheme martijn-vim-colorscheme

syntax on

" http://vim.wikia.com/wiki/VimTip83
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab

set colorcolumn=80

call plug#begin('~/.config/nvim/plugged')
    Plug 'vim-syntastic/syntastic'
    Plug 'vim-airline/vim-airline'
    Plug 'vim-airline/vim-airline-themes'
    Plug 'scrooloose/nerdtree', { 'on':  'NERDTreeToggle' }
    Plug 'Yggdroot/indentLine'
    Plug 'tomtom/tcomment_vim'
    Plug 'Valloric/YouCompleteMe'
    Plug 'djoshea/vim-autoread'
call plug#end()

autocmd BufEnter * silent! lcd %:p:h " Set the working directory to the current file

" *** keymap ******************************************************************
" http://vim.wikia.com/wiki/Mapping_keys_in_Vim_-_Tutorial_(Part_1)

let mapleader="\<SPACE>"

nmap <silent> <leader>ev :edit $MYVIMRC<CR> " Quickly edit the vimrc file
nmap <silent> <leader>sv :source $MYVIMRC<CR> " Quickly reload the vimrc file>

map <Leader>tn :NERDTreeToggle<CR>
map <Leader>tm :MinimapToggle<CR>
map <Leader>c :TComment<CR>
map <Leader>cb :TCommentBlock<CR>
map <Leader>tig :IndentGuidesToggle<CR>

map <Leader>f mzgg=G`z
map <Leader><Tab> :bNext<CR>

" *** syntastic ***************************************************************
" set statusline+=%#warningmsg#
" set statusline+=%{SyntasticStatuslineFlag()}
" set statusline+=%*

" let g:syntastic_always_populate_loc_list = 1
" let g:syntastic_auto_loc_list = 1
" let g:syntastic_check_on_open = 1
" let g:syntastic_check_on_wq = 0

" *** vim-airline *************************************************************

" let g:airline#extensions#tabline#enabled = 1
let g:airline_theme='jellybeans'
let g:airline_symbols_ascii = 1
let g:airline_detect_modified=1

" *** nerdtree ****************************************************************

let NERDTreeShowHidden=1 " Show hidden files
" autocmd vimenter * NERDTree " Show tree on boot
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif " Close vim if tree is the last open window

" *** tcomment ****************************************************************

" *** YouCompleteMe ***********************************************************

let g:ycm_global_ycm_extra_conf = $XDG_CONFIG_HOME . '/nvim/plugged/YouCompleteMe/third_party/ycmd/cpp/ycm/.ycm_extra_conf.py'
