import subprocess

from libqtile import hook


# Startup hook
@hook.subscribe.startup_once
def autostart() -> None:
    """
    Hook that runs once during startup
    Used to autostart some essential apps related to Dotfiles.
    """
    from config import APPS, HOST, IS_WAYLAND

    base_commands = [
        "systemctl --user restart pipewire",
        "systemctl --user restart app-com.mitchellh.ghostty.service",
        "blueman-applet",
        "udiskie",
        "flameshot",
        "focus-mode",
        "mpDris2",
        "mpd-notify",
        "mpd-rpc",
    ]

    wayland_commands = [
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
        "systemctl restart --user wlsunset.service",
        "foot --server",
        "swww-daemon",
        "wallrandom",
        "swaync",
    ]

    desktop_commands = [APPS["browser"], "discord"]

    commands = base_commands
    if IS_WAYLAND:
        commands.extend(wayland_commands)
    if HOST == "desktop":
        commands.extend(desktop_commands)

    for cmd in commands:
        subprocess.Popen(
            cmd,
            shell=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )


# @hook.subscribe.client_managed
# def force_fullscreen(client) -> None:
#     """
#     Some clients won't start fullscreen (exclusive to wayland)
#     With this function we force clients defined in FULLSCREEN_RULES to enter fullscreen
#     """
#     from config import FULLSCREEN_RULES
#
#     if not type(FULLSCREEN_RULES) == dict:
#         return
#
#     if client.name in FULLSCREEN_RULES.get("name", []):
#         client.fullscreen = True
#         return
#
#     wm_class = client.get_wm_class()
#     if wm_class:
#         for cls in wm_class:
#             if cls in FULLSCREEN_RULES.get("wm_class", []):
#                 client.fullscreen = True
#                 return


@hook.subscribe.client_managed
def floating_windows_front(client) -> None:
    """
    Floating windows spawn below others (exclusive to wayland)
    With this function we force floating windows to spawn front
    """

    if client.floating:
        client.keep_above(enable=True)
