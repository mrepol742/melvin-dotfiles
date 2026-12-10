export ZSH="$HOME/.oh-my-zsh"

colorscript random

ZSH_THEME="jbergantine"

plugins=(
    git
    archlinux
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# Check archlinux plugin commands here
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/archlinux

# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-mac>
#pokemon-colorscripts --no-title -s -r #without fastfetch
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.>

# fastfetch. Will be disabled if above colorscript was chosen to install
#fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# Set-up icons for files/directories in terminal using lsd
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'

alias add='git add .'
alias commit='git commit -m'
alias push='git push'
alias artisan='php artisan'
alias fetch='git fetch origin'
alias ..='cd ..'
alias cl='clear'
alias cd='cd_func(){ cd "$@" && ls; unset -f cd_func; }; cd_func'
alias start='npm run start'
alias dev='npm run dev:all || npm run dev || npm run serve'
alias test='npm run test'
alias build='npm run build'
alias lint='npm run lint'
alias pretty='npm run prettier'
alias migrate='npm run migrate'
alias seed='npm run seed'
alias gradlew='./gradlew'
alias a='./a.out'
alias ssh='kitten ssh'
alias gitd='git branch | grep -v "production" | grep -v "master" | grep -v "main" | xargs git>'
alias dot='git --git-dir=$HOME/melvin-dotfiles --work-tree=$HOME'

# i will fix em myself...
#alias swww=awww
#alias swww-daemon=awww-daemon

# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory



# Load Angular CLI autocompletion.
#source <(ng completion script)
#source /usr/share/nvm/init-nvm.sh

eval "$(fnm env --use-on-cd --shell zsh)"

alias adb="$HOME/Android/Sdk/platform-tools/adb"

# Created by `pipx` on 2026-08-19 14:35:00
export PATH="$PATH:/home/mrepol742/.local/bin"

