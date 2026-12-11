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

# Based on folke's tokyonight moon
if [ $theme = tokyo_moon ]
    set -g red ff757f # 8.1:1    #ff757f
    set -g green c3e88d # 15.24:1  #c3e88d
    set -g yellow ffc777 # 13.68:1  #ffc777
    set -g orange ff966c # 9.83:1   #ff966c
    set -g purple fca7ea # 11.85:1  #fca7ea
    set -g cyan 86e1fc # 14.18:1  #86e1fc
    set -g pink c099ff # 9.24:1   #c099ff
    set -g comment 9aa5ce # 8.65:1   #9aa5ce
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
# Colors from terms/kitty/themes/github_dark.conf (bg #0d1117)
if [ $theme = github_dark ]
    set -g red ff7b72 # 7.51:1   #ff7b72
    set -g green 3fb950 # 7.45:1   #3fb950
    set -g yellow d29922 # 7.50:1   #d29922
    set -g orange e3b341 # 9.72:1   #e3b341
    set -g purple bc8cff # 7.51:1   #bc8cff
    set -g cyan 39c5cf # 9.07:1   #39c5cf
    set -g pink d2a8ff # 9.72:1   #d2a8ff
    # set -g comment 6e7681 # 4.12:1   #6e7681
    set -g comment 8b949e # 6.15:1   #8b949e
end
