#!/bin/bash
# Toggle the touchpad on/off. Bound to XF86TouchpadToggle in `config`.
# Requires the synaptics driver (`synclient`); libinput-only systems need
# `xinput` instead.
if synclient -l | grep "TouchpadOff .*=.*0" ; then
    synclient TouchpadOff=1 ;
else
    synclient TouchpadOff=0 ;
fi
