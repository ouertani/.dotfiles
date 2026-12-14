/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew update

brew tap homebrew/cask-fonts
brew search '/font-.*-nerd-font/' | awk '{ print $1 }' | xargs -I{} brew install --cask {} || true


# B R E W
# =======
#
brew install \
  stow \
  git \
  git-flow \
  node \
  docker \
  tmux \
  neovim \
  zoxide \
  fzf \
  fd \
  eza \
  ripgrep \
  bat


brew install --cask arc \
  ghostty \
  raycast \
  rectangle \
  sublime-text \
  visual-studio-code \
  bitwarden \\

# S H E L L   T O O L S  (fzf / bat / eza / ripgrep)
# ==================================================
git clone --depth 1 https://github.com/Aloxaf/fzf-tab ~/.oh-my-zsh/custom/plugins/fzf-tab 2>/dev/null || true
stow -d ~/.dotfiles -t ~ bat ripgrep zsh
bat cache --build
# then in ~/.zshrc: add fzf-tab first in plugins=(...) and
#   [[ -r ~/.config/zsh/tools.zsh ]] && source ~/.config/zsh/tools.zsh
