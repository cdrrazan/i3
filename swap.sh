#!/usr/bin/env bash
# Swap the workspaces shown on two monitors.
# Bound to $mod+Shift+m in `config`.
#
# For every active output, focus its current workspace and push it to the
# output on the right. With two monitors this swaps them; with more it
# rotates them.
# requires jq

# jq prints "name:workspace" per output; IFS=: splits that into two fields
# and the name is discarded into _. Only "null:null" lines are skipped, so a
# named output without a workspace (e.g. xroot-0) still gets an i3-msg call.
IFS=:
i3-msg -t get_outputs | jq -r '.[]|"\(.name):\(.current_workspace)"' | grep -v '^null:null$' | \
while read -r _ current_workspace; do
    echo "moving ${current_workspace} right..."
    i3-msg workspace "${current_workspace}"
    i3-msg move workspace to output right   
done
