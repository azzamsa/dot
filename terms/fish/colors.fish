#!/usr/bin/env fish

# Tinted has similar palletes, just different bg.
# Keeping one Modus variant is enough.
if [ $theme = modus_vivendi ]
    set -g foreground ffffff # 21:1     #ffffff
    set -g selection 5a5a5a # #5a5a5a (bg-region)
    set -g red ff5f59 # 7.48:1   #ff5f59
    set -g green 44bc44 # 13.41:1  #44bc44
    set -g yellow fec43f # 13.18:1  #fec43f
    set -g orange dfaf7a # 10.55:1  #dfaf7a
    set -g purple b6a0ff # 9.46:1   #b6a0ff
    set -g cyan 00d3d0 # 13.42:1  #00d3d0
    set -g pink feacd0 # 12.02:1  #feacd0
    set -g comment 989898 # 7.27:1   #989898
end

# https://github.com/protesilaos/ef-themes (ef-dark)
if [ $theme = ef_dark ]
    set -g foreground d0d0d0 # 13.6:1   #d0d0d0
    set -g selection 2a234a # #2a234a (bg-region)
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
