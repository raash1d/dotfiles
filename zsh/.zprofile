[ -f "$HOME/dotfiles/zsh/exports.zsh" ] && source "$HOME/dotfiles/zsh/exports.zsh" || echo "exports.zsh not found"
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env" || echo "$HOME/.cargo/env not found"

# export nvim as default editor if it is installed
[ -x "$(command -v nvim)" ] && export EDITOR="nvim" || echo "nvim not found, using default editor"

# Shared tool PATH / env (login shells)
export TMUXIFIER_LAYOUT_PATH="$HOME/dotfiles/tmuxifier/layouts"
export PATH="$HOME/.tmuxifier/bin:$HOME/.opencode/bin:/opt/homebrew/opt/llvm/bin:$PATH"
export STM32_PRG_PATH=/Applications/STMicroelectronics/STM32Cube/STM32CubeProgrammer/STM32CubeProgrammer.app/Contents/MacOs/bin
export DYLD_LIBRARY_PATH="/opt/homebrew/lib:$DYLD_LIBRARY_PATH"

# Machine-specific env (Silabs paths, secrets, etc.)
[ -e "$HOME/.localrc" ] && source "$HOME/.localrc"
