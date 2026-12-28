" Vim is based on Vi. Setting `nocompatible` switches from the default
" Vi-compatibility mode and enables useful Vim functionality. This
" configuration option turns out not to be necessary for the file named
" '~/.vimrc', because Vim automatically enters nocompatible mode if that file
" is present. But we're including it here just in case this config file is
" loaded some other way (e.g. saved as `foo`, and then Vim started with `vim
" -u foo`).
set nocompatible

" Turn on syntax highlighting.
syntax on

" Load filetype-specific settings and indentation rules.
filetype plugin indent on

" Use new regular expression engine for Typescript syntax highlighting
" performance
set re=0

" Disable the default Vim startup message.
set shortmess+=I

" Show line numbers.
set number

" Always show the status line at the bottom, even if you only have one window open.
set laststatus=2

" The backspace key has slightly unintuitive behavior by default. For example,
" by default, you can't backspace before the insertion point set with 'i'.
" This configuration makes backspace behave more reasonably, in that you can
" backspace over anything.
set backspace=indent,eol,start

" By default, Vim doesn't let you hide a buffer (i.e. have a buffer that isn't
" shown in any window) that has unsaved changes. This is to prevent you from "
" forgetting about unsaved changes and then quitting e.g. via `:qa!`. We find
" hidden buffers helpful enough to disable this protection. See `:help hidden`
" for more information on this.
set hidden

" This setting makes search case-insensitive when all characters in the string
" being searched are lowercase. However, the search becomes case-sensitive if
" it contains any capital letters. This makes searching more convenient.
set ignorecase
set smartcase

" Enable searching as you type, rather than waiting till you press enter.
set incsearch

" Unbind some useless/annoying default key bindings.
nmap Q <Nop> " 'Q' in normal mode enters Ex mode. You almost never want this.

" Disable audible bell because it's annoying.
set noerrorbells visualbell t_vb=

" Open new split panes to right and bottom, which feels more natural
set splitbelow
set splitright

" Enable mouse support. You should avoid relying on this too much, but it can
" sometimes be convenient.
set mouse+=a

" Try to prevent bad habits like using the arrow keys for movement. This is
" not the only possible bad habit. For example, holding down the h/j/k/l keys
" for movement, rather than using more efficient movement commands, is also a
" bad habit. The former is enforceable through a .vimrc, while we don't know
" how to prevent the latter.
" Do this in normal mode...
nnoremap <Left>  :echoe "Use h"<CR>
nnoremap <Right> :echoe "Use l"<CR>
nnoremap <Up>    :echoe "Use k"<CR>
nnoremap <Down>  :echoe "Use j"<CR>
" ...and in insert mode
inoremap <Left>  <ESC>:echoe "Use h"<CR>
inoremap <Right> <ESC>:echoe "Use l"<CR>
inoremap <Up>    <ESC>:echoe "Use k"<CR>
inoremap <Down>  <ESC>:echoe "Use j"<CR>

" vim-localvimrc loads project-specific .lvimrc files from parent directories.
" Restrict that behavior to local and cloud Conductor workspaces.
let g:localvimrc_whitelist = '^\(/Users/cnord/conductor/workspaces/.*\|/home/vercel-sandbox/.*\)\.lvimrc$'
" Load local configs in the sandbox by default
let g:localvimrc_sandbox = 1
" Ask once per file to retry without the sandbox: the `colorscheme` command
" cannot run in the sandbox
let g:localvimrc_ask = 1
" Persist sandbox answers across sessions
let g:localvimrc_persistent = 2

" Airline things
let g:airline_powerline_fonts=1
let g:airline_theme='solarized'

" Set color scheme
colorscheme solarized

" Highlight the line with the cursor on it
set cursorline

" Highlight all the search results
set hlsearch

" Maintain undo history between sessions
set undofile
set undodir=~/.cache/vim/undodir
silent! call mkdir(expand(&undodir), 'p')

" tab:xy[z]	Two or three characters to be used to show a tab.
" 		The third character is optional.
set listchars=tab:»\ ,space:‧,extends:›,precedes:‹,nbsp:·
set list
" Style listchars:
" - Foreground: lighter than normal text (in between base1 and base2 in
"   solarized light palette; stolen from VSCode)
" - Background: same as normal text (none)
hi SpecialKey ctermfg=248 guifg=#acb1ac ctermbg=NONE guibg=NONE
