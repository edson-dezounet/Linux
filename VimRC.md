## Configurações para deixar o VIM com a sua cara

```bash
syntax on
set mouse-=a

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
