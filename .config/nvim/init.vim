" set the $XDG_CONFIG_HOME to ~/.config

set ruler " show current row and column
set number " show line numbers
set autoread " check if the file has been changed
set encoding=utf-8 " enable UTF-8 support
set ignorecase
set smartcase

colorscheme martijn-vim-colorscheme

syntax on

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
call plug#end()


" *** Werkt niet door neovim client *******************************************

set guifont=Consolas:h10:cANSI
" if has("gui_running")
"     if has("gui_win32")
"         set guifont=Consolas:h10:cANSI
"     else
"         set guifont=Inconsolata\ 12
"     endif
"
"     colorscheme martijn-vim-colorscheme
" else
"     highlight ColorColumn ctermfg=darkgray
" endif

" *** keymap ******************************************************************
" http://vim.wikia.com/wiki/Mapping_keys_in_Vim_-_Tutorial_(Part_1)

map <Leader>tn :NERDTreeToggle<CR>
map <Leader>tm :MinimapToggle<CR>
map <Leader>tig :IndentGuidesToggle<CR>

" *** syntastic ***************************************************************
set statusline+=%#warningmsg#
set statusline+=%{SyntasticStatuslineFlag()}
set statusline+=%*

let g:syntastic_always_populate_loc_list = 1
let g:syntastic_auto_loc_list = 1
let g:syntastic_check_on_open = 1
let g:syntastic_check_on_wq = 0

" *** vim-indent-guides *******************************************************
let g:indent_guides_guide_size = 1

" *** vim-airline *************************************************************
let g:airline#extensions#tabline#enabled = 1
let g:airline_theme='jellybeans'
