source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
set -gx EDITOR micro
set -gx VISUAL micro
if status is-login; and test -z "$WAYLAND_DISPLAY"; and test "$XDG_VTNR" = 1; exec sway; end
