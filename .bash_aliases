# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ~="cd ~"

# ls aliases
alias ll='ls -ahlF'
alias la='ls -A'
alias l='ls -CF'

# Git
alias g="git"
alias ga="git add"
alias gaa="git add --all"
alias gst="git status"
alias gco="git checkout"
alias glg="git log --oneline --graph --decorate --all"
alias gcm="git commit -m"
alias gcam="git commit --all --message"
alias gl="git pull"
alias gp="git push"
alias gd="git diff"
alias gcb="git checkout -b"

# Kubectl
alias k=kubectl
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kcgc='kubectl config get-contexts'
alias kcuc='kubectl config use-context'

## Logs
alias kl='kubectl logs'
alias kl1h='kubectl logs --since 1h'
alias kl1m='kubectl logs --since 1m'
alias kl1s='kubectl logs --since 1s'
alias klf='kubectl logs -f'
alias klf1h='kubectl logs --since 1h -f'
alias klf1m='kubectl logs --since 1m -f'
alias klf1s='kubectl logs --since 1s -f'

# System
alias update="sudo apt update && sudo apt upgrade -y"
alias duh="du -h --max-depth=1"  # Directory sizes in human-readable format

# Alert for long running commands. Use like: sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Containers
alias docker='podman'
alias pm='podman'
