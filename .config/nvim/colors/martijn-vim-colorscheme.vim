
set background=dark

hi clear
if exists("syntax_on")
    syntax reset
endif

let g:colors_name = 'martijn-vim-colorscheme'

highlight Normal                ctermfg=7 ctermbg=0 guifg=#d4d4d4 guibg=#1a1a1a gui=none cterm=none
highlight Comment               ctermfg=2 guifg=#6a9955 gui=none cterm=none
highlight Constant              ctermfg=3 guifg=#ee8262 gui=none cterm=none
highlight String                ctermfg=1 guifg=#ff4646 gui=none cterm=none
highlight! link Character       String
highlight! link Number          Constant
highlight! link Boolean         Constant
highlight! link Float           Constant
highlight Identifier            ctermfg=6 guifg=#ff80ff gui=none cterm=bold
highlight Function              ctermfg=1 guifg=#00bfff gui=none cterm=bold
highlight Keyword               ctermfg=4 guifg=#569cd6 gui=none cterm=bold
highlight! link Statement       Keyword
highlight! link Conditional     Keyword
highlight! link Repeat          Keyword
highlight! link Label           Keyword
highlight Operator              ctermfg=6 guifg=#00ffff gui=none cterm=bold
highlight! link Exception       Keyword
highlight PreProc               ctermfg=8 guifg=#9b9b9b gui=none cterm=none
highlight! link Include         PreProc
highlight! link Define          PreProc
highlight! link Macro           PreProc
highlight! link PreCondit       PreProc
highlight! link Type            Keyword
highlight! link StorageClass    Keyword
highlight! link Structure       Keyword
highlight! link Typedef         Keyword
highlight Todo                  ctermfg=3 guifg=#FFFFFF guibg=#FF0000 gui=none cterm=bold
highlight ColorColumn           guibg=#4d0000 gui=none
highlight! link SideColumn      Normal
highlight CursorLine            guibg=#292929 gui=none
highlight! link DiffAdd         Comment
highlight! link DiffChange      Keyword
highlight! link DiffDelete      String
highlight! link VertSplit LineNr
highlight LineNr                ctermfg=6 guifg=#858585 gui=none cterm=none
highlight! link SignColumn      Normal
highlight NonText               guifg=#9b9b9b gui=none
highlight PMenu                 guifg=#9b9b9b guibg=#000000 gui=none
highlight PMenuSel              guifg=#000000 guibg=#a9a9a9 gui=none

" Custom
highlight IndentGuide           guifg=#404040 gui=none
highlight VirtColumn            guifg=#404040 gui=none

