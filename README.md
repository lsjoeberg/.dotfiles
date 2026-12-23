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
- **Tool package manager**: [mise]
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

### Neovim language servers and formatters

Run `mise install` and start `nvim` from the project directory in a
mise-activated shell. Start a new Neovim process when you need another project's
tool versions.

- Put machine-wide editing tools in [`00-personal-tools.toml`](mise/.config/mise/conf.d/00-personal-tools.toml).
  Declare project toolchains and their pinned servers and formatters in the
  project's `mise.toml`. Use `mise.local.toml` for editor tools the project
  doesn't track.
- To add a language server, install its executable and add its `nvim-lspconfig`
  ID to `vim.lsp.enable()` in [`lsp.lua`](nvim/.config/nvim/lua/plugins/lsp.lua).
- To add a formatter, install its executable and map the filetype to the
  Conform formatter name in [`conform.lua`](nvim/.config/nvim/lua/plugins/conform.lua).

#### Diagnostics

- `:checkhealth vim.lsp` shows whether a server attached to the current file.
- `:ConformInfo` shows which formatters are available for the current buffer.
- For a version mismatch, compare `mise which ruff` in the project shell with
  `:echo exepath('ruff')` in Neovim, substituting the executable in question.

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
[mise]: https://mise.jdx.dev/
[Neovim]: https://neovim.io/
[lazy.nvim]: https://lazy.folke.io/
