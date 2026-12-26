from __future__ import annotations

import subprocess
from typing import Any

from kitty.boss import Boss
from kitty.window import Window


DBUS_DEST = "org.fcitx.Fcitx5"
DBUS_PATH = "/rime"
DBUS_INTERFACE = "org.fcitx.Fcitx.Rime1"

# (OS window ID, Tab ID) -> Rime ascii_mode
_states: dict[tuple[int, int], bool] = {}

# OS window ID -> previously observed active Tab ID
_active_tabs: dict[int, int] = {}


def get_ascii_mode() -> bool | None:
    try:
        result = subprocess.run(
            [
                "busctl",
                "--user",
                "call",
                DBUS_DEST,
                DBUS_PATH,
                DBUS_INTERFACE,
                "IsAsciiMode",
            ],
            capture_output=True,
            text=True,
            timeout=1,
            check=True,
        )
        value = result.stdout.strip().split()[-1]
        if value == "true":
            return True
        if value == "false":
            return False
    except (OSError, subprocess.SubprocessError, IndexError):
        pass

    return None


def set_ascii_mode(enabled: bool) -> bool:
    try:
        subprocess.run(
            [
                "busctl",
                "--user",
                "call",
                DBUS_DEST,
                DBUS_PATH,
                DBUS_INTERFACE,
                "SetAsciiMode",
                "b",
                "true" if enabled else "false",
            ],
            capture_output=True,
            text=True,
            timeout=1,
            check=True,
        )
        return True
    except (OSError, subprocess.SubprocessError):
        return False


def on_tab_bar_dirty(
    boss: Boss,
    window: Window,
    data: dict[str, Any],
) -> None:
    tab_manager = data.get("tab_manager")
    if tab_manager is None:
        return

    tab = tab_manager.active_tab
    if tab is None:
        return

    os_window_id = tab.os_window_id
    tab_id = tab.id

    previous_tab_id = _active_tabs.get(os_window_id)

    # First observation: initialize the current tab.
    if previous_tab_id is None:
        mode = get_ascii_mode()
        if mode is not None:
            _states[(os_window_id, tab_id)] = mode
            _active_tabs[os_window_id] = tab_id
        return

    # Tab bar changes that do not switch the active tab are irrelevant.
    if previous_tab_id == tab_id:
        return

    # Read the shared Rime state before changing it.
    current_mode = get_ascii_mode()
    if current_mode is None:
        return

    # Save the state of the tab we are leaving.
    _states[(os_window_id, previous_tab_id)] = current_mode

    # Restore the target tab's previous state.
    target_key = (os_window_id, tab_id)
    target_mode = _states.get(target_key)

    # A new tab inherits the current state.
    if target_mode is None:
        _states[target_key] = current_mode
    elif target_mode != current_mode:
        if not set_ascii_mode(target_mode):
            return

    _active_tabs[os_window_id] = tab_id
