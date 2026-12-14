# ~/.config/zsh/colors.zsh
#
# Theme palettes, used by syntax highlighting and autosuggestions in .zshrc.
# Pick one with `theme=<name>` in .zshrc before sourcing this file.
# The number after each color is its contrast against the theme background

case $theme in
  modus_vivendi)
    red='#ff5f59'     # 7.48:1
    green='#44bc44'   # 13.41:1
    yellow='#fec43f'  # 13.18:1
    orange='#dfaf7a'  # 10.55:1
    purple='#b6a0ff'  # 9.46:1
    cyan='#00d3d0'    # 13.42:1
    pink='#feacd0'    # 12.02:1
    comment='#989898' # 7.27:1
    ;;
  # Based on folke's tokyonight moon
  tokyonight_moon)
    red='#ff757f'     # 8.1:1
    green='#c3e88d'   # 15.24:1
    yellow='#ffc777'  # 13.68:1
    orange='#ff966c'  # 9.83:1
    purple='#fca7ea'  # 11.85:1
    cyan='#86e1fc'    # 14.18:1
    pink='#c099ff'    # 9.24:1
    comment='#9aa5ce' # 8.65:1
    ;;
  # Based on folke's tokyonight storm (kitty/themes/tokyonight_storm.conf)
  tokyonight_storm)
    red='#f7768e'     # 7.94:1  color1
    green='#9ece6a'   # 11.49:1 color2
    yellow='#e0af68'  # 10.5:1  color3
    orange='#ff9e64'  # 10.33:1 color16
    purple='#c7a9ff'  # 10.55:1 color13
    cyan='#7dcfff'    # 12.24:1 color6
    pink='#bb9af7'    # 9.08:1  color5
    comment='#a9b1d6' # 9.95:1  color7
    ;;
  # https://catppuccin.com/palette
  catppuccin_mocha)
    red='#f38ba8'     # 9.06:1
    green='#a6e3a1'   # 14.12:1
    yellow='#f9e2af'  # 16.52:1
    orange='#fab387'  # 11.86:1
    purple='#cba6f7'  # 10.33:1
    cyan='#94e2d5'    # 14.09:1
    pink='#f5c2e7'    # 13.75:1
    comment='#9399b2' # 7.43:1
    ;;
  # GitHub Dark
  # https://github.com/PyaeSoneAungRgn/github-zed-theme (GitHub Dark, bg #010409)
  github_dark)
    red='#ff7b72'     # 8.14:1
    green='#7ee787'   # 13.37:1
    yellow='#d29922'  # 8.14:1
    orange='#ffa657'  # 10.6:1
    purple='#be8fff'  # 8.37:1
    cyan='#39c5cf'    # 9.84:1
    pink='#d2a8ff'    # 10.55:1
    comment='#9198a1' # 7.05:1
    ;;
esac
