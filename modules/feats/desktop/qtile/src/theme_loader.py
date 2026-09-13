import importlib.util
import os


def load_theme():
    runtime_dir = os.environ.get("XDG_RUNTIME_DIR", f"/run/user/{os.getuid()}")
    theme_path = os.path.join(runtime_dir, "nati", "theme.py")

    spec = importlib.util.spec_from_file_location("theme", theme_path)
    if not spec:
        return

    theme = importlib.util.module_from_spec(spec)
    if spec.loader:
        spec.loader.exec_module(theme)

    return theme.colors


colors = load_theme()
