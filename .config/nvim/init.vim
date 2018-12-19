
" set $XDG_CONFIG_HOME to ~/.config
let $NVIM_TUI_ENABLE_TRUE_COLOR=1
if $COLORTERM ==? "truecolor"
    set termguicolors
endif

" ******************************************************************************

set ruler " show current row and column
set cursorline " highlight cursorline
set number " show line numbers

set autoread " check if the file has been changed
set encoding=utf-8 " enable UTF-8 support

set hlsearch " Highlight found searches
set incsearch " Shows the match while typing
set ignorecase " Ignore case by default
set smartcase " Make search case sensitive only if it contains uppercase letters
set wrapscan " Search again from top when reached the bottom

set gdefault
set clipboard^=unnamedplus
set breakindent " https://bluz71.github.io/2017/05/15/vim-tips-tricks.html

set splitbelow " Open new split panes to right and bottom, which feels more natural than Vim’s default
set splitright
set fillchars=vert:\ 

set noswapfile " Don't use swapfile
set nobackup " Don't create backup files

" For showing whitespace characters
set nolist " Do not show listchars by default
set listchars=tab:»\ ,space:•,eol:¶,nbsp:␣,trail:•,extends:⟩,precedes:⟨
set showbreak=↪ " ░░░░ → ↪

" http://vim.wikia.com/wiki/VimTip83
set tabstop=4 " Tell vim how many columns a tab counts for
set softtabstop=4 " control how many columns vim uses when you hit Tab in insert mode
set shiftwidth=4 " Control how many columns text is indented with the reindent operations
set expandtab " Hitting Tab in insert mode will produce the appropriate number of spaces

set showcmd " Show command
" set nowrap " Don't wrap lines

let &colorcolumn="80,120" " Highlights the last column

" ******************************************************************************

" Install Vim Plug if not installed
if executable("curl")
    if empty(glob('~/.config/nvim/autoload/plug.vim'))
        silent !curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
        autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
    endif
endif

call plug#begin('~/.config/nvim/plugged')
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'scrooloose/nerdtree', { 'on':  'NERDTreeToggle' } " filetree
Plug 'Yggdroot/indentLine'
Plug 'tomtom/tcomment_vim'
Plug 'djoshea/vim-autoread' " auto-update changed files
Plug 'bronson/vim-trailing-whitespace'
Plug 'ncm2/ncm2'
Plug 'roxma/nvim-yarp' " ncm2 requires nvim-yarp
Plug 'ncm2/ncm2-bufword'
Plug 'ncm2/ncm2-path'
Plug 'autozimu/LanguageClient-neovim', { 'branch': 'next', 'do': 'bash install.sh' }
Plug 'chrisbra/csv.vim'
Plug 'chrisbra/changesPlugin'
Plug 'alvan/vim-closetag'
Plug 'sakhnik/nvim-gdb'
Plug 'https://gitlab.com/Lenovsky/nuake.git'
Plug 'fidian/hexmode'
Plug 'junegunn/fzf.vim'
call plug#end()

colorscheme martijn-vim-colorscheme
syntax on

" *** keymap *******************************************************************
" http://vim.wikia.com/wiki/Mapping_keys_in_Vim_-_Tutorial_(Part_1)

let mapleader = "\<SPACE>"

nmap <silent> <leader>ev :edit $MYVIMRC<CR> " Quickly edit the vimrc file
nmap <silent> <leader>rv :source $MYVIMRC<CR> " Quickly reload the vimrc file>
nnoremap <silent> <leader>/ /search_disabled<CR> " enable/disable search highlight

