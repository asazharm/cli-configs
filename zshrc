export PATH=$HOME/.local/bin:/opt/homebrew/bin:$PATH
export PATH="/usr/local/opt/openssh/bin:$PATH"
export PATH="/opt/homebrew/bin:$PATH"

export NVM_DIR=~/.nvm
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
eval "$(starship init zsh)"
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-history-substring-search/zsh-history-substring-search.zsh
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

#eza
alias ls='eza --tree --level=1 --color=always --icons=always --no-time --no-user --no-permissions $eza_params'
alias l='eza --git-ignore $eza_params'
alias ll='eza --all --header --long $eza_params'
alias llm='eza --all --header --long --sort=modified $eza_params'
alias la='eza -lbhHigUmuSa'
alias lx='eza -lbhHigUmuSa@'
alias lt='eza --tree $eza_params'
alias tree='eza --tree $eza_params'
if type brew &>/dev/null; then
    FPATH="$(brew --prefix)/share/zsh/site-functions:${FPATH}"
    autoload -Uz compinit
    compinit
fi
export PATH="$PATH:/Applications/Zed.app/Contents/MacOS"

# Added by Windsurf
export PATH="/Users/asazh/.codeium/windsurf/bin:$PATH"

# Added by Antigravity
export PATH="/Users/asazh/.antigravity/antigravity/bin:$PATH"

# Added by Windsurf
export PATH="/Users/asazh/.codeium/windsurf/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/asazh/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Zoxide (smart cd)
eval "$(zoxide init zsh)"

# fzf (fuzzy finder)
source <(fzf --zsh)

# bun completions
[ -s "/Users/asazh/.bun/_bun" ] && source "/Users/asazh/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
