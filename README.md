# dotfiles

Personal dotfiles, managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level directory is a stow package whose internal path structure mirrors `$HOME` — running `stow <package>` from the repo root symlinks its contents into place.

## Structure

```
dotfiles/
  shell/.config/shell/    # aliases shared by bash and zsh
  bash/                   # bash config (Linux / WSL)
  zsh/                    # zsh config (macOS) — mirrors bash/ option-for-option
  nvim/.config/nvim/      # Neovim config (lazy.nvim-based)
  tmux/                   # tmux config
  brew/                   # ~/.Brewfile: Homebrew packages (macOS only)
  script/                 # bootstrap and helper scripts
```

## Usage

Run `script/bootstrap` for first-time setup on a fresh machine. It detects the OS:

- **Linux / WSL:** installs deps with apt, neovim from the GitHub tarball, win32yank under WSL, and stows `nvim tmux shell bash`.
- **macOS:** installs Homebrew if missing (adds `brew shellenv` to `~/.zprofile`), installs everything in `brew/.Brewfile` with `brew bundle`, and stows `nvim tmux shell zsh brew`. After that, `brew bundle --global` works from anywhere. zsh is the macOS login shell, so the bash package is left alone; the stock `/bin/bash` is 3.2 and can't run it anyway.

On every OS it also runs `script/install-nerd-font` (JetBrainsMono Nerd Font, for the nvim-web-devicons glyphs): Homebrew cask on macOS, per-user Windows install under WSL (the terminal is a Windows app), `~/.local/share/fonts` on native Linux. Selecting the font in the terminal app is still a manual step.

`script/stow-dotfiles` / `script/unstow-dotfiles` pick the same package set (see `script/packages`).

Machine-specific overrides go in `~/.bash/bashrc.local` or `~/.zsh/zshrc.local` — both are untracked and sourced automatically.

On a dev VM on the NGA cluster, run `script/bootstrap --nga-dev`. It adds one line to the `.local` file that sources `~/.config/shell/nga-dev` (Vivado from the `/shared` NFS mount, and anything else those VMs share). Re-running it never adds the line twice.

On the machine that drives those VMs from outside (the Mac), run `script/bootstrap --nga-client`. It adds one line to `~/.zsh/zshrc.local` that sources `~/.zsh/nga-client`: the Xpra app's PATH entry and `vivado@ <host> [-v <version>] -p <project>`, which opens Vivado on a dev VM (e.g. `ajamian-dev`) through xpra (see `docs/nga-vivado.md` in the agent-skills repo). zsh only; `<host>` is an `~/.ssh/config` name or `user@address`.
