# if [[ -o interactive ]] || [[ $- == *i* ]]; then
#   # Launch or attach to tmux at startup
#   # [[ -z $(command -v tmux) ]] && echo "tmux not installed" || { [[ "$TERM_PROGRAM" != "vscode"  &&  -z "$TMUX" ]] && exec tmux }
#
#   # Launch or attach to Herdr at startup
#   [[ -z $(command -v herdr) ]] && echo "herdr not installed" || { [[ "$TERM_PROGRAM" != "vscode" && -z "$TMUX" && "$HERDR_ENV" != "1" ]] && exec herdr }
# fi
#
setopt prompt_subst
zstyle ':completion:*' menu select
fpath+=~/.zfunc
autoload bashcompinit && bashcompinit
autoload -Uz compinit
compinit

# For a full list of active aliases, run `alias`.
[ -f "$DOTFILES/zsh/aliases.zsh" ] && source "$DOTFILES/zsh/aliases.zsh" || echo "aliases.zsh not found"
[ -f "$DOTFILES/zsh/plugins.zsh" ] && source "$DOTFILES/zsh/plugins.zsh" || echo "plugins.zsh not found"

# Non-login interactive shells skip .zprofile; load machine env once if needed
[ -e "$HOME/.localrc" ] && source "$HOME/.localrc"

# fzf fuzzy finder
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_COMMAND="fd --type f"

# enable vi mode
bindkey -v

# Tmuxifier (PATH is set in .zprofile)
command -v tmuxifier >/dev/null 2>&1 && eval "$(tmuxifier init -)"

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
else
  echo "starship not installed"
fi
# zoxide: print matched directory before navigating
export _ZO_ECHO=1
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
else
  echo "zoxide not installed"
fi
if command -v direnv >/dev/null 2>&1; then
  eval "$(direnv hook zsh)"
else
  echo "direnv not installed"
fi

# Interactive tool activation (PATH/env come from .zprofile / .localrc)
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi
if command -v iardock >/dev/null 2>&1; then
  eval "$(iardock init - --rail)"
fi
