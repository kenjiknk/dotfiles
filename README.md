# dotfiles

i3 on X11, keyboard-driven, terminal apps over GUI ones, one colour theme
everywhere. Arch Linux on a ThinkPad.

![nvim, yazi and a shell, in Kanagawa Dragon](assets/desktop.png)

| Theme picker (`Super+t`) | Every keybinding (`Super+Shift+p`) |
|---|---|
| ![the theme picker](assets/themes.png) | ![the keybinding list](assets/keybinds.png) |

## Setup

- **WM:** [i3](https://i3wm.org) + [autotiling](https://github.com/nwg-piotr/autotiling)
- **Bar:** i3bar + [i3blocks](https://github.com/vivien/i3blocks)
- **Compositor:** [picom](https://github.com/yshui/picom), only dims unfocused windows
- **Launcher:** [rofi](https://github.com/davatorium/rofi) + clipmenu
- **Notifications:** [dunst](https://dunst-project.org)
- **Terminal:** [kitty](https://sw.kovidgoyal.net/kitty)
- **Shell:** zsh + [oh-my-zsh](https://ohmyz.sh) + [powerlevel10k](https://github.com/romkatv/powerlevel10k)
- **Editor:** [neovim](https://neovim.io), no config
- **Files:** [yazi](https://github.com/sxyazi/yazi)
- **Notes:** [tsuzuri](https://github.com/jaisuriya-11/tsuzuri)
- **Fonts:** Inter, JetBrains Mono Nerd Font
- **Themes:** Kanagawa Dragon, Gruvbox Dark, Ayu Dark, Solarized Osaka, OLED Minimal

## Install

```sh
sudo pacman -S i3-wm i3blocks autotiling picom rofi clipmenu dunst i3lock \
  xss-lock polkit-gnome xdg-desktop-portal-gtk kitty zsh zsh-syntax-highlighting \
  neovim yazi zathura zathura-pdf-mupdf btop fzf fd ripgrep bat eza glow \
  wiremix bluetui brightnessctl playerctl flameshot xclip xorg-xrandr \
  xorg-xinput xorg-xset xorg-setxkbmap adw-gtk-theme papirus-icon-theme \
  inter-font ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji \
  power-profiles-daemon rtkit pipewire pipewire-pulse wireplumber \
  networkmanager bluez gnome-keyring libnotify ly zram-generator stow git
yay -S xbanish xmousepasteblock tsuzuri-bin

git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ~/.oh-my-zsh/custom/themes/powerlevel10k
ln -sfn /usr/share/zsh/plugins/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/

git clone https://github.com/kenjiknk/dotfiles ~/dotfiles
~/dotfiles/install            # stow common/ and hosts/$(uname -n)/ into $HOME
~/dotfiles/install --system   # copy system/ into /etc (zram, Xorg)
chsh -s /usr/bin/zsh
sudo systemctl enable ly@tty2.service
systemctl --user enable --now gcr-ssh-agent.socket
```

ThinkPad only: `xf86-video-amdgpu` and `displaylink` (AUR).

## Keybindings

| Key | Action |
|---|---|
| `Super+Enter` | terminal |
| `Super+d` | launcher |
| `Super+Shift+q` | close window |
| `Super+h/j/k/l` | focus (`+Shift` to move) |
| `Super+1…0` | workspace (`+Shift` to move the window) |
| `Super+Shift+f` | files |
| `Super+Shift+n` | notes |
| `Super+n` | notification history |
| `Super+c` | clipboard history |
| `Super+t` | switch theme |
| `Super+Shift+s` | screenshot |
| `Super+Shift+e` | power menu |
| `Super+Shift+p` | list every binding |

## Themes

![The five palettes: Ayu Dark, Gruvbox Dark, Kanagawa Dragon, OLED Minimal and Solarized Osaka](assets/palettes.png)

`Super+t` switches the whole desktop at once: one palette in
`common/theme/.config/theme/themes/` is rendered into i3, the bar, rofi, dunst,
kitty, GTK, btop, yazi, zathura, Zen and more. To add one, copy a theme file and
change its colours.

## Credits

Palettes from [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim),
[gruvbox](https://github.com/morhetz/gruvbox),
[ayu](https://github.com/ayu-theme/ayu-colors) and
[solarized-osaka.nvim](https://github.com/craftzdog/solarized-osaka.nvim).
Originally based on [vyrx-dev/dotfiles](https://github.com/vyrx-dev/dotfiles),
whose "Symphony" theme the yazi theme derives from.

## License

[GPL-3.0-or-later](LICENSE). The parts that come from vyrx-dev/dotfiles keep their
[MIT license](LICENSES/MIT-vyrx-dotfiles.txt).
