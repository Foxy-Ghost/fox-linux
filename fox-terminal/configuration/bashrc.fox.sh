#!/usr/bin/env bash
# Fox Linux — Terminal configuration (bash)
# Theme: dark + Fox orange (#F97316 / 256-color 208)
# Place system-wide: /etc/skel/.bashrc or source from /etc/bash.bashrc

# If not running interactively, don't do anything
case $- in
  *i*) ;;
  *) return 0 2>/dev/null || exit 0 ;;
esac

# History
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s checkwinsize

# Prompt (Fox theme)
force_color_prompt=yes
if [ "${EUID:-$(id -u)}" -eq 0 ]; then
  FOX_SYMBOL='#'
else
  FOX_SYMBOL='$'
fi

# Colors
FOX_ORANGE='\[\033[1;38;5;208m\]'
FOX_WHITE='\[\033[0;37m\]'
FOX_BLUE='\[\033[1;34m\]'
FOX_RESET='\[\033[0m\]'

# Glifo da raposa: emoji não renderiza no console do Linux (tty),
# então usamos "»" (raposa olhando para a direita) no console e 🦊 em
# terminais gráficos (Openbox/M3).
if [ "${TERM:-}" = "linux" ]; then
  FOX_GLYPH="${FOX_ORANGE}»${FOX_RESET}"
else
  FOX_GLYPH="${FOX_ORANGE}🦊${FOX_RESET}"
fi

export PS1="${FOX_GLYPH} ${FOX_ORANGE}\u${FOX_WHITE}@${FOX_ORANGE}\h${FOX_WHITE}:${FOX_BLUE}\w${FOX_WHITE} ${FOX_SYMBOL} ${FOX_RESET}"

# Core colors
export CLICOLOR=1
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lh --color=auto --group-directories-first'
alias la='ls -lha --color=auto --group-directories-first'
alias l='ls -CF --color=auto'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias diff='diff --color=auto'
alias ip='ip -color=auto'

# dircolors (directories blue, symlinks cyan, executables green)
if command -v dircolors >/dev/null 2>&1; then
  if [ -r "$HOME/.dircolors" ]; then
    eval "$(dircolors -b "$HOME/.dircolors")"
  else
    eval "$(dircolors -b)"
  fi
fi
export LS_COLORS="${LS_COLORS}:di=01;34:ln=01;36:ex=01;32:or=01;31:mi=01;31:*.iso=01;35:*.zip=01;31:*.tar=01;31:*.gz=01;31:*.xz=01;31:*.zst=01;31"

# Man pages with Fox orange accents
export LESS='-R --use-color'
export LESS_TERMCAP_mb=$'\e[1;38;5;208m'
export LESS_TERMCAP_md=$'\e[1;38;5;208m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;30;48;5;208m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;34m'
export GROFF_NO_SGR=1

# Fox banner (interactive only) — raposa em gradiente laranja
fox_banner() {
  # Gradiente: orelhas claras -> focinho escuro (256 cores)
  local g1=$'\033[38;5;220m' g2=$'\033[38;5;214m' g3=$'\033[38;5;208m' \
        g4=$'\033[38;5;202m' g5=$'\033[38;5;166m'
  local t=$'\033[1;37m' d=$'\033[0;37m' r=$'\033[0m'
  printf '%s\n' \
    "${g1}   /\   /\   ${r}    ${g3}F O X   L I N U X${r}" \
    "${g2}  /  \ /  \  ${r}    ${d}sistema live de resgate${r}" \
    "${g3} |  (o o)  | ${r}" \
    "${g4}  \  \_/  /  ${r}" \
    "${g5}   \`-----'   ${r}" \
    " ${d}0.1.0-dev (M1) — digite ${t}fox help${d} para os comandos${r}" \
    ''
}

# Show banner once per session
if [ -z "${FOX_BANNER_SHOWN:-}" ]; then
  export FOX_BANNER_SHOWN=1
  fox_banner
fi
