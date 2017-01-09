
set background=dark

hi clear
if exists("syntax_on")
  syntax reset
endif

let g:colors_name = 'martijn-vim-colorscheme'

highlight Normal         guifg=#bebebe     guibg=#1e1e1e   gui=none
highlight CursorLine     guibg=#292929                     gui=none
highlight LineNr         guifg=#2b91af                     gui=none
highlight Constant       guifg=#ee8262                     gui=none
highlight String         guifg=#ff4646                     gui=none
highlight Character      guifg=#ff4646                     gui=none
highlight Boolean        guibg=#569cd6                     gui=none
highlight Comment        guifg=#228b22                     gui=none
highlight PreProc        guifg=#9b9b9b                     gui=none
highlight Type           guifg=#569cd6                     gui=none
highlight Statement      guifg=#569cd6                     gui=none
highlight Identifier     guifg=#ff80ff                     gui=none
highlight Function       guifg=#00bfff                     gui=none
highlight Error          guifg=#ff0000                     gui=none
highlight Visual         guibg=#0e4583                     gui=none
highlight ColorColumn    ctermfg=darkgray
