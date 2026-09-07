import shlex
import subprocess

from libqtile import hook


# Startup hook
@hook.subscribe.startup_once
def autostart() -> None:
    from config import IS_WAYLAND

    if IS_WAYLAND:
        cmd = (
            "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && "
            "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=wlroots && "
            "systemctl --user start qtile-session-bind.service"
        )
        subprocess.Popen(
            cmd,
            shell=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )

    base_commands = [
        "blueman-applet",
        "udiskie",
        "flameshot",
        "mpDris2",
        "mpd-notify",
    ]

    wayland_commands = [
        "foot --server",
        "awww-daemon",
        "wallrandom",
        "swaync",
    ]

    commands = base_commands + (wayland_commands if IS_WAYLAND else [])

    for cmd in commands:
        subprocess.Popen(
            shlex.split(cmd),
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
