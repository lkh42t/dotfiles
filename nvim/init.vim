" default settings for Vim {{{
if !has('nvim')
  " load defaults.vim
  unlet! skip_defaults_vim
  source $VIMRUNTIME/defaults.vim

  " :help nvim-defaults
  set autoindent
  set autoread
  set belloff=all
  set comments+=fb:•
  set commentstring=
  set nocompatible
  set complete-=i
  set diffopt+=linematch:40
  set diffopt-=inline:simple
  set display=lastline
  set fillchars=vert:│,fold:·,foldsep:│
  set formatoptions=tcqj
  set hidden
  set history=10000
  set hlsearch
  set incsearch
  set nojoinspaces
  set langnoremap
  set nolangremap
  set laststatus=2
  set mouse=nvi
  set mousemodel=popup_setpos
  set nrformats=bin,hex
  set ruler
  set sessionoptions+=unix,slash
  set sessionoptions-=options
  set shortmess+=CF
  set shortmess-=S
  set showcmd
  set sidescroll=1
  set smarttab
  set nostartofline
  set switchbuf=uselast
  set tabpagemax=50
  set tags=./tags;,tags
  set ttimeout
  set ttimeoutlen=50
  set ttyfast
  set viewoptions+=unix,slash
  set viewoptions-=options
  set viminfo+=!
  set wildoptions=pum,tagfile
endif
" }}}

let g:mapleader = "\<space>"

" Disable unused providers to improve startup time.
if has('nvim')
  let g:loaded_node_provider = 0
  let g:loaded_perl_provider = 0
  let g:loaded_python3_provider = 0
  let g:loaded_ruby_provider = 0
endif

