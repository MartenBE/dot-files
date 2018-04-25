
" set $XDG_CONFIG_HOME to ~/.config
let $NVIM_TUI_ENABLE_TRUE_COLOR=1
if $COLORTERM ==? "truecolor"
    set termguicolors
endif


set ruler " show current row and column
set cursorline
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
set breakindent " https://bluz71.github.io/2017/05/15/vim-tips-tricks.html
set showbreak=░░░░ " →
set splitbelow " Open new split panes to right and bottom, which feels more natural than Vim’s default
set splitright
" set signcolumn=yes

" For showing whitespace characters
set listchars=tab:»\ ,space:•,eol:¶

" http://vim.wikia.com/wiki/VimTip83
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
"
let &colorcolumn="80,120" " Highlights the last column
" let &colorcolumn="80," . join(range(120, 999), ",") " Highlights everything past 120
"
" Install Vim Plug if not installed
if executable("curl")
    if empty(glob('~/.config/nvim/autoload/plug.vim'))
        silent !curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
        autocmd VimEnter * PlugInstall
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
Plug 'Shougo/deoplete.nvim', { 'do': ':UpdateRemotePlugins' }
Plug 'zchee/deoplete-clang'
Plug 'vim-scripts/occur.vim'
Plug 'rhysd/vim-clang-format'
Plug 'craigemery/vim-autotag'
Plug 'chrisbra/csv.vim'
" Plug 'Valloric/vim-operator-highlight'
" Plug 'octol/vim-cpp-enhanced-highlight'
Plug 'fidian/hexmode'
" Plug 'airblade/vim-gitgutter'
Plug 'chrisbra/changesPlugin'
call plug#end()

colorscheme martijn-vim-colorscheme
syntax on

autocmd BufEnter * silent! lcd %:p:h " Set the working directory to the current file

" Disable arrow keys
" no <down> <Nop>
" no <left> <Nop>
" no <right> <Nop>
" no <up> <Nop>
" ino <down> <Nop>
" ino <left> <Nop>
" ino <right> <Nop>
" ino <up> <Nop>
" vno <down> <Nop>
" vno <left> <Nop>
" vno <right> <Nop>
" vno <up> <Nop>

if has('win32')
    let g:python3_host_prog=$PYTHON3_BIN " e.g. 'C:\ProgramData\Anaconda3\python.exe'
    " let g:python_host_prog='../python.exe'
endif

let g:loaded_sql_completion = 0 " Vermijden fout: 'SQLComplete: The dbext plugin must be loaded for dynamic SQL completion'

" *** keymap *******************************************************************
" http://vim.wikia.com/wiki/Mapping_keys_in_Vim_-_Tutorial_(Part_1)

let mapleader = "\<SPACE>"

nmap <silent> <leader>ev :edit $MYVIMRC<CR> " Quickly edit the vimrc file
nmap <silent> <leader>sv :source $MYVIMRC<CR> " Quickly reload the vimrc file>

