# dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/): each top-level directory mirrors `$HOME`, and `stow <package>` links it into place.

```
shell/    aliases and the keybind list (`keys <word>`), shared by bash and zsh
bash/     bash config (Linux, WSL)
zsh/      zsh config (macOS); mirrors bash/
nvim/     Neovim (lazy.nvim)
tmux/     tmux
ghostty/  Ghostty terminal (macOS)
brew/     ~/.Brewfile (macOS)
script/   bootstrap and helpers
```

## Setup

`script/bootstrap` installs dependencies and stows the packages for the OS:

- **Linux / WSL:** apt packages, neovim from the GitHub tarball, win32yank (WSL only); stows `nvim tmux shell bash`.
- **macOS:** Homebrew and `brew/.Brewfile`; stows `nvim tmux shell zsh brew ghostty`. bash is skipped (macOS's bash 3.2 can't run it).

Both also install the JetBrainsMono Nerd Font (on the Windows side under WSL); select it in the terminal by hand. `script/stow-dotfiles` and `script/unstow-dotfiles` use the same package list (`script/packages`).

Per-machine overrides go in `~/.bash/bashrc.local` or `~/.zsh/zshrc.local` (untracked, sourced automatically).

## NGA cluster

- `script/bootstrap --nga-dev` (on a dev VM): sources `~/.config/shell/nga-dev` from the `.local` file, for Vivado on the `/shared` mount.
- `script/bootstrap --nga-client` (on the Mac): sources `~/.zsh/nga-client`, which adds `vivado@ <host> [-v <version>] -p <project>` to open Vivado on a dev VM through xpra. See `docs/nga-vivado.md` in agent-skills.
