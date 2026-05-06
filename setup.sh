#!/bin/bash
# ============================================
# Termux Setup Script - Karl-Simon
# Kör: bash setup.sh
# ============================================

echo "==> Uppdaterar paket..."
pkg update -y && pkg upgrade -y

echo "==> Installerar baspaket..."
pkg install -y zsh zsh-completions curl wget git nano openssh tmux

echo "==> Installerar dev-verktyg..."
pkg install -y python pip nodejs clang cmake make

echo "==> Installerar Android-verktyg..."
pkg install -y android-tools termux-api tsu

echo "==> Lägger till tur-repo..."
pkg install -y tur-repo
pkg update -y

echo "==> Fixar storage..."
termux-setup-storage

echo "==> Installerar zsh-plugins..."
mkdir -p ~/.zsh
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting

echo "==> Skriver .zshrc..."
cat > ~/.zshrc << 'EOF'
# ---- PATH ----
export PATH="$PREFIX/bin:$HOME/.local/bin:$PATH"

# ---- Plugins ----
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ---- Autocomplete ----
autoload -Uz compinit && compinit

# ---- Färger & prompt ----
autoload -Uz colors && colors
PROMPT='%F{cyan}%n%f@%F{green}%m%f %F{yellow}%~%f %# '

# ---- History ----
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

# ---- Aliases ----
alias ll='ls -lah --color=auto'
alias la='ls -A'
alias ..='cd ..'
alias cls='clear'
alias update='pkg update && pkg upgrade'

# ---- ADB fix ----
export ADB_VENDOR_KEYS=$HOME/.android
EOF

echo "==> Sätter zsh som default shell..."
chsh -s zsh

echo "==> Genererar SSH-nyckel..."
mkdir -p ~/.ssh
chmod 700 ~/.ssh
if [ ! -f ~/.ssh/id_ed25519 ]; then
    ssh-keygen -t ed25519 -C "termux-karlsimon" -f ~/.ssh/id_ed25519 -N ""
    echo ""
    echo "==> Din publika SSH-nyckel:"
    cat ~/.ssh/id_ed25519.pub
else
    echo "==> SSH-nyckel finns redan, skippar."
fi

echo ""
echo "============================================"
echo " Setup klar! Starta om Termux eller kör:"
echo " exec zsh"
echo "============================================"
