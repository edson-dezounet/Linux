## Configurações para deixar o VIM com a sua cara

```bash
" Identifica o padrão da linguagem usada no arquivo
syntax on

" Desabilita o uso do mouse 
set mouse-=a

" Exibe o número da linha na esquerda
set number

" Cor dos comentários dentro dos arquivos.
hi Comment    cterm=none    ctermfg=7 ctermbg=none

" Tabs com tamanho de 4 espacos
set tabstop=4

" Autoindent com tamanho de 4 espacos.
set shiftwidth=4
```

### Mudando o tema dentro do Vim

`:color desert`

- Há outras opções de temas no diretório padrão do Vim.
- ls /usr/share/vim/vim"version"/colors/
