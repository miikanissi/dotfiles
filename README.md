[![Miika's Dotfiles](https://raw.githubusercontent.com/miikanissi/dotfiles/master/.local/share/miikas-dotfiles.png)](#my-dotfiles)

## My Dotfiles

<!-- prettier-ignore-start -->

<p>
  <a href="https://miikanissi.com"
    ><img
      src="https://raw.githubusercontent.com/miikanissi/dotfiles/master/.local/share/desktop.png"
      alt="Desktop Screenshot"
      align="right"
      width="400px"
  /></a>
</p>

<!-- prettier-ignore-end -->

This is my personal configuration for a custom Debian Desktop Environment, including
useful scripts, a list of all the programs I use and installation instructions, and my
personal color scheme. This mainly works as a reference for myself, but anyone else is
also welcome to enjoy and extend upon my configurations. Here are the details of my
setup:

- **Distro**: [Debian](https://www.debian.org/) - Stable and reliable
- **Compositor**: [Sway](https://swaywm.org/) - A tiling Wayland compositor
- **Bar**: [Waybar](https://github.com/Alexays/Waybar) - A customizable status bar
- **Notifications**: [SwayNotificationCenter](https://github.com/ErikReider/SwayNotificationCenter)
- **DM**: [LightDM](https://github.com/canonical/lightdm) - A simple display/login manager
- **Shell**: [Bash](https://www.gnu.org/software/bash/)
- **Terminal**: [Alacritty](https://github.com/alacritty/alacritty) with
  [tmux](https://github.com/tmux/tmux)
- **Launcher**: [Rofi](https://github.com/davatorium/rofi)
- **File Manager**: [PCManFM](https://wiki.archlinux.org/index.php/PCManFM)
- **Text Editors**: [Neovim](https://neovim.io/), and [Vim](https://www.vim.org/) with a
  minimal config
- **Music Player**: [MPD](https://www.musicpd.org/) and
  [NCMPCPP](https://github.com/ncmpcpp/ncmpcpp)

## Scripts

Most of my useful shell scripts are included in
[~/.local/bin/](https://github.com/miikanissi/dotfiles/tree/master/.local/bin/).

Here are some example scripts:

- [rofi_dman.sh](https://github.com/miikanissi/dotfiles/blob/master/.local/bin/rofi_dman.sh)
  is a script to manage devices with rofi/dmenu. Features include mounting, unmounting,
  ejecting and listing devices.
- [ff.sh](https://github.com/miikanissi/dotfiles/blob/master/.local/bin/ff.sh) is a
  script that uses FZF to find files by name, file type and/or content.
- [rofi_killprocess.sh](https://github.com/miikanissi/dotfiles/blob/master/.local/bin/killprocess.sh)
  is a script to kill running processes with rofi/dmenu.

## Colors

### [Modus Themes](https://github.com/miikanissi/modus-themes.nvim)

#### Modus Operandi

![Modus Operandi](https://raw.githubusercontent.com/miikanissi/dotfiles/master/.local/share/theme-light-template.png)

#### Modus Vivendi

![Modus Vivendi](https://raw.githubusercontent.com/miikanissi/dotfiles/master/.local/share/theme-dark-template.png)

## Installation

To install and integrate with your system, check out the master branch.

```bash
git --work-tree $HOME --git-dir $HOME/dotfiles init
git --work-tree $HOME --git-dir $HOME/dotfiles remote add -t \* -f origin git@github.com:miikanissi/dotfiles.git
git --work-tree $HOME --git-dir $HOME/dotfiles checkout master
git --work-tree $HOME --git-dir $HOME/dotfiles config --local status.showUntrackedFiles no
```

Alternatively, you can clone the repository and move the files manually.

To install all of my packages, you can run my installation script:

```bash
./.local/bin/install_programs.sh
```

I use Ubuntu Mono Nerd Font as my main font. You can use my script to download and
install it for your system:

```bash
chmod +x ~/.local/bin/install_nerd_fonts_ubuntu_mono.sh
~/.local/bin/install_nerd_fonts_ubuntu_mono.sh
```

The light and dark Modus icon themes are attached to a release instead of being in git.
This downloads them to `~/.icons`:

```bash
~/.local/bin/install_icon_themes.sh
```

To automatically run my keyboard setup script when keyboard is attached, we need to
create a udev rule in `/etc/udev/rules.d/99-keyboard.rules`. You can find the vendor and
model ID for all USB devices by running the command `lsusb`:

```
ACTION=="bind", SUBSYSTEM=="usb", ENV{ID_VENDOR_ID}=="04b4", ENV{ID_MODEL_ID}=="0510" RUN+="/bin/su m --command='/home/m/.local/bin/keyboard.sh'"
```

## Text Editors

I use Neovim ([~/.config/nvim/](https://github.com/miikanissi/dotfiles/tree/master/.config/nvim/))
and keep a minimal Vim setup ([~/.vim/](https://github.com/miikanissi/dotfiles/tree/master/.vim/))
for quick edits.

Private settings (tokens, work snippets) load from files that aren't in this repository:
`~/.bashrc.local`, `~/.gitconfig.local` and `~/.config/nvim/private-snippets/`.

## Light / Dark Mode Toggle

I switch between dark and light mode depending on the ambient light conditions. In order
to do that conveniently I have created a script
[toggle-theme.sh](https://github.com/miikanissi/dotfiles/blob/master/.local/bin/toggle-theme.sh),
which automatically changes the color theme on my most used applications (i.e. Neovim,
Alacritty, Sway, GTK).

![Dark and Light Mode Comparison](https://raw.githubusercontent.com/miikanissi/dotfiles/master/.local/share/desktop-dark-light.png)

## Links / Credits

To stay up to date with me, visit my [website](https://miikanissi.com). Useful Links:

- [Arch Wiki](https://wiki.archlinux.org/) — A great Linux resource for almost anything
- [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) — A great starting point
  for a Neovim "IDE" configuration
- [Protesilaos Stavrou](https://gitlab.com/protesilaos/dotfiles) — The color themes
  modus-operandi & modus-vivendi
