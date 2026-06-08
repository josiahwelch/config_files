# use UTF-8 everywhere
export LANG=en_US.UTF-8

# specify location of kshrc
export ENV=$HOME/.kshrc

# load Xresources file
xrdb -merge $HOME/.Xresources

# xidle will lock your display after a period of inactivity
xidle &

# sadly, xclock has a bug where the font selection is ignored when UTF-8
# is enabled, so we unset LANG here.
LANG= xclock -strftime "%a %e %b %Y %H:%M" &

# disable system beep
xset b off

sleep 8 

apm -A

# if you have a ThinkPad, the following lines enable TrackPoint
# scrolling by dragging with the middle button.
# xinput set-prop 8 278 0.375
# xinput set-prop 8 285 12.5
xinput set-prop 8 278 0.15625
xinput set-prop 8 280 1
xinput set-prop 8 277 2
xinput set-prop "/dev/wsmouse" "WS Pointer Wheel Emulation" 1 
xinput set-prop "/dev/wsmouse" "WS Pointer Wheel Emulation Button" 2 
xinput set-prop "/dev/wsmouse" "WS Pointer Wheel Emulation Axes" 6 7 4 5 
xinput set-button-map "/dev/wsmouse" 3 2 1

# doas wsconsctl mouse1.scaling=5

#export ENV=$HOME/.kshrc
# xsetroot -solid steelblue
# openbsd-wallpaper
xwallpaper --daemon --zoom ~/Pictures/Kodak\ 188.jpg
exec cwm

# exec ck-launch-session startplasma-x11
