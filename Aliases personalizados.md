## Aliases personalizados para o bash

> Adicione as informações no bashrc do seu usuário ou no /etc para deixar as configurações para todos os usuários.

```bash
alias vi="vim"
alias ll="clear; ls -lh"
alias l="clear; ls -la"
alias dmesg="dmesg -L -T"
alias grep="grep --color"
export MANPAGER="/usr/bin/most -s"
export HISTTIMEFORMAT="%d/%m/%Y %T "
LS_COLORS=$LS_COLORS:'di=1;36:ln=93'; export LS_COLORS
export PS1='\[\033[01;32m\][Seu-Nome]:\[\033[01;36m\]\w\[\033[01;37m\]\$\[\033[00m\] '
```
