import os
import socket

# These imports are used by Qtile's internal mechanisms (e.g., hooks, layout definitions)
# even if they are not directly called as functions within this file.
# The `noqa: F401` suppresses linter warnings for these framework-specific usages.
from groups import create_groups
from hooks import autostart  # noqa: F401
from input import get_mouse_config, get_wl_input_rules
from keybinds import create_keys
from layouts import floating_layout, layouts  # noqa: F401
from libqtile import bar, qtile
from libqtile.config import Animation, Screen, WaylandAnimations
from theme_loader import colors
from widgets import create_widget_list

# Constants
HOST = socket.gethostname()
MOD = "mod4"
IS_WAYLAND = qtile.core.name == "wayland"

# Application definitions
APPS = {
    "terminal": "footclient",
    "browser": "librewolf",
    "launcher": "fuzzel",
    "launcher-options": "",
    "file_manager": "thunar",
    "notification_center": "swaync-client -t -sw",
}
APPS["editor"] = f"{APPS['terminal']} -e nvim"

TERMINAL_WM_CLASSES = {
    "ghostty": "com.mitchellh.ghostty",
    "foot": "foot",
    "kitty": "kitty",
    "alacritty": "Alacritty",
    # Add others as needed
}

# Client management
FULLSCREEN_RULES = {
    "wm_class": [],
    "name": ["flameshot"],
}

# Backend setup
if IS_WAYLAND:
    os.environ.update(
        {
            "XDG_SESSION_DESKTOP": "qtile:wlroots",
            "XDG_CURRENT_DESKTOP": "qtile:wlroots",
        }
    )

# Essentials
keys = create_keys()
groups = create_groups()
mouse = get_mouse_config()
wl_input_rules = get_wl_input_rules()


# Widget configuration
widget_defaults = {
    "font": colors["font"],
    "fontsize": 14,
    "padding": 3,
}
extension_defaults = widget_defaults.copy()

# Screens
screens = [
    Screen(
        top=bar.Bar(
            create_widget_list(),
            24,
            background=colors["base00"],
        ),
    ),
]

dgroups_key_binder = None
dgroups_app_rules = []
follow_mouse_focus = True
bring_front_click = False
floats_kept_above = True
cursor_warp = False
auto_fullscreen = True
focus_on_window_activation = "smart"
reconfigure_screens = True
auto_minimize = True
wl_xcursor_theme = "Nordzy-cursors"
wl_xcursor_size = 24

wl_animation = WaylandAnimations(
    slide=Animation(duration=200, ease="out_quint"),
    spawn=Animation(duration=200, ease="out_quint"),
    kill=Animation(duration=200, ease="out_quint"),
    dropdown=Animation(duration=200, ease="out_quint"),
    default=Animation(duration=200, ease="out_quint"),
)

wmname = "QTILE"
