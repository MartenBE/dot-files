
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

highlight PreProc       ctermfg=8 guifg=#9b9b9b gui=none
highlight Include       ctermfg=8 guifg=#9b9b9b gui=none
highlight Define        ctermfg=8 guifg=#9b9b9b gui=none
highlight Macro         ctermfg=8 guifg=#9b9b9b gui=none
highlight PreCondit     ctermfg=8 guifg=#9b9b9b gui=none

highlight Type          ctermfg=12 guifg=#569cd6 gui=none
highlight StorageClass  ctermfg=12 guifg=#569cd6 gui=none
highlight Structure     ctermfg=12 guifg=#569cd6 gui=none
highlight Typedef       ctermfg=12 guifg=#569cd6 gui=none

" *Special	any special symbol
"  SpecialChar	special character in a constant
"  Tag		you can use CTRL-] on this
"  Delimiter	character that needs attention
"  SpecialComment	special things inside a comment
"  Debug		debugging statements

" *Underlined	text that stands out, HTML links

" *Ignore		left blank, hidden  |hl-Ignore|

" *Error		any erroneous construct

" *Todo		anything that needs extra attention; mostly the keywords TODO FIXME and XXX

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" These are the default highlighting groups.  These groups are used by the
" 'highlight' option default.  Note that the highlighting depends on the value
" of 'background'.  You can see the current settings with the ":highlight"
" command.
" ColorColumn	used for the columns set with 'colorcolumn'
" Conceal		placeholder characters substituted for concealed
" 		text (see 'conceallevel')
" Cursor		the character under the cursor
" CursorIM	like Cursor, but used when in IME mode |CursorIM|
" CursorColumn	the screen column that the cursor is in when 'cursorcolumn' is set
" CursorLine	the screen line that the cursor is in when 'cursorline' is set

highlight CursorLine guibg=#292929 gui=none

" Directory	directory names (and other special names in listings)
" DiffAdd		diff mode: Added line |diff.txt|
" DiffChange	diff mode: Changed line |diff.txt|
" DiffDelete	diff mode: Deleted line |diff.txt|
" DiffText	diff mode: Changed text within a changed line |diff.txt|
" EndOfBuffer	filler lines (~) after the end of the buffer.
" 		By default, this is highlighted like |hl-NonText|.
" TermCursor	cursor in a focused terminal
" TermCursorNC	cursor in an unfocused terminal
" ErrorMsg	error messages on the command line
" VertSplit	the column separating vertically split windows
" Folded		line used for closed folds
" FoldColumn	'foldcolumn'
" SignColumn	column where |signs| are displayed
" IncSearch	'incsearch' highlighting; also used for the text replaced with ":s///c"
" Substitute	|:substitute| replacement text highlighting
" LineNr		Line number for ":number" and ":#" commands, and when 'number' or 'relativenumber' option is set.

highlight LineNr ctermfg=8 guifg=#2b91af gui=none

" CursorLineNr	Like LineNr when 'cursorline' or 'relativenumber' is set for the cursor line.
" MatchParen	The character under the cursor or just before it, if it is a paired bracket, and its match. |pi_paren.txt|
" ModeMsg		'showmode' message (e.g., "-- INSERT --")
" MoreMsg		|more-prompt|
" NonText		'@' at the end of the window, characters from 'showbreak' and other characters that do not really exist in the text 
" 		(e.g., ">" displayed when a double-wide character doesn't fit at the end of the line). See also |hl-EndOfBuffer|.
highlight NonText guifg=#9b9b9b gui=none
" Normal		normal text
" Pmenu		Popup menu: normal item.
" PmenuSel	Popup menu: selected item.
" PmenuSbar	Popup menu: scrollbar.
" PmenuThumb	Popup menu: Thumb of the scrollbar.
" Question	|hit-enter| prompt and yes/no questions
" QuickFixLine	Current |quickfix| item in the quickfix window. Combined with |hl-CursorLine| when the cursor is there.
" Search		Last search pattern highlighting (see 'hlsearch').  Also used for similar items that need to stand out.
" SpecialKey	Unprintable characters: text displayed differently from what it really is. But not 'listchars' whitespace. |hl-Whitespace|
" SpellBad	Word that is not recognized by the spellchecker. |spell| Combined with the highlighting used otherwise.
" SpellCap	Word that should start with a capital. |spell| Combined with the highlighting used otherwise.
" SpellLocal	Word that is recognized by the spellchecker as one that is used in another region. |spell| Combined with the highlighting used otherwise.
" SpellRare	Word that is recognized by the spellchecker as one that is hardly ever used. |spell| Combined with the highlighting used otherwise.
" StatusLine	status line of current window
" StatusLineNC	status lines of not-current windows
" 		Note: if this is equal to "StatusLine" Vim will use "^^^" in
" 		the status line of the current window.
" TabLine		tab pages line, not active tab page label
" TabLineFill	tab pages line, where there are no labels
" TabLineSel	tab pages line, active tab page label
" Title		titles for output from ":set all", ":autocmd" etc.
" Visual		Visual mode selection
" WarningMsg	warning messages
" Whitespace	"nbsp", "space", "tab" and "trail" in 'listchars'
" WildMenu	current match in 'wildmenu' completion
"
" The 'statusline' syntax allows the use of 9 different highlights in the
" statusline and ruler (via 'rulerformat').  The names are User1 to User9.
"
" For the GUI you can use the following groups to set the colors for the menu,
" scrollbars and tooltips.  They don't have defaults.  This doesn't work for the
" Win32 GUI.  Only three highlight arguments have any effect here: font, guibg,
" and guifg.
"
" Menu		Current font, background and foreground colors of the menus.  Also used for the toolbar.
" 		Applicable highlight arguments: font, guibg, guifg.
"
" Scrollbar	Current background and foreground of the main window's scrollbars.
" 		Applicable highlight arguments: guibg, guifg.
"
" Tooltip		Current font, background and foreground of the tooltips.
" 		Applicable highlight arguments: font, guibg, guifg.
"
"

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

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

