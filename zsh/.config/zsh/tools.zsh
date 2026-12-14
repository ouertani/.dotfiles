# fzf · bat · eza · ripgrep · fd — macOS / Homebrew
# Sourced from ~/.zshrc after oh-my-zsh, ~/.alias and zoxide.
# brew install fzf bat eza ripgrep fd

# ---------------------------------------------------------------- bat
if (( $+commands[bat] )); then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export MANROFFOPT="-c"
  alias cat='bat --paging=never'
  alias catp='bat'                     # paged, with decorations
fi

# ---------------------------------------------------------------- eza
if (( $+commands[eza] )); then
  alias ls='eza --icons=auto --group-directories-first'
  alias ll='eza --icons=auto --group-directories-first --long --header --git'
  alias la='eza --icons=auto --group-directories-first --long --header --git --all'
  alias lt='eza --icons=auto --tree --level=2 --git-ignore'
  alias tree='eza --icons=auto --tree --git-ignore'
fi

# ---------------------------------------------------------------- ripgrep
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"

# ---------------------------------------------------------------- fzf
if (( $+commands[fzf] )); then
  if (( $+commands[fd] )); then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
    # `**<TAB>` completion uses fd too
    _fzf_compgen_path() { fd --hidden --follow --exclude .git . "$1" }
    _fzf_compgen_dir()  { fd --type d --hidden --follow --exclude .git . "$1" }
  fi

  # Catppuccin Mocha (matches bat theme)
  export FZF_DEFAULT_OPTS=" \
    --height=60% --layout=reverse --border=rounded --info=inline-right --ansi \
    --color=bg+:#313244,bg:-1,spinner:#f5e0dc,hl:#f38ba8 \
    --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
    --color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
    --color=selected-bg:#45475a,border:#6c7086,label:#cdd6f4 \
    --bind=ctrl-/:toggle-preview"

  # Ctrl-T: files with bat preview (dirs previewed with eza)
  export FZF_CTRL_T_OPTS="--preview '[[ -d {} ]] && eza --tree --level=2 --icons=always --color=always {} || bat --color=always --style=numbers --line-range=:500 {}'"
  # Alt-C (Option-C, needs macos-option-as-alt): cd with tree preview
  export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --icons=always --color=always {}'"
  # Ctrl-R: history; ctrl-y copies to the macOS clipboard
  export FZF_CTRL_R_OPTS="--bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort' --header 'ctrl-y: copy'"

  source <(fzf --zsh)

  # fzf-tab (oh-my-zsh custom plugin) previews
  zstyle ':completion:*' menu no
  zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
  zstyle ':completion:*:descriptions' format '[%d]'
  zstyle ':completion:*:git-checkout:*' sort false
  zstyle ':fzf-tab:*' use-fzf-default-opts yes
  zstyle ':fzf-tab:*' switch-group '<' '>'
  zstyle ':fzf-tab:complete:(cd|z|__zoxide_z|eza|ls):*' fzf-preview 'eza -1 --icons=always --color=always $realpath'
  zstyle ':fzf-tab:complete:(nvim|e|n|bat|cat):*' fzf-preview '[[ -d $realpath ]] && eza -1 --icons=always --color=always $realpath || bat --color=always --style=numbers --line-range=:200 $realpath'

  # rgf [query] — live ripgrep → fzf → open match in nvim at the line
  rgf() {
    local RG="rg --column --line-number --no-heading --color=always"
    fzf --disabled --query "$*" \
      --bind "start:reload:$RG {q} || true" \
      --bind "change:reload:sleep 0.1; $RG {q} || true" \
      --delimiter : \
      --preview 'bat --color=always --highlight-line {2} {1}' \
      --preview-window 'up,60%,border-bottom,+{2}+3/3,~3' \
      --bind 'enter:become(nvim {1} +{2})'
  }

  # ff — fuzzy find a file and open it in nvim
  ff() {
    local f
    f=$(fzf --query "$*" --preview 'bat --color=always --style=numbers --line-range=:500 {}') && nvim "$f"
  }
fi
