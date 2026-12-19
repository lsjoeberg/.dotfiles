# dotfiles

Install all packages with `install.sh`.

---

Deploy packages selectively:

```sh
stow -v <pkg>
```

For `mise` tools, use the `--no-folding` flag for `stow` to avoid linking the
entire `~/.config/mise` folder; only links the specific config file into
`~/.config/mise/conf.d`.

```sh
stow -v --no-folding mise
mise install
```

## Prerequisites

- `git`
- `stow`
- `mise`

## Programs

Dotfiles are written with the following assumptions.

- **Shell**: Zsh
- **Prompt**: [Starship]
- **Emulator**: [Ghostty] and [Wezterm]
- **Shell package manager**: [Antidote]
- **Editor**: [Neovim] `v0.12+` with [lazy.nvim]

### Tools: `mise`

Install essential tools with `mise` after stowing the `mise` package:

```sh
mise install
```

> [!NOTE]
> The Neovim configuration uses the [lazy.nvim] plugin manager, which has its
> own set of requirements. Some plugins require `luarocks` to install
> `.rockspec` packages. The `checkhealth lazy` command should report whether
> any plugins require these dependencies.
>
> - `tree-sitter-cli`
> - `lua` and `luarocks`

### Other tools

Some tools are still managed outside `mise`:

* `rustup`
* `cargo` extensions

Use `cargo binstall` for tools that are not present in the `mise` tool
registry.

<!--Links-->
[Starship]: https://starship.rs/
[Ghostty]: https://ghostty.org/
[Wezterm]: https://wezterm.org/
[Antidote]: https://antidote.sh/
[Neovim]: https://neovim.io/
[lazy.nvim]: https://lazy.folke.io/