" plugins {{{
let s:url = 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
let s:data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(s:data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo ' . s:data_dir . '/autoload/plug.vim --create-dirs ' . s:url
endif

autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
      \ | PlugInstall --sync | source $MYVIMRC
      \ | endif

" https://github.com/junegunn/vim-plug/wiki/tips#conditional-activation
function! Cond(cond, ...) abort
  let l:opts = get(a:000, 0, {})
  return a:cond ? l:opts : extend(l:opts, { 'on': [], 'for': [] })
endfunction

call plug#begin()
" editor scheme
Plug 'Luxed/ayu-vim'
Plug 'itchyny/lightline.vim'

" language support
Plug 'dart-lang/dart-vim-plugin'
Plug 'hashivim/vim-terraform'

" editor enhancement
Plug 'airblade/vim-gitgutter'
Plug 'cohama/lexima.vim'
Plug 'ctrlpvim/ctrlp.vim'
Plug 'mattn/emmet-vim'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'

" tree-sitter
Plug 'romus204/tree-sitter-manager.nvim', Cond(has('nvim'))
Plug 'nvim-treesitter/nvim-treesitter-textobjects', Cond(has('nvim'))

" editorconfig
Plug 'editorconfig/editorconfig-vim', Cond(!has('nvim-0.9') && !has('patch-9.0.1799'))
if !has('nvim-0.9') && has('patch-9.0.1799')
  packadd! editorconfig
endif

" language server and completion
" neovim 0.5+
Plug 'neovim/nvim-lspconfig', Cond(has('nvim-0.5'))
Plug 'ray-x/lsp_signature.nvim', Cond(has('nvim-0.5'))
Plug 'hrsh7th/nvim-cmp', Cond(has('nvim-0.5'))
Plug 'hrsh7th/cmp-buffer', Cond(has('nvim-0.5'))
Plug 'hrsh7th/cmp-nvim-lsp', Cond(has('nvim-0.5'))
Plug 'hrsh7th/cmp-path', Cond(has('nvim-0.5'))
" vim
Plug 'prabirshrestha/vim-lsp', Cond(!has('nvim-0.5'))
Plug 'prabirshrestha/asyncomplete.vim', Cond(!has('nvim-0.5'))
Plug 'prabirshrestha/asyncomplete-buffer.vim', Cond(!has('nvim-0.5'))
Plug 'prabirshrestha/asyncomplete-file.vim', Cond(!has('nvim-0.5'))
Plug 'prabirshrestha/asyncomplete-lsp.vim', Cond(!has('nvim-0.5'))

call plug#end()
" }}}

" Editor Settings {{{
filetype plugin indent on
syntax on

set noswapfile
set nobackup

" utf-8 as default
set fileencodings=ucs-bom,utf-8,default,cp932
" use `<LF>` for line ending
set fileformats=unix,dos

" general
set colorcolumn=80,100,120
set cursorline
set foldmethod=marker
set noshowmode
set number
set nrformats+=unsigned
set scrolloff=3
set showmatch
set showtabline=2
set splitbelow
set splitright
set updatetime=100

" clipboard
set clipboard=unnamed,unnamedplus
if has('nvim-0.10')
  if exists('$SSH_TTY') && !exists('$TMUX')
    let g:clipboard = 'osc52'
  endif
elseif has('patch-9.1.1984')
  packadd osc52
  set clipmethod+=osc52
endif

" invisible characters
set list
set listchars=tab:‣\ ,space:•

" completion
set shortmess+=c
set completeopt=fuzzy,menu,menuone,noselect,popup

" indent
set expandtab     " use spaces instead of tabs
set shiftwidth=2  " indent width is 2
set softtabstop=2 " 2-space when <Tab> is pressed

" search
set ignorecase " case-insensitive search when all characters is small
set smartcase  " case-sensitive when capitals are used
if has('nvim')
  set inccommand=split
endif

" color scheme
set termguicolors " use 24-bit true color
set background=dark
let g:ayucolor = 'dark'
let g:ayu_italic_comment = 1
function! s:custom_ayu_colors()
  call ayu#hi('SpecialKey', 'editor_gutter_normal', '')
endfunction
augroup custom_ayu_colors
  autocmd!
  autocmd ColorScheme ayu call s:custom_ayu_colors()
augroup END
colorscheme ayu
" }}}

" Language Settings {{{
" LaTeX
let g:tex_flavor = 'latex'

" Python
let g:python_indent = {}
let g:python_indent.open_paren = 'shiftwidth()'
let g:python_indent.continue = 'shiftwidth()'
let g:python_indent.closed_paren_align_last_line = v:false
" }}}

" Keymaps {{{
if !has('nvim')
  nnoremap Y y$
  nnoremap <C-L> <Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>
  inoremap <C-U> <C-G>u<C-U>
  inoremap <C-W> <C-G>u<C-W>
  xnoremap * y/\V<C-R>"<CR>
  xnoremap # y?\V<C-R>"<CR>
  nnoremap & :&&<CR>
endif

nnoremap j gj
vnoremap j gj
nnoremap k gk
vnoremap k gk

tnoremap <Esc> <C-\><C-N>

" emacs like keybinding for command-line mode
cnoremap <C-B> <Left>
cnoremap <C-F> <Right>
cnoremap <C-A> <Home>
cnoremap <C-E> <End>
cnoremap <C-D> <Del>
" }}}

" autocmd {{{
augroup CheckTime
  autocmd!
  autocmd InsertEnter,WinEnter * checktime
augroup END

augroup FiletypeSettings
  autocmd!
  autocmd FileType python setl sts=4 sw=4
  " use tabs for indent
  autocmd FileType go,make,sh,zsh setl noet sts& sw&
  " prefer line comments for C and C++
  autocmd FileType c,cpp setl cms=//%s
augroup END

if has('nvim')
  augroup NeovimTerminal
    autocmd!
    " allow to use Ctrl-C to send SIGINT in normal mode
    autocmd TermOpen * nnoremap <buffer> <C-C> i<C-C>
  augroup END
else
  augroup VimTerminal
    autocmd!
    " neovim's :help default-autocmds
    autocmd TerminalOpen * setl noma ul=-1 tw=0 nowrap nolist nonu nornu nolist scl=no fdc=0
    " hide end-of-buffer chars and colorcolumn
    autocmd TerminalOpen * setl fcs=eob:\  cc=
    " allow to use Ctrl-C to send SIGINT in normal mode
    autocmd TerminalOpen * nnoremap <buffer> <C-C> i<C-C>
    " kill all terminal processes on exiting vim
    autocmd TerminalOpen * call term_setkill(bufnr(), 'kill')
  augroup END
endif
" }}}

" command {{{
command TrimTrailingSpace :%s/\s\+$//ge
" }}}