nmap <Leader>s :split<CR>
nmap <Leader>v :vsplit<CR>
map <Leader>f mzgg=G`z " Format buffer
nmap <Leader><Tab> :bn<CR>
nmap <Leader>d :bd<CR>
nmap <Leader>tws :set list!<CR> " Toggle view whitespace
nnoremap <C-q> :bp\|bd #<CR>

let g:html_indent_script1 = "inc"
let g:html_indent_style1 = "inc"
let g:html_indent_inctags = "html,body,head"

" *** vim-airline **************************************************************

let g:airline#extensions#tabline#enabled = 1
let g:airline_theme = 'jellybeans'
let g:airline_symbols_ascii = 1
let g:airline_detect_modified = 1
let g:airline_powerline_fonts = 1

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
autocmd FileType json let g:indentLine_enabled=0let
let g:tex_conceal = ""

" *** tcomment *****************************************************************

map <Leader>c :TComment<CR>
map <Leader>cb :TCommentBlock<CR>

" *** deoplete *****************************************************************

" $ cflags -R -V .

let g:deoplete#enable_at_startup = 1

" *** deoplete-clang ***********************************************************

let g:deoplete#sources#clang#libclang_path=$LIBCLANG_BIN
let g:deoplete#sources#clang#clang_header=$CLANG_BIN
" e.g.
"   $LIBCLANG_BIN = '/usr/lib64/libclang.so', on GNU/Linux: [sudo] find / -name libclang.so
"   $CLANG_BIN = '/usr/lib64/clang'
" or
"   $LIBCLANG_BIN = 'C:\Program Files\LLVM\bin\libclang.dll'
"   $CLANG_BIN = 'C:\Program Files\LLVM\lib\clang'

set completeopt -=preview " https://github.com/zchee/deoplete-clang/issues/55

" *** vim-trailing-whitespace **************************************************

map <Leader>dw :FixWhitespace<CR>

" *** clangformat **************************************************************

autocmd FileType c,cpp,objc nnoremap <buffer><Leader>f :ClangFormat<CR>
autocmd FileType c,cpp,objc vnoremap <buffer><Leader>f :ClangFormat<CR>

" https://github.com/rhysd/vim-clang-format
let g:clang_format#style_options = {
            \ "Standard" : "C++11",
            \ "AccessModifierOffset" : -4,
            \ "AlignAfterOpenBracket" : "Align",
            \ "AlignTrailingComments" : "false",
            \ "AlignOperands" : "true",
            \ "AllowShortCaseLabelsOnASingleLine" : "false",
            \ "AllowShortBlocksOnASingleLine" : "false",
            \ "AllowShortFunctionsOnASingleLine" : "None",
            \ "AllowShortIfStatementsOnASingleLine" : "false",
            \ "AllowShortLoopsOnASingleLine" : "false",
            \ "AlwaysBreakAfterReturnType" : "None",
            \ "BinPackArguments" : "false",
            \ "BinPackParameters" : "false",
            \ "BreakBeforeBinaryOperators" : "NonAssignment",
            \ "BreakBeforeBraces" : "Allman",
            \ "BreakBeforeTernaryOperators" : "true",
            \ "BreakConstructorInitializers" : "BeforeComma",
            \ "BreakStringLiterals" : "false",
            \ "ColumnLimit" : 120,
            \ "ConstructorInitializerAllOnOneLineOrOnePerLine" : "true",
            \ "ConstructorInitializerIndentWidth" : 0,
            \ "ContinuationIndentWidth" : 8,
            \ "DerivePointerAlignment" : "false",
            \ "IndentWidth" : 4,
            \ "JavaScriptQuotes" : "Double",
            \ "JavaScriptWrapImports" : "true",
            \ "PointerAlignment" : "Left",
            \ "ReflowComments" : "false",
            \ "SortIncludes" : "true",
            \ "SortUsingDeclarations" : "true",
            \ "SpaceAfterCStyleCast" : "true",
            \ "SpaceAfterTemplateKeyword" : "true",
            \ "SpaceBeforeAssignmentOperators" : "true",
            \ "SpaceBeforeParens" : "ControlStatements",
            \ "SpacesBeforeTrailingComments" : 1,
            \ "TabWidth" : 4,
            \ "UseTab" : "Never" }

" IndentPPDirectives : AfterHash,
" SpaceBeforeInheritanceColon : true,
" SpaceBeforeCtorInitializerColon : true,
" SpaceBeforeRangeBasedForLoopColon : true,

" *** vim-closetag *************************************************************

" filenames like *.xml, *.html, *.xhtml, ...
" Then after you press <kbd>&gt;</kbd> in these files, this plugin will try to close the current tag.

let g:closetag_filenames = '*.html,*.xhtml,*.phtml'

" *** Custom functions *********************************************************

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

" *** gitgutter ****************************************************************

set updatetime=100
let g:gitgutter_max_signs = 500  " default value
let g:gitgutter_map_keys = 0
let g:gitgutter_sign_added = '++'
let g:gitgutter_sign_modified = '**'
let g:gitgutter_sign_removed = '--'
let g:gitgutter_sign_removed_first_line = '^^'
let g:gitgutter_sign_modified_removed = 'ww'
highlight GitGutterAddLine    ctermfg=2 guifg=#228b22 gui=bold cterm=bold
highlight GitGutterChangeLine ctermfg=4 guifg=#569cd6 gui=bold cterm=bold
highlight GitGutterDeleteLine ctermfg=1 guifg=#ff4646 gui=bold cterm=bold

" *** changesPlugin ************************************************************

highlight ChangesSignTextAdd ctermfg=2 guifg=#228b22 gui=bold cterm=bold
highlight ChangesSignTextCh  ctermfg=4 guifg=#569cd6 gui=bold cterm=bold
highlight ChangesSignTextDel ctermfg=1 guifg=#ff4646 gui=bold cterm=bold

" *** Useful info **************************************************************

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
