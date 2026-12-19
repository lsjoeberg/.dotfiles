# ----------------------------------------------------------------------------
# .zshenv is always sourced first.
# It often contains exported variables that should be available to other
# programs. For example, $PATH, $EDITOR, and $PAGER are often set in .zshenv.
# Also, $ZDOTDIR can be set in .zshenv to specify an alternative location for
# the rest of the zsh configuration.
# ----------------------------------------------------------------------------

# -- ZDOTDIR: All zsh config files should be stored here --
export ZDOTDIR="$HOME/.config/zsh"

# -- PATH --
export PATH="$PATH:$HOME/.local/bin:$HOME/bin"

# Manual Neovim installs (e.g. /opt/nvim-linux-x86_64).
for nvim_dir in /opt/nvim-*/bin(N/); do
    if [[ -x "$nvim_dir/nvim" ]]; then
        path+=("$nvim_dir")
        break
    fi
done
unset nvim_dir

# Interactive shells select the editor in .zshrc after activating mise.
if [[ ! -o interactive ]]; then
    source "$ZDOTDIR/.zsh_editor"
fi
