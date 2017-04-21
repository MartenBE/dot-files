
set background=dark

hi clear
if exists("syntax_on")
  syntax reset
endif

let g:colors_name = 'martijn-vim-colorscheme'

highlight Normal        ctermfg=7 ctermbg=0 guifg=#cecece guibg=#1e1e1e gui=none cterm=none
highlight Comment       ctermfg=2 guifg=#228b22 gui=none cterm=none

highlight Constant      ctermfg=3 guifg=#ee8262 gui=none cterm=none
highlight String        ctermfg=1 guifg=#ff4646 gui=none cterm=none
highlight Character     ctermfg=3 guifg=#ff4646 gui=none cterm=none
highlight Number        ctermfg=3 guifg=#ee8262 gui=none cterm=none
highlight Boolean       ctermfg=3 guifg=#ee8262 gui=none cterm=none
highlight Float         ctermfg=3 guifg=#ee8262 gui=none cterm=none

highlight Identifier    ctermfg=13 guifg=#ff80ff gui=none cterm=none
highlight Function      ctermfg=1 guifg=#00bfff gui=none cterm=none

highlight Statement     ctermfg=12 guifg=#569cd6 gui=none cterm=none
highlight Conditional   ctermfg=12 guifg=#569cd6 gui=none cterm=none
highlight Repeat        ctermfg=12 guifg=#569cd6 gui=none cterm=none
highlight Label         ctermfg=12 guifg=#569cd6 gui=none cterm=none
highlight Operator      ctermfg=14 guifg=#00ffff gui=none cterm=none
highlight Keyword       ctermfg=12 guifg=#569cd6 gui=none cterm=none
highlight Exception     ctermfg=12 guifg=#569cd6 gui=none cterm=none








highlight CursorLine    guibg=#292929 gui=none
highlight LineNr        ctermfg=8 guifg=#2b91af gui=none
highlight Boolean       ctermfg=3 guibg=#569cd6 gui=none
highlight PreProc       ctermfg=8 guifg=#9b9b9b gui=none
highlight Type          ctermfg=12 guifg=#569cd6 gui=none

highlight Error         ctermbg=12 guifg=#ff0000 gui=none
highlight Visual        ctermfg=15 ctermbg=12 guibg=#0e4583 gui=none
highlight VertSplit     ctermfg=8 ctermbg=0 

"   *Comment	any comment
"
" 	*Constant	any constant
" 	 String		a string constant: "this is a string"
" 	 Character	a character constant: 'c', '\n'
" 	 Number		a number constant: 234, 0xff
" 	 Boolean	a boolean constant: TRUE, false
" 	 Float		a floating point constant: 2.3e10
"
" 	*Identifier	any variable name
" 	 Function	function name (also: methods for classes)
"
" 	*Statement	any statement
" 	 Conditional	if, then, else, endif, switch, etc.
" 	 Repeat		for, do, while, etc.
" 	 Label		case, default, etc.
" 	 Operator	"sizeof", "+", "*", etc.
" 	 Keyword	any other keyword
" 	 Exception	try, catch, throw
"
" 	*PreProc	generic Preprocessor
" 	 Include	preprocessor #include
" 	 Define		preprocessor #define
" 	 Macro		same as Define
" 	 PreCondit	preprocessor #if, #else, #endif, etc.
"
" 	*Type		int, long, char, etc.
" 	 StorageClass	static, register, volatile, etc.
" 	 Structure	struct, union, enum, etc.
" 	 Typedef	A typedef
"
" 	*Special	any special symbol
" 	 SpecialChar	special character in a constant
" 	 Tag		you can use CTRL-] on this
" 	 Delimiter	character that needs attention
" 	 SpecialComment	special things inside a comment
" 	 Debug		debugging statements
"
" 	*Underlined	text that stands out, HTML links
"
" 	*Ignore		left blank, hidden  |hl-Ignore|
"
" 	*Error		any erroneous construct
"
" 	*Todo		anything that needs extra attention; mostly the
" 			keywords TODO FIXME and XXX
"
" -----------------------------------------------------------------------------
"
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
" 6 DarkCyan
" 7 Grey
" 8 DarkGrey
" 9 Red
" 10 Green
" 11 Yellow
" 12 DarkBlue
" 13 DarkMagenta
" 14 Cyan
" 15 White

