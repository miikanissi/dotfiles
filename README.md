<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".local/share/dotfiles/header-dark.png">
    <img src=".local/share/dotfiles/header-light.png" alt="Miika's Dotfiles" width="600">
  </picture>
</p>

<p align="center">
  Debian, Sway and Neovim in <a href="https://github.com/miikanissi/modus-themes.nvim">Modus</a> colors, with one switch between light and dark.
</p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".local/share/dotfiles/tiled-dark.png">
  <img src=".local/share/dotfiles/tiled-light.png" alt="Neovim, neofetch and a file tree tiled in Sway">
</picture>

These are the config files and scripts I use every day. I keep them here for myself, but
take whatever is useful to you.

## What I use

| Part | Program |
|---|---|
| Distro | [Debian](https://www.debian.org/) |
| Compositor | [Sway](https://swaywm.org/) ([config](.config/sway)) |
| Bar | [Waybar](https://github.com/Alexays/Waybar) ([config](.config/waybar)) |
| Notifications | [SwayNotificationCenter](https://github.com/ErikReider/SwayNotificationCenter) ([config](.config/swaync)) |
| Launcher | [Rofi](https://github.com/davatorium/rofi) ([config](.config/rofi)) |
| Terminal | [Alacritty](https://github.com/alacritty/alacritty) ([config](.config/alacritty)) and [tmux](https://github.com/tmux/tmux) ([config](.config/tmux)) |
| Shell | [Bash](https://www.gnu.org/software/bash/) ([config](.bashrc)) |
| Editor | [Neovim](https://neovim.io/) ([config](.config/nvim)), and plain [Vim](https://www.vim.org/) for quick edits ([config](.vim)) |
| Files | [PCManFM](https://wiki.archlinux.org/title/PCManFM) |
| PDFs | [Evince](https://apps.gnome.org/Evince/) |
| Music | [MPD](https://www.musicpd.org/) and [ncmpcpp](https://github.com/ncmpcpp/ncmpcpp) ([config](.config/ncmpcpp)) |
| Login screen | [SDDM](https://github.com/sddm/sddm) |
| Font | Ubuntu Mono Nerd Font |

## Light and dark

I work in light mode during the day and dark mode at night.
[`toggle-theme.sh`](.local/bin/toggle-theme.sh) switches Sway, Waybar, Alacritty, tmux,
Neovim, Rofi, GTK, Qt, bat and Claude Code together. Open tmux, Neovim and Claude Code
sessions change too. It runs from a button in the bar and from cron:

```
0 7 * * * ~/.local/bin/toggle-theme.sh -l
0 19 * * * ~/.local/bin/toggle-theme.sh -d
```

| Modus Vivendi | Modus Operandi |
|---|---|
| ![Dark desktop with a file manager and Neovim](.local/share/dotfiles/floating-dark.png) | ![The same desktop in light mode](.local/share/dotfiles/floating-light.png) |

The colors come from [modus-themes.nvim](https://github.com/miikanissi/modus-themes.nvim),
my Neovim port of the [Modus themes](https://protesilaos.com/emacs/modus-themes) by
Protesilaos Stavrou.

## Scripts

They are all in [`.local/bin`](.local/bin). The ones I'd point out:

- [`ff.sh`](.local/bin/ff.sh) finds files by name, type or content with fzf and ripgrep.
- [`rofi_dman.sh`](.local/bin/rofi_dman.sh) mounts, unmounts, ejects and lists drives from
  a Rofi menu.
- [`rofi_killprocess.sh`](.local/bin/rofi_killprocess.sh) kills a process you pick from a
  list.
- [`sway-mode.sh`](.local/bin/sway-mode.sh) switches Sway between monitor and workspace
  setups.

## Installation

The repository is checked out straight into the home directory, so there are no symlinks
to manage. Back up your own files first, because the checkout stops if they are in the
way.

```bash
git --work-tree $HOME --git-dir $HOME/dotfiles init
git --work-tree $HOME --git-dir $HOME/dotfiles remote add -t \* -f origin https://github.com/miikanissi/dotfiles.git
git --work-tree $HOME --git-dir $HOME/dotfiles checkout master
git --work-tree $HOME --git-dir $HOME/dotfiles config --local status.showUntrackedFiles no
```

Then install the programs in [`programs.csv`](programs.csv), the font and the icon
themes, and pick a Sway profile:

```bash
~/.local/bin/install_programs.sh
~/.local/bin/install_nerd_fonts_ubuntu_mono.sh
~/.local/bin/install_icon_themes.sh
~/.local/bin/sway-mode.sh default
```

`install_programs.sh` is for Debian 13 with contrib and non-free turned on. It installs what
it can from Debian and Flathub, then lists the few programs you have to get yourself. Run
it with `-n` to see what is missing first.

The icon themes are a release download because they are about 80,000 small files each.

Tokens and work settings stay out of this repository. They load from `~/.bashrc.local`,
`~/.gitconfig.local` and `~/.config/nvim/private-snippets/` when those exist.

<details>
<summary>Run the keyboard script when a keyboard is plugged in</summary>

Create `/etc/udev/rules.d/99-keyboard.rules` with the vendor and model ID that `lsusb`
shows for your keyboard:

```
ACTION=="bind", SUBSYSTEM=="usb", ENV{ID_VENDOR_ID}=="04b4", ENV{ID_MODEL_ID}=="0510" RUN+="/bin/su m --command='/home/m/.local/bin/keyboard.sh'"
```

</details>

## Links

- [miikanissi.com](https://miikanissi.com), my website and blog
- [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), a good starting point for
  a Neovim config
- [Arch Wiki](https://wiki.archlinux.org/), useful on any distro
