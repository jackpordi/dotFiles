# dotfiles

macOS setup: zsh (oh-my-zsh) + tmux + Neovim + Ghostty, Dracula everywhere.

```sh
gh repo clone jackpordi/dotFiles ~/dotfiles
~/dotfiles/setup.sh
```

`setup.sh` is idempotent. It installs the `Brewfile`, oh-my-zsh and its custom
plugins, Node LTS (via fnm) and the stable Rust toolchain, then symlinks:

| Repo              | Target                       |
| ----------------- | ---------------------------- |
| `.zshrc`          | `~/.zshrc`                   |
| `.tmux.conf`      | `~/.tmux.conf`               |
| `nvim/`           | `~/.config/nvim`             |
| `ghostty/config`  | `~/.config/ghostty/config`   |

Existing files are moved to `*.bak`. Machine-specific shell config goes in
`~/.zshrc.local` (not tracked).

`macos.sh` applies keyboard (key repeat, Ctrl<->fn swap) and trackpad preferences.

Neovim installs treesitter parsers and Mason LSP servers on first launch
(Node must be on `PATH` for the npm-based servers).
