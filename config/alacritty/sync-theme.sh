#!/bin/bash
# Syncs Alacritty theme with the GNOME color scheme (dark/light).

THEMES_DIR="$HOME/.config/alacritty/themes"
ACTIVE="$THEMES_DIR/active-theme.toml"
DARK="$THEMES_DIR/dracula.toml"
LIGHT="$THEMES_DIR/catppuccin-latte.toml"

CLAUDE_SETTINGS="$HOME/.claude/settings.json"

set_claude_theme() {
    local theme="$1"
    if [ -f "$CLAUDE_SETTINGS" ]; then
        jq --arg t "$theme" '.theme = $t' "$CLAUDE_SETTINGS" > "${CLAUDE_SETTINGS}.tmp" \
            && mv "${CLAUDE_SETTINGS}.tmp" "$CLAUDE_SETTINGS"
    fi
}

apply() {
    local scheme
    scheme=$(gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null | tr -d "'")
    if [ "$scheme" = "prefer-dark" ]; then
        printf '[general]\nimport = ["~/.config/alacritty/themes/dracula.toml"]\n' > "$ACTIVE"
        set_claude_theme "dark"
    else
        printf '[general]\nimport = ["~/.config/alacritty/themes/catppuccin-latte.toml"]\n' > "$ACTIVE"
        set_claude_theme "light"
    fi
}

apply

# Watch for system color-scheme changes
dconf watch /org/gnome/desktop/interface/color-scheme 2>/dev/null | while IFS= read -r _; do
    apply
done