nmap <Leader>s :split<CR>
nmap <Leader>v :vsplit<CR>
map <Leader>f mzgg=G`z " Format buffer
nmap <Leader><Tab> :bn<CR>
nmap <Leader>tws :set list!<CR> " Toggle view whitespace

" *** hexmode ******************************************************************

nmap <Leader>hm :Hexmode<CR>

" *** vim-airline **************************************************************

let g:airline#extensions#tabline#enabled = 1
let g:airline_theme = 'jellybeans'
let g:airline_symbols_ascii = 1
let g:airline_detect_modified = 1
let g:airline_powerline_fonts = 1

" *** nuake ********************************************************************

nnoremap <F4> :Nuake<CR>
inoremap <F4> <C-\><C-n>:Nuake<CR>
tnoremap <F4> <C-\><C-n>:Nuake<CR>

let g:nuake_position = 1 " 0: horizontal, 1: vertical (default 0)
let g:nuake_size = 0.5 " (default 0.25)

" *** nerdtree *****************************************************************

let NERDTreeShowHidden=1 " Show hidden files
" autocmd vimenter * NERDTree " Show tree on boot
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif " Close vim if tree is the last open window
"
map <Leader>tn :NERDTreeToggle<CR>

" *** indentLine ***************************************************************

map <Leader>tig :IndentGuidesToggle<CR>

" https://vi.stackexchange.com/questions/12520/markdown-in-neovim-which-plugin-sets-conceallevel-2/12521#12521
autocmd FileType markdown let g:indentLine_enabled=0
autocmd FileType json let g:indentLine_enabled=0
let g:tex_conceal = ""
let g:indentLine_char = '┆,' " ¦, ┆, │, ⎸, or ▏

" *** tcomment *****************************************************************

map <Leader>c :TComment<CR>
map <Leader>cb :TCommentBlock<CR>

let g:tcomment#filetype#guess = 0

" call tcomment#type#Define('c', '// %s')

" *** ncm2 *********************************************************************

set completeopt=noinsert,menuone,noselect " note that must keep noinsert in completeopt, the others is optional
autocmd BufEnter * call ncm2#enable_for_buffer() " enable ncm2 for all buffer

let g:ncm2#complete_length = 2

" *** LanguageClient ***********************************************************

set hidden
set signcolumn=yes

" https://github.com/autozimu/LanguageClient-neovim/blob/next/doc/LanguageClient.txt

let g:LanguageClient_loggingFile = '/tmp/LanguageClient.log'
let g:LanguageClient_loggingLevel = 'INFO'
let g:LanguageClient_serverStderr = '/tmp/LanguageServer.log'
let g:LanguageClient_autoStart = 1
let g:LanguageClient_serverCommands = {}

" weghalen als sql server is toegevoegd
let g:loaded_sql_completion = 0 " Vermijden fout: 'SQLComplete: The dbext plugin must be loaded for dynamic SQL completion'
let g:omni_sql_no_default_maps = 1

if executable('clangd')
    let g:LanguageClient_serverCommands.c = ['clangd']
    let g:LanguageClient_serverCommands.cpp = ['clangd']
    autocmd FileType c,cpp,objc nnoremap <buffer><Leader>f :call LanguageClient_textDocument_formatting()<CR>
" else
"     echo "LSP: clangd not installed!\n"
endif

if executable('html-languageserver')
    let g:LanguageClient_serverCommands.html = ['html-languageserver', '--stdio'] " npm install -g vscode-html-languageserver-bin

    set formatexpr=LanguageClient#textDocument_rangeFormatting_sync()
    autocmd FileType html nnoremap <buffer><Leader>f gggqG<CR>

    " Add this to .vim/settings.json
    "
    " {
    " "html": {
    " 	"format": {
    " 		"enable": true
    " 	}
    " }
" else
"     echo "LSP: html-languageserver not installed!\n"
endif

if executable('css-languageserver')
    let g:LanguageClient_serverCommands.css = ['css-languageserver', '--stdio'] " npm install -g vscode-css-languageserver-bin

    set formatexpr=LanguageClient#textDocument_rangeFormatting_sync()
    autocmd FileType css nnoremap <buffer><Leader>f gggqG<CR>

    " Add this to .vim/settings.json
    "
    " {
    " "css": {
    " 	"format": {
    " 		"enable": true
    " 	}
    " }
" else
"     echo "LSP: css-languageserver not installed!\n"
endif

if executable('json-languageserver')
    let g:LanguageClient_serverCommands.json = ['json-languageserver', '--stdio'] " npm install -g vscode-json-languageserver-bin

    set formatexpr=LanguageClient#textDocument_rangeFormatting_sync()
    autocmd FileType json nnoremap <buffer><Leader>f gggqG<CR>

    " Add this to .vim/settings.json
    "
    " {
    " "json": {
    " 	"format": {
    " 		"enable": true
    " 	}
    " }
" else
"     echo "LSP: json-languageserver not installed!\n"
endif

if executable('javascript-typescript-stdio')
    let g:LanguageClient_serverCommands.javascript = ['javascript-typescript-stdio'] " npm install -g javascript-typescript-langserver
    " autocmd FileType javascript nnoremap <buffer><Leader>f :call LanguageClient_textDocument_formatting()<CR> " Nog niet geimplementeerd
" else
"     echo "LSP: javascript-typescript-stdio not installed!\n"
endif

if executable('pyls')
    let g:LanguageClient_serverCommands.python = ['pyls'] " pip install 'python-language-server[all]'
    autocmd FileType python nnoremap <buffer><Leader>f :call LanguageClient_textDocument_formatting()<CR>
" else
"     echo "LSP: pyls not installed!\n"
endif

if executable('bash-language-server')
    let g:LanguageClient_serverCommands.sh = ['bash-language-server'] " npm -g install bash-language-server
    autocmd FileType sh nnoremap <buffer><Leader>f :call LanguageClient_textDocument_formatting()<CR>
" else
"     echo "LSP: bash-language-server not installed!\n"
endif

if executable('docker-langserver')
    let g:LanguageClient_serverCommands.docker = ['docker-langserver', '--stdio'] " npm -g install dockerfile-language-server-nodejs
    autocmd FileType sh nnoremap <buffer><Leader>f :call LanguageClient_textDocument_formatting()<CR>
" else
"     echo "LSP: docker-langserver not installed!\n"
endif

" *** vim-trailing-whitespace **************************************************

map <Leader>dw :FixWhitespace<CR>

" *** changesPlugin ************************************************************

highlight ChangesSignTextAdd ctermfg=2 guifg=#228b22 gui=bold cterm=bold
highlight ChangesSignTextCh  ctermfg=4 guifg=#569cd6 gui=bold cterm=bold
highlight ChangesSignTextDel ctermfg=1 guifg=#ff4646 gui=bold cterm=bold

" *** vim-closetag *************************************************************

let g:closetag_filenames = '*.xml,*.htm,*.html,*.xhtml,*.phtml,*.php'

" *** fzf **********************************************************************

nnoremap <leader>p :History<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>t :Files<CR>

" ******************************************************************************
" *** Custom functions *********************************************************
" ******************************************************************************

function! DrawHRule(end_column)
    let l:fillstr = input("Enter character for horizontal rule: ")
    let l:length = a:end_column - col("$") + 1 " Amount of chars to fill
    let l:amount_of_full_fillstr = float2nr(floor(l:length / strlen(l:fillstr))) " amount of full length fillstrings
    let l:part_of_fillstr = strpart(l:fillstr, 0, (l:length % strlen(l:fillstr))) " first part of fillstring to append, so that all chars to fill are filled
    let l:hr = repeat(l:fillstr, l:amount_of_full_fillstr) . l:part_of_fillstr
    let l:current_line = getline('.')
    let l:appended_line = l:current_line . l:hr
    call setline('.', l:appended_line)
endfunction

map <Leader>dr :call DrawHRule(&colorcolumn)<CR>

" https://github.com/vim-scripts/occur.vim/blob/master/plugin/occur.vim

function! Occur()
    let l:pattern = input("Pattern: ")

    if !empty(l:pattern)
        let @/ = l:pattern
    elseif empty(@/)
        echo "There was no search pattern in @"
        return
    endif

    cexpr "Occur result:"
    cclose

    let original_errorformat = &errorformat
    let &errorformat = '%l:%m'

    let expr = 'caddexpr line(".") . ":" . getline(".")'
    exec 'silent keepjumps g/' . @/ . '/' . expr

    let &errorformat = original_errorformat

    rightbelow copen
endfunction

map <Leader>o :call Occur()<CR>

" ******************************************************************************
" *** Useful info **************************************************************
" ******************************************************************************

" There is an art to exiting properly from Vim. :x is (I'd argue) a better way than :wq to exit Vim, because it only saves the buffer if the buffer is modified. ZZ is a synonym for :x so that works as well if you prefer that.
"
" This, :x rather than :wq, makes a difference if, for example, you're on a header file that's transitively included in a gazillion translation units in a project that takes forever to build. Particularly if :wq would save no real changes but just a touch, it can be a frustrating waste of time and even a kick out of zone if you were in flow.
"
" Related, there's also the contrast between :w and :up, AKA :write and :update. I personally have a mapping for :update and I avoid :w and :wq. This is what many IDEs and GUI editors do too, if that bears any motivation.
"
" And, there's also :wa, for updating all modified buffers. A misnomer, since there's a w there even though it does an :update and not a :write. And of course :wqa, which again is an update all and quit rather than a write all and quit. Useful for quickly exiting from a successful merge resolution.
"
" And finally, I love :cq, Vim's ejecting seat. It means abandon and quit with an error. Programs that fork $EDITOR generally listen for the return code, so this is the way to communicating to them a "cancel". I do that for example when a manual merge conflict resolution gets hairy and I want to start again. Exiting with an error immediately communicates to Git that the merge failed, so Git doesn't accidentally accept my mess.
"
" So there you have it. I just spent 5 paragraphs on exiting from Vim. oO
"
" Anyway, the wiki should say <ESC>:x<RET> and not <ESC>:wq<RET> :)
"
