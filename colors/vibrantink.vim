" Vim color scheme
"
" Name:         vibrantink.vim
" Maintainer:   Jo Vermeulen <jo.vermeulen@gmail.com> 
" Last Change:  30 Jul 2007 
" License:      public domain
" Version:      1.2
"
" This scheme should work in the GUI and in xterm's 256 color mode. It won't
" work in 8/16 color terminals.
"
" I based it on John Lam's initial VibrantInk port to Vim [1]. Thanks to a
" great tutorial [2], I was able to convert it to xterm 256 color mode. And
" of course, credits go to Justin Palmer for creating the original VibrantInk
" TextMate color scheme [3].
"
" [1] http://www.iunknown.com/articles/2006/09/04/vim-can-save-your-hands-too
" [2] http://frexx.de/xterm-256-notes/
" [3] http://encytemedia.com/blog/articles/2006/01/03/textmate-vibrant-ink-theme-and-prototype-bundle

set background=dark
hi clear
if exists("syntax_on")
   syntax reset
endif

let g:colors_name = "vibrantink"

highlight link diffAdded String
highlight link diffRemoved Statement
highlight link diffLine PreProc
highlight link diffSubname Comment
highlight clear SignColumn

" Each group carries both cterm* (256-color terminals) and gui* (GUI and
" 'termguicolors') attributes, so it looks the same either way. The background
" is set explicitly: ctermbg=NONE would show the terminal's own background.
if !has('nvim')
  set t_Co=256
endif

highlight Normal ctermfg=White ctermbg=16 guifg=White guibg=Black
highlight Cursor ctermfg=Black ctermbg=Yellow guifg=Black guibg=Yellow
highlight Keyword ctermfg=202 guifg=#FF6600
highlight Define ctermfg=202 guifg=#FF6600
highlight Comment ctermfg=98 guifg=#9933CC
highlight Type ctermfg=White guifg=White gui=NONE
highlight rubySymbol ctermfg=66 guifg=#339999 gui=NONE
highlight Identifier ctermfg=White guifg=White gui=NONE
highlight rubyStringDelimiter ctermfg=82 guifg=#66FF00
highlight rubyInterpolation ctermfg=White guifg=White
highlight rubyPseudoVariable ctermfg=66 guifg=#339999
highlight Constant ctermfg=228 guifg=#FFEE98
highlight Function ctermfg=220 guifg=#FFCC00 gui=NONE
highlight Include ctermfg=220 guifg=#FFCC00 gui=NONE
highlight Statement ctermfg=202 guifg=#FF6600 gui=NONE
highlight String ctermfg=82 guifg=#66FF00
highlight Search ctermbg=White guibg=White
highlight CursorLine cterm=NONE ctermbg=235 guibg=#323300
highlight PmenuSel ctermfg=NONE
highlight DiffAdd ctermbg=4 guibg=DarkBlue
highlight DiffChange ctermbg=5 guibg=DarkMagenta
highlight DiffDelete ctermfg=12 ctermbg=6 gui=bold guifg=Blue guibg=DarkCyan
highlight DiffText cterm=bold ctermbg=9 gui=bold guibg=Red
