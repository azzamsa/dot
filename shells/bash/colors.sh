#!/usr/bin/env bash

theme="{{ vars.theme }}"

case "$theme" in
	modus_vivendi|modus_vivendi_tinted)
		red="ff5f59"     # 7.48:1   #ff5f59
		green="44bc44"   # 13.41:1  #44bc44
		yellow="fec43f"  # 13.18:1  #fec43f
		orange="dfaf7a"  # 10.55:1  #dfaf7a
		purple="b6a0ff"  # 9.46:1   #b6a0ff
		cyan="00d3d0"    # 13.42:1  #00d3d0
		pink="feacd0"    # 12.02:1  #feacd0
		if [[ "$theme" == modus_vivendi_tinted ]]; then
			comment="ef8386" # 8.26:1   #ef8386
		else
			comment="989898" # 7.27:1   #989898
		fi
		;;

	# Based on folke's tokyonight moon
	tokyo_black)
		red="ff757f"     # 8.1:1    #ff757f
		green="c3e88d"   # 15.24:1  #c3e88d
		yellow="ffc777"  # 13.68:1  #ffc777
		orange="ff966c"  # 9.83:1   #ff966c
		purple="fca7ea"  # 11.85:1  #fca7ea
		cyan="86e1fc"    # 14.18:1  #86e1fc
		pink="c099ff"    # 9.24:1   #c099ff
		comment="9aa5ce" # 8.65:1   #9aa5ce
		;;

	# https://catppuccin.com/palette
	catppuccin_mocha)
		red="f38ba8"     # 9.06:1,  #f38ba8
		green="a6e3a1"   # 14.12:1, #a6e3a1
		yellow="f9e2af"  # 16.52:1, #f9e2af
		orange="fab387"  # 11.86:1, #fab387
		purple="cba6f7"  # 10.33:1, #cba6f7
		cyan="94e2d5"    # 14.09:1, #94e2d5
		pink="f5c2e7"    # 13.75:1, #f5c2e7
		comment="9399b2" # 7.43:1   #9399b2
		;;

	# Dracula: https://draculatheme.com/
	dracula)
		red="ff5555"     # 6.68:1   #ff5555
		green="50fa7b"   # 15.30:1  #50fa7b
		yellow="f1fa8c"  # 18.79:1  #f1fa8c
		orange="ffb86c"  # 12.32:1  #ffb86c
		purple="bd93f9"  # 8.71:1   #bd93f9
		cyan="8be9fd"    # 15.17:1  #8be9fd
		pink="ff79c6"    # 8.80:1   #ff79c6
		comment="9399b2" # 7.43:1   #9399b2
		;;

	# GitHub Dark High Contrast: https://github.com/primer/github-vscode-theme
	github_dark)
		red="ff9492"     # 9.90:1   #ff9492
		green="72f088"   # 14.54:1  #72f088
		yellow="f0b72f"  # 11.52:1  #f0b72f
		orange="ffb757"  # 12.16:1  #ffb757
		purple="dbb7ff"  # 12.23:1  #dbb7ff
		cyan="79c0ff"    # 9.73:1   #79c0ff (GitHub uses blue here)
		pink="ff7eb6"    # 8.91:1   #ff7eb6
		comment="9198a1" # 7.21:1   #9198a1
		;;
esac
