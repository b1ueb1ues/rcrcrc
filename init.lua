
-- {{{ editor setup
vim.cmd.colorscheme 'habamax'
--vim.opt.shadafile = "NONE" -- disable shada

vim.o.fileencodings = 'utf-8,ucs-bom,gbk,gb2312'
vim.o.encoding = 'utf-8'
-- vim.o.laststatus = 2

vim.o.autochdir = true -- chdir when edit file

vim.o.undofile = true
vim.o.backup = false

--the double tailing slash will store files using full paths
vim.o.undodir = vim.fn.expand('~/.vim/undodir')

-- ./ tells Vim to use the directory of the current file rather than Vim's working directory.
-- The last semicolon indicate find tags in parents dir
vim.o.tags = './tags;,./TAGS;'

-- make o not continue comment
vim.cmd('autocmd BufEnter * setlocal fo-=o')
--vim.opt.formatoptions = vim.opt.formatoptions - "o"    -- not work

vim.o.foldmethod = 'marker'

-- }}}


-- basic {{{

vim.o.nu = true -- number
vim.o.cul = true -- cursorline horizon
--vim.o.colorcolumn = 80 -- wrap80

-- hi cursorline cterm=NONE ctermbg=black ctermfg=white
vim.o.ru = true -- ruler
vim.o.sc = true -- showcmd
vim.o.ar = true -- autoread
vim.o.history = 1000
vim.o.showmatch = true
vim.o.mouse = a
vim.o.magic = true -- magic switch regex search
vim.o.backspace = 'eol,start,indent'

--nobell
vim.o.errorbells = false
vim.o.visualbell = false
vim.o.belloff = 'all'

--- }}}


-- highlight tab scroll wild {{{
-- highlight
vim.o.hls = true -- highlight search
vim.o.is = true -- incsearch
vim.o.ic = true -- ignorecase
vim.o.scs = true -- smartcase

-- tab
vim.o.sta = true -- smarttab
vim.o.ts = 4 -- tabstop
vim.o.sw = 4 -- shiftwidth
vim.o.et = true -- expandtab with space

-- indent
vim.o.si = true -- smartindent
vim.o.ai = true -- autoindent

-- scrolloff
vim.o.so = 3

-- complete
--vim.o.wildmenu = true
--vim.o.completeopt = 'longest,menu'

-- }}}


-- keymap {{{
vim.g.mapleader = " "
vim.cmd([[

nmap <leader><leader> :
nmap <leader> :
nmap <leader>; :
nmap <leader>. :<up><cr>
nmap <leader>p :w !python3<cr>
nmap <leader>n :w !node<cr>
nmap <leader>l :w !lua<cr>
nmap <leader>w :w<cr>
nmap <leader>wq :wq
nmap <leader>q :q!
"nmap <leader>s :so $MYVIMRC<cr>
"nmap <leader>s :w !sh<cr>

nmap <leader>[ :
"nmap <leader>] :%s/.*[[A-Za-z]\+].*\n//g

"use gQ to exmode
nnoremap Q q
nnoremap q <esc>
nmap ZQ <esc>
nmap ZZ <esc>
"nmap g: :<c-f> "to q: mode
"nmap :: :<c-f>

nmap <a-w> <c-w>

" ctrl+c ctrl+v  ctrl+s!
nnoremap <c-s> :w !sudo tee %<cr>
nnoremap <c-c> <esc>
"nmap <c-c> :%y+<cr>
imap <c-c> <esc>:%y+<cr>
nnoremap <c-v> o<esc>"+p
cnoremap <c-v> <c-r>+
vmap <c-c> "+y
"inoremap <c-v> <esc>"+pgi
inoremap <c-v> <c-o>:set paste<cr><c-r>+<c-o>:set nopaste<cr>


inoremap <c-z> <c-v>

nnoremap vv <c-v>
vnoremap vv <c-v>


"nnoremap k gk
"nnoremap j gj
"nnoremap <c-j> j
"nnoremap <c-k> k
nmap U gUaw

nmap <a-j> 3gj
nmap <a-k> 3gk
vmap <a-j> 3gj
vmap <a-k> 3gk

nmap <a-d> <c-d>
nmap <a-u> <c-u>

nnoremap <esc><esc> :nohl<cr>
nmap <f5> :nohl<cr>
cmap <c-a> <c-b>

imap <a-u> <esc>gUawgi
imap <a-j> <esc>j
imap <a-k> <esc>k
imap <a-9> (
imap <a-0> )
imap <a-[> {
imap <a-]> }

imap <a-i> ()<esc>i
imap <a-p> []<esc>i
imap <a-o> <esc>A<space>{<cr>}<esc>O
imap <a-l> <esc>A:<esc>o

nmap <a-i> i()<esc>i
nmap <a-p> []<esc>i
nmap <a-o> A<space>{<cr>}<esc>O
nmap <a-l> A:<esc>o
nmap <a-;> A;<esc>

imap <a-c> <esc>
imap <a-f> <esc>
imap <a-v> <esc>

]])

-- }}}


-- {{{ lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    'sjl/gundo.vim',
    'mbbill/undotree',
--    { 'wsdjeg/smart-ime.nvim', event = 'InsertEnter', opts = {}, },
--    'dstein64/nvim-scrollview'
--    'chrisbra/recover.vim',
})

-- }}}


