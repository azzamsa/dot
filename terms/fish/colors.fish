#!/usr/bin/env fish

if [ $theme = modus_vivendi ]
    set -g red ff5f59 # 7.48:1   #ff5f59
    set -g green 44bc44 # 13.41:1  #44bc44
    set -g yellow fec43f # 13.18:1  #fec43f
    set -g orange dfaf7a # 10.55:1  #dfaf7a
    set -g purple b6a0ff # 9.46:1   #b6a0ff
    set -g cyan 00d3d0 # 13.42:1  #00d3d0
    set -g pink feacd0 # 12.02:1  #feacd0
    set -g comment 989898 # 7.27:1   #989898
end

# https://github.com/protesilaos/modus-themes (modus-vivendi-tinted, bg #0d0e1c)
if [ $theme = modus_vivendi_tinted ]
    set -g red ff7f86 # 7.68:1   #ff7f86 (red-cooler; base red is only 6.4:1 here)
    set -g green 44bc44 # 7.77:1   #44bc44
    set -g yellow fec43f # 12.02:1  #fec43f
    set -g orange dfaf7a # 9.62:1   #dfaf7a
    set -g purple b6a0ff # 8.63:1   #b6a0ff
    set -g cyan 00d3d0 # 10.24:1  #00d3d0
    set -g pink feacd0 # 10.97:1  #feacd0
    set -g comment 989898 # 6.64:1   #989898
end

# https://github.com/protesilaos/ef-themes (ef-dark)
if [ $theme = ef_dark ]
    set -g red ef6560 # 6.7:1    #ef6560
    set -g green 0faa26 # 6.8:1    #0faa26
    set -g yellow bf9032 # 7.25:1   #bf9032
    # set -g orange d1843f # 7.08:1   #d1843f
    set -g orange df8a5a # 7.08:1   #df8a5a
    set -g purple af85ff # 7.62:1   #af85ff
    set -g cyan 1dbfcf # 9.41:1   #1dbfcf
    set -g pink e580ea # 8.61:1   #e580ea
    set -g comment cf9f8f # 9.01:1   #cf9f8f
end

# Based on folke's tokyonight moon
if [ $theme = tokyonight_moon ]
    set -g red ff757f # 8.1:1    #ff757f
    set -g green c3e88d # 15.24:1  #c3e88d
    set -g yellow ffc777 # 13.68:1  #ffc777
    set -g orange ff966c # 9.83:1   #ff966c
    set -g purple fca7ea # 11.85:1  #fca7ea
    set -g cyan 86e1fc # 14.18:1  #86e1fc
    set -g pink c099ff # 9.24:1   #c099ff
    set -g comment 636da6 # 4.27:1   #636da6
end

# https://catppuccin.com/palette
if [ $theme = catppuccin_mocha ]
    set -g red f38ba8 # 9.06:1,  #f38ba8
    set -g green a6e3a1 # 14.12:1, #a6e3a1
    set -g yellow f9e2af # 16.52:1, #f9e2af
    set -g orange fab387 # 11.86:1, #fab387
    set -g purple cba6f7 # 10.33:1, #cba6f7
    set -g cyan 94e2d5 # 14.09:1, #94e2d5
    set -g pink f5c2e7 # 13.75:1, #f5c2e7
    set -g comment 9399b2 # 7.43:1   #9399b2
end

# GitHub Dark
# https://github.com/PyaeSoneAungRgn/github-zed-theme (GitHub Dark, bg #010409)
if [ $theme = github_dark ]
    set -g red ff7b72 # 8.14:1   #ff7b72
    set -g green 7ee787 # 13.37:1  #7ee787
    set -g yellow d29922 # 8.14:1   #d29922
    set -g orange ffa657 # 10.6:1   #ffa657
    set -g purple be8fff # 8.37:1   #be8fff
    set -g cyan 39c5cf # 9.84:1   #39c5cf
    set -g pink d2a8ff # 10.55:1  #d2a8ff
    set -g comment 9198a1 # 7.05:1   #9198a1
end
