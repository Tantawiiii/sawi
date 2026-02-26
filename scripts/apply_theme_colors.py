#!/usr/bin/env python3
"""Replace AppColors semantic usages with context.appThemeColors across lib."""
import os
import re

LIB = "lib"
IMPORT = "import 'package:sawi/core/theme/app_theme_colors.dart';"
REPLACEMENTS = [
    ("AppColors.background", "context.appThemeColors.background"),
    ("AppColors.surface", "context.appThemeColors.surface"),
    ("AppColors.surfaceVariant", "context.appThemeColors.surfaceVariant"),
    ("AppColors.textPrimary", "context.appThemeColors.textPrimary"),
    ("AppColors.textSecondary", "context.appThemeColors.textSecondary"),
    ("AppColors.textTertiary", "context.appThemeColors.textTertiary"),
    ("AppColors.border", "context.appThemeColors.border"),
    ("AppColors.divider", "context.appThemeColors.divider"),
]

def process(path: str) -> bool:
    with open(path, "r", encoding="utf-8") as f:
        content = f.read()
    if "app_theme_colors" in content:
        return False
    needs_import = any(old in content for old, _ in REPLACEMENTS)
    if not needs_import:
        return False
    for old, new in REPLACEMENTS:
        content = content.replace(old, new)
    if IMPORT not in content:
        m = re.search(r"import\s+['\"].*app_colors\.dart['\"];", content)
        if m:
            content = content[: m.end()] + "\nimport 'package:sawi/core/theme/app_theme_colors.dart';" + content[m.end() :]
    with open(path, "w", encoding="utf-8") as f:
        f.write(content)
    return True

def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    lib = os.path.join(root, LIB)
    n = 0
    for dirpath, _, filenames in os.walk(lib):
        for name in filenames:
            if not name.endswith(".dart"):
                continue
            path = os.path.join(dirpath, name)
            if "app_theme" in path or "app_theme_colors" in path or "app_colors" in path:
                continue
            if process(path):
                n += 1
                print(path)
    print(f"Updated {n} files.")

if __name__ == "__main__":
    main()
