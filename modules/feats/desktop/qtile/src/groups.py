from libqtile.config import DropDown, Group, Match, ScratchPad


# Groups configuration
def create_groups() -> list:
    """Create and return workspace groups."""

    from config import APPS, TERMINAL_WM_CLASSES

    term = APPS["terminal"].split("client")[0]

    scratchpad = ScratchPad(
        "scratchpad",
        [
            DropDown(
                "Music",
                f"{term} -e rmpc",
                match=Match(wm_class=TERMINAL_WM_CLASSES[term]),
                opacity=1,
                height=0.5,
                on_focus_lost_hide=False,
            ),
            DropDown(
                "Term",
                term,
                match=Match(wm_class=TERMINAL_WM_CLASSES[term]),
                opacity=1,
                height=0.8,
                width=0.8,
                x=0.1,
                y=0.1,
                on_focus_lost_hide=False,
            ),
            DropDown(
                "vesktop",
                "vesktop --enable-features=WebRTCPipeWireCapturer,WaylandWindowDecorations --ozone-platform=wayland",
                match=Match(wm_class="discord"),
                opacity=1,
                height=0.8,
                width=0.8,
                x=0.1,
                y=0.1,
                on_focus_lost_hide=False,
            ),
            DropDown(
                "Telegram",
                "Telegram",
                match=Match(wm_class="telegram-desktop"),
                height=0.8,
                width=0.8,
                x=0.1,
                y=0.1,
                on_focus_lost_hide=False,
            ),
        ],
    )

    # Define group matches
    group_matches = {
        "2": [
            Match(wm_class="firefox"),
            Match(wm_class="vivaldi-stable"),
            Match(wm_class="librewolf"),
            Match(wm_class="brave-browser"),
        ],
        "0": [Match(wm_class="steam")],
    }

    # Create numbered groups
    numbered_groups = []
    roman = ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X"]

    for i in range(1, 10):
        group_id = str(i)
        label = roman[i - 1]
        matches = group_matches.get(group_id, [])
        numbered_groups.append(Group(group_id, label=label, matches=matches))

    # Add group 0 (steam)
    numbered_groups.append(
        Group("0", label=roman[-1], matches=group_matches["0"])
    )

    return [scratchpad] + numbered_groups
