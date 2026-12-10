#
# ~/.bashrc
#

eval "$(starship init bash)"

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias ll='ls -lah'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

HISTCONTROL=ignoreboth:erasedups
HISTSIZE=1000

eval "$(ssh-agent -s)" > /dev/null
ssh-add -t 2h ~/.ssh/kbetz-github 2> /dev/null
