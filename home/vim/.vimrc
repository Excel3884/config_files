set clipboard=unnamed
set guifont=Iosevka\ NF\ 12
set encoding=utf-8

" Mapping to reload configuration
let mapleader = ","
nmap <leader>so :source ~/.vimrc<CR>

" NERDTREE
nmap <leader>ne :NERDTreeToggle<CR>
let NERDTreeShowBookmarks=1
let NERDTreeShowHidden=1

" split right
nmap <leader>sp :vsplit<CR>

" Build python file
" nnoremap <C-b> :!python3 %<CR>

" Build c file
" nnoremap <C-b> :!gcc % -lm <CR>

" block cursor for insert mode
set guicursor=i:block


" Set python version (jedi)
" set pythonthreedll=C:\Users\ANGELLWITHTHREEL'S\AppData\Local\Programs\Python\Python39-32\python39.dll
" set pythonthreehome=C:\Users\ANGELLWITHTHREEL'S\AppData\Local\Programs\Python\Python39-32

" numbers
set nu
set ruler
set relativenumber

syntax on
" plugins
call plug#begin('~/.vim/plugged')

Plug 'davidhalter/jedi-vim'
Plug 'ervandew/supertab'
Plug 'terryma/vim-multiple-cursors'
Plug 'tpope/vim-surround'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'tpope/vim-commentary'
Plug 'scrooloose/nerdtree'
Plug 'scrooloose/syntastic'
Plug 'vimwiki/vimwiki'
Plug 'lervag/vimtex'
Plug 'morhetz/gruvbox'
" Plug 'rhysd/vim-grammarous'
" Plug 'dpelle/vim-languagetool'
Plug 'preservim/vim-wordy' " using this instead of grammarous/language tool
Plug 'mattn/emmet-vim'
Plug 'rightson/vim-p4-syntax'
Plug 'rr-/vim-hexdec'
Plug 'garbas/vim-snipmate' " needed for supertab
Plug 'marcweber/vim-addon-mw-utils' " needed for supertab
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'ryanoasis/vim-devicons'
Plug 'junegunn/goyo.vim'
Plug 'easymotion/vim-easymotion'
Plug 'mattn/calendar.vim'
Plug 'nathanaelkane/vim-indent-guides'
Plug 'joshdick/onedark.vim'
Plug 'xero/sourcerer.vim'
" Plug 'instant-markdown/vim-instant-markdown'

call plug#end()

" syntastic settings
set statusline+=%#warningmsg#
set statusline+=%{SyntasticStatuslineFlag()}
set statusline+=%*

let g:syntastic_always_populate_loc_list = 1
let g:syntastic_auto_loc_list = 1
let g:syntastic_check_on_open = 1
let g:syntastic_check_on_wq = 0
let g:syntastic_enable_highlighting = 0


" python no-documentation
autocmd FileType python setlocal completeopt-=preview

"theme
colorscheme sourcerer
set background=dark

"disable arrow keys (normal mode)
noremap <Down> <NOP>
noremap <Up> <NOP>
noremap <Left> <NOP>
noremap <Right> <NOP>

"disable arrow keys (insert mode)
noremap! <Down> <NOP>
noremap! <Up> <NOP>
noremap! <Left> <NOP>
noremap! <Right> <NOP>

" esc alt
inore jj <Esc>


" sets tab size to 4 spaces
set tabstop=4
set softtabstop=4
set shiftwidth=4

" enable autocompletion:
set wildmode=longest,list,full

" tabs
nnoremap <C-t> :tabnew<CR>
nnoremap <C-k> :tabn<CR>
nnoremap <C-j> :tabp<CR>

" delete trailing whitespace on save
autocmd BufWritePre * %s/\s\+$//e


set belloff=all " disable beep
set guioptions-=T " disable toolbar
set guioptions-=m " remove menu
set guioptions-=r  " remove scrollbar

" jedi-python settings
" let g:python_highlight_all=1
let g:python_highlight_space_errors = 0

" search
set incsearch
set nohlsearch

" cursor movement
set sidescrolloff=999
set scrolloff=999


set nocompatible
filetype plugin on

" latex setup
let g:Tex_DefaultTargetFormat='pdf'
let Tex_FoldedSections=""
let Tex_FoldedEnvironments=""
let Tex_FoldedMisc=""
nnoremap \lua :let g:vimtex_compiler_latexmk_engines['_']  = '-lualatex'<CR> :VimtexCompile<CR>
let g:syntastic_quiet_messages = { "regex": [
	        \ '\mpossible unwanted space at "{"',
        \ 'SOME OTHER SYNTASTIC MESSAGE',
		\ 'Command terminated with space.'
		        \ ] }


" hi Visual cterm=none ctermbg=darkgrey ctermfg=blue
let &t_ut=''
" hi Normal guibg=NONE ctermbg=NONE
" highlight Normal ctermbg=none guibg=none
" highlight NonText ctermbg=none guibg=none
" highlight NormalNC ctermbg=none guibg=none
" hi statusline guibg=NONE

" copy/paste text
" vnoremap <C-c> "+y
vnoremap <C-c> "*y :let @+=@*<CR>
map <C-v> "+P

" setup for fzf
nnoremap <C-f> :Files<CR>

" shortcut for Goyo
nnoremap <leader>r :Goyo<CR>
" width for Goyo
" let g:goyo_width = 120

" spell check
map <F5> :setlocal spell! spelllang=en_us<CR>
hi clear SpellBad
hi SpellBad cterm=underline
" Set style for gVim
hi SpellBad gui=undercurl

" fix issue with devicons & terminal (kitty)
" set t_RV=

" vimwiki configuration
let g:vimwiki_list = [{'path': '~/Documents/vimwiki/', "syntax": "markdown", "ext": ".md"}]
let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"

" let g:vimwiki_listsyms: '✗○◐●✓'
