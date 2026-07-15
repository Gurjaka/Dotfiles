import os

from libqtile import qtile
from qtile_extras import widget
from qtile_extras.widget.decorations import PowerLineDecoration
from theme import colors

stroke_color = colors["base01"]


def powerline(direction: str) -> dict:
    """Create powerline decoration."""
    return {
        "decorations": [
            PowerLineDecoration(
                path=direction,
                stroke_weight=4,
                stroke_colour=stroke_color,
                use_widget_background=True,
            )
        ]
    }


def search() -> None:
    from config import APPS

    qtile.cmd_spawn(f"{APPS['launcher']} {APPS['launcher-options']}")


def create_widget_list() -> list:
    """Create and return the widget list for the bar."""

    base_color = (
        colors["base15"] if colors["theme"] == "nord" else colors["base10"]
    )

    widgets = [
        widget.TextBox(
            text="󱄅",
            background=stroke_color,
            foreground=colors["base09"],
            fontsize=20,
            padding=8,
            mouse_callbacks={
                "Button1": lambda: qtile.cmd_spawn(
                    "xdg-open https://wiki.nixos.org/wiki/NixOS_Wiki"
                )
            },
            **powerline("forward_slash"),
        ),
        widget.GroupBox(
            highlight_method="text",
            borderwidth=3,
            rounded=True,
            foreground=base_color,
            highlight_color=colors["base01"],
            active=base_color,
            inactive=colors["base03"],
            this_current_screen_border=colors["base09"],
            this_screen_border=colors["base01"],
            urgent_border=colors["base11"],
            disable_drag=True,
            **powerline("back_slash"),
        ),
        widget.Spacer(length=2),
        widget.CurrentLayout(
            foreground=colors["base09"],
            mode="both",
            icon_first=True,
            scale=0.7,
            padding=4,
        ),
        widget.Spacer(
            length=2,
            **powerline("back_slash"),
        ),
        widget.TextBox(
            text="  ",
            background=stroke_color,
            foreground=base_color,
            mouse_callbacks={"Button1": search},
        ),
        widget.TextBox(
            fmt="Search",
            background=stroke_color,
            foreground=base_color,
            mouse_callbacks={"Button1": search},
            **powerline("rounded_left"),
        ),
        widget.WindowName(
            foreground=colors["base09"],
            format=" {name} ",
            empty_group_string=" desktop",
        ),
        widget.Spacer(**powerline("rounded_right")),
        widget.Mpd2(
            foreground=base_color,
            background=stroke_color,
            status_format="{play_status} {artist} - {title}",
            max_chars=35,
        ),
        widget.Spacer(
            length=2,
            background=stroke_color,
            **powerline("forward_slash"),
        ),
        widget.TextBox(
            text=" 󰍛",
            fontsize=20,
            foreground=colors["base09"],
        ),
        widget.CPU(
            foreground=colors["base09"],
            format="{load_percent}% ",
            **powerline("forward_slash"),
        ),
        widget.TextBox(
            text=" 󰍜",
            fontsize=16,
            foreground=colors["base09"],
        ),
        widget.Memory(
            format="{MemPercent}% ",
            foreground=colors["base09"],
            **powerline("forward_slash"),
        ),
    ]

    # Add battery widget for laptops
    if os.path.exists("/sys/class/power_supply/BAT0"):
        widgets.append(
            widget.Battery(
                foreground=colors["base09"],
                charge_char=" 󰂄",
                discharge_char=" 󰁿",
                empty_char=" 󰂎",
                format="{char} {percent:2.0%} {hour:d}:{min:02d} ",
                **powerline("forward_slash"),
            )
        )

    widgets.extend(
        [
            widget.TextBox(
                text="  ",
                foreground=colors["base09"],
            ),
            widget.PulseVolume(
                fmt="{} ",
                foreground=colors["base09"],
                **powerline("forward_slash"),
            ),
            widget.TextBox(
                text="  ",
                fontsize=20,
                foreground=colors["base09"],
            ),
            widget.KeyboardLayout(
                fmt="{} ",
                foreground=colors["base09"],
                configured_keyboards=["us dvp", "ge", "us"],
                display_map={"us dvp": "DVP", "ge": "GE", "us": "US"},
                option="caps:escape",
                **powerline("back_slash"),
            ),
            widget.TextBox(
                text="  ",
                fontsize=16,
                background=stroke_color,
                foreground=base_color,
            ),
            widget.Clock(
                format="%I:%M %p ",
                background=stroke_color,
                foreground=base_color,
            ),
        ]
    )

    return widgets
