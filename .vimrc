set number
set relativenumber
set autoindent
set smartindent
set linebreak
set incsearch
set hlsearch
set undofile
syntax on
set cursorline
set showmatch
set clipboard=unnamedplus
set wildmenu
set wildmode=longest:full,full
set spell
hi SpellBad cterm=underline ctermfg=red ctermbg=none
hi SpellCap cterm=bold ctermfg=blue ctermbg=none
hi SpellRare cterm=underline ctermfg=magenta ctermbg=none
hi SpellLocal cterm=underline ctermfg=cyan ctermbg=none
set tabstop=4
set shiftwidth=4
set noexpandtab
set mouse=a
set t_ks=
set t_ke=
colo evening
set guioptions -=T

" --- LSP (yegappan/lsp) ---
" Works on Linux and macOS; skips any server that isn't installed.
if $PATH !~# expand('~/.local/bin') | let $PATH = expand('~/.local/bin') .. ':' .. $PATH | endif
silent! packadd lsp
if exists('*LspAddServer')
call LspOptionsSet(#{autoComplete: v:true, showDiagWithVirtualText: v:true})
if executable('clangd')
call LspAddServer([#{name: 'clangd', filetype: ['c', 'cpp'], path: exepath('clangd'), args: ['--background-index', '--query-driver=' .. $HOME .. '/.platformio/packages/*/bin/*']}])
endif
" W191/E101: allow tab indentation; E501: no 79-char line limit
if executable('pylsp')
call LspAddServer([#{name: 'pylsp', filetype: ['python'], path: exepath('pylsp'), args: [], workspaceConfig: #{pylsp: #{plugins: #{pycodestyle: #{ignore: ['W191', 'E101', 'E501']}}}}}])
endif
if executable('bash-language-server')
call LspAddServer([#{name: 'bashls', filetype: ['sh', 'bash'], path: exepath('bash-language-server'), args: ['start']}])
endif
endif
nnoremap gd :LspGotoDefinition<CR>
nnoremap gr :LspShowReferences<CR>
nnoremap K  :LspHover<CR>
nnoremap <leader>rn :LspRename<CR>
nnoremap <leader>ca :LspCodeAction<CR>
nnoremap [d :LspDiag prev<CR>
nnoremap ]d :LspDiag next<CR>
