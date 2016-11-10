
set background=dark

hi clear
if exists("syntax_on")
  syntax reset
endif

let g:colors_name = 'martijn-vim-colorscheme'

hi Normal 		  guifg=#bebebe		guibg=#1e1e1e	gui=none
hi CursorLine 	  guibg=#292929						gui=none
hi LineNr 		  guifg=#2b91af						gui=none
hi Constant		  guifg=#ee8262						gui=none
hi String 		  guifg=#ff4646						gui=none
hi Character 	  guifg=#ff4646						gui=none
hi Boolean 		  guibg=#569cd6						gui=none
hi Comment 		  guifg=#228b22						gui=none
hi PreProc 		  guifg=#9b9b9b						gui=none
hi Type 		  guifg=#569cd6						gui=none
hi Statement 	  guifg=#569cd6						gui=none
hi Identifier 	  guifg=#ff80ff						gui=none
hi Function 	  guifg=#00bfff						gui=none
hi Error 		  guifg=#ff0000						gui=none
hi Visual 		  guibg=#0e4583						gui=none