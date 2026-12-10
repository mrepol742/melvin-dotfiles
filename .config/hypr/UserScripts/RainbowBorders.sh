#!/usr/bin/env bash
# for rainbow borders animation

function random_color() {
    echo "\"rgb($(openssl rand -hex 3))\""
}

function random_gradient() {
    local colors=()
    for _ in $(seq 10); do colors+=("$(random_color)"); done
    local IFS=,
    echo "{ colors = { ${colors[*]} }, angle = 270 }"
}

# rainbow colors only for active window
hyprctl eval "hl.config({ general = { col = { active_border = $(random_gradient) } } })" >/dev/null

# rainbow colors for inactive window (uncomment to take effect)
#hyprctl eval "hl.config({ general = { col = { inactive_border = $(random_gradient) } } })" >/dev/null
