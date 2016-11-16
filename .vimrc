
"General

set cul
set number

if has("gui_running")
	if has("gui_win32")
       set guifont=Consolas:h10:cANSI
	else
		set guifont=Inconsolata\ 12
  endif
endif

"Syntax coloring

colorscheme martijn-vim-colorscheme

"Code specific

syntax on

set tabstop=4
set softtabstop=4
set shiftwidth=4
set noexpandtab

set colorcolumn=110
highlight ColorColumn ctermbg=darkgray
