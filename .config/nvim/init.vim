" set the $XDG_CONFIG_HOME to ~/.config

set ruler " show current row and column
set number " show line numbers
set autoread " check if the file has been changed
set encoding=utf-8 " enable UTF-8 support

GuiFont! Consolas:h10:cANSI

colorscheme martijn-vim-colorscheme
highlight ColorColumn ctermfg=darkgray

syntax on

set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab

set colorcolumn=80

call plug#begin('~/.config/nvim/plugged')
    Plug 'vim-airline/vim-airline'
    Plug 'nathanaelkane/vim-indent-guides'
    Plug 'scrooloose/nerdtree', { 'on':  'NERDTreeToggle' }
    Plug 'severin-lemaignan/vim-minimap', { 'on': 'MinimapToggle' }
call plug#end()


" *** Werkt niet door neovim client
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

map <Leader>tn :NERDTreeToggle<CR>
map <Leader>tm :MinimapToggle<CR>
