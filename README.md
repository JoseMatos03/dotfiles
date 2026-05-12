# dotfiles

My personal setup for Asahi Fedora Linux on MacBook Pro M1.

## Stack

- **OS**: Asahi Fedora Linux (MacBook Pro M1)
- **DE**: GNOME with Blur my Shell, Rounded Window Corners, Just Perfection
- **Terminal**: Ghostty
- **Shell**: Zsh + Starship prompt
- **Editor**: NvChad (Neovim)
- **Monitor**: btop
- **Key remapping**: keyd (macOS-like Cmd key behaviour)

## Theme

Black/gray developer aesthetic throughout:
- GTK: Graphite-noir
- Icons: Papirus Dark
- Font: JetBrainsMono Nerd Font
- btop: custom-black theme

## Install

Clone and run the install script:

git clone https://github.com/YOUR_USERNAME/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh

## Structure

| Folder | Config |
|---|---|
| ghostty/ | Terminal emulator |
| nvim/ | NvChad options (transparency etc.) |
| btop/ | System monitor + custom theme |
| zsh/ | Shell config |
| starship/ | Prompt |
| keyd/ | Keyboard remapping |