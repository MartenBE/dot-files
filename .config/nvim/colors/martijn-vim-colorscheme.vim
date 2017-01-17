
set background=dark

hi clear
if exists("syntax_on")
  syntax reset
endif

let g:colors_name = 'martijn-vim-colorscheme'

highlight Normal         ctermfg=7 ctermbg=0 guifg=#bebebe guibg=#1e1e1e gui=none
highlight CursorLine     guibg=#292929 gui=none
highlight LineNr         ctermfg=8 guifg=#2b91af gui=none
highlight Constant       ctermfg=3 guifg=#ee8262 gui=none
highlight String         ctermfg=1 guifg=#ff4646 gui=none
highlight Character      ctermfg=1 guifg=#ff4646 gui=none
highlight Boolean        ctermfg=3 guibg=#569cd6 gui=none
highlight Comment        ctermfg=2 guifg=#228b22 gui=none
highlight PreProc        ctermfg=8 guifg=#9b9b9b gui=none
highlight Type           ctermfg=12 guifg=#569cd6 gui=none
highlight Statement      ctermfg=12 guifg=#569cd6 gui=none
highlight Identifier     ctermfg=3 guifg=#ff80ff gui=none
highlight Function       ctermfg=1 guifg=#00bfff gui=none
highlight Error          ctermbg=12 guifg=#ff0000 gui=none
highlight Visual         ctermfg=15 ctermbg=12 guibg=#0e4583 gui=none
highlight ColorColumn    ctermfg=darkgray

" gui=...
" -----------------------------------------------------------------------------
" bold
" underline
" reverse
" italic
" none

" cterm colors
" -----------------------------------------------------------------------------
" 0 Black 
" 1 DarkRed
" 2 Green
" 3 Brown, DarkYellow
" 4 DarkBlue
" 5 Magenta
" 6 Cyan
" 7 Grey
" 8 DarkGrey
" 9 Red
" 10 Green
" 11 Yellow
" 12 DarkBlue
" 13 DarkMagenta
" 14 Cyan
" 15 White


" NR-16   NR-8    COLOR NAME 
" 0       0       Black
" 1       4       DarkBlue
" 2       2       DarkGreen
" 3       6       DarkCyan
" 4       1       DarkRed
" 5       5       DarkMagenta
" 6       3       Brown, DarkYellow
" 7       7       LightGray, LightGrey, Gray, Grey
" 8       0*      DarkGray, DarkGrey
" 9       4*      Blue, LightBlue
" 10      2*      Green, LightGreen
" 11      6*      Cyan, LightCyan
" 12      1*      Red, LightRed
" 13      5*      Magenta, LightMagenta
" 14      3*      Yellow, LightYellow
" 15      7*      White

