# Fireslime Colorscheme Test - Python
# Open this file in Vim with fireslime loaded to preview Python syntax highlighting.
#
# Highlight groups tested:
#   Comment, Keyword, Function, String, Number, Boolean, Constant,
#   pythonBuiltinFunc

# TODO: Does this TODO stand out?
# FIXME: What about FIXME?

import os
import sys
from typing import Dict, List, Optional, Tuple

# ── Constants (const #c54600) ─────────────────────────────────
MAX_RETRIES = 3
DEFAULT_TIMEOUT = 30.0
API_VERSION = "2.1"

# ── pythonBuiltinFunc (builtin #910c08) ← Hard to read? ──────
print("Testing builtins...")
length = len([1, 2, 3])
numbers = list(range(10))
total = sum(numbers)
mapped = list(map(str, numbers))
filtered = list(filter(lambda x: x > 5, numbers))
text = str(42)
integer = int("42")
floating = float("3.14")
sorted_list = sorted([3, 1, 4, 1, 5])
reversed_list = list(reversed([1, 2, 3]))
zipped = list(zip([1, 2], ["a", "b"]))
any_true = any([False, True, False])
all_true = all([True, True, True])
max_val = max(1, 2, 3)
min_val = min(1, 2, 3)
abs_val = abs(-42)
rounded = round(3.14159, 2)
value = isinstance("hello", str)
has_attr = hasattr([], "append")
obj_type = type([])
ident = id(object())
hashed = hash("test")
enum_list = list(enumerate(["a", "b", "c"]))
input_val = repr("hello")


# ── Class definition ──────────────────────────────────────────
class ColorChecker:
    """Check color contrast ratios for accessibility."""

    def __init__(self, name: str, palette: Optional[Dict] = None):
        self.name = name
        self.palette = palette or {}
        self._contrast_ratio = 0.0

    def calculate_contrast(self, fg: str, bg: str) -> float:
        """Calculate WCAG contrast ratio between two colors."""
        fg_lum = self._relative_luminance(fg)
        bg_lum = self._relative_luminance(bg)

        if fg_lum > bg_lum:
            ratio = (fg_lum + 0.05) / (bg_lum + 0.05)
        elif fg_lum < bg_lum:
            ratio = (bg_lum + 0.05) / (fg_lum + 0.05)
        else:
            ratio = 1.0

        return round(ratio, 2)

    # ── Strings (str #bc9210) ──
    def report(self) -> str:
        message = f"Colorscheme: {self.name}"
        status = "PASS" if self._contrast_ratio >= 4.5 else "FAIL"
        return f"{message} - {status}"

    # ── Boolean (const #c54600) ──
    @property
    def accessible(self) -> bool:
        return self._contrast_ratio >= 4.5

    # ── Numbers (const #c54600) ──
    def severity(self, ratio: float) -> str:
        if ratio >= 7.0:
            return "AAA"
        elif ratio >= 4.5:
            return "AA"
        elif ratio >= 3.0:
            return "AA Large"
        else:
            return "FAIL"

    @staticmethod
    def _relative_luminance(hex_color: str) -> float:
        hex_color = hex_color.lstrip("#")
        r = int(hex_color[0:2], 16) / 255.0
        g = int(hex_color[2:4], 16) / 255.0
        b = int(hex_color[4:6], 16) / 255.0
        return 0.2126 * r + 0.7152 * g + 0.0722 * b


# ── Dictionary of problematic groups ──────────────────────────
PROBLEMS: Dict[str, Dict] = {
    "builtin": {"fg": "#910c08", "bg": "#350e01", "note": "Very low contrast"},
    "func": {"fg": "#c40000", "bg": "#350e01", "note": "Low contrast"},
    "comment": {"fg": "#595859", "bg": "#350e01", "note": "Borderline"},
    "folded": {"fg": "#4e440a", "bg": "#350e01", "note": "Very low contrast"},
}

# ── List comprehension ────────────────────────────────────────
failing = [name for name, info in PROBLEMS.items() if "Very" in info["note"]]

# ── Exception handling ────────────────────────────────────────
try:
    checker = ColorChecker("fireslime")
    result = checker.calculate_contrast("#910c08", "#350e01")
    print(f"Contrast ratio: {result}")
except ValueError as e:
    print(f"Error: {e}")
except Exception as e:
    print(f"Unexpected error: {e}")
finally:
    print("Done.")

# ── Lambda & functional ───────────────────────────────────────
check = lambda fg, bg: ColorChecker("test").calculate_contrast(fg, bg)

# ── Tuple, Set, None ──────────────────────────────────────────
colors: Tuple[str, ...] = ("#910c08", "#c40000", "#595859")
unique_issues: set = {"contrast", "readability"}
optional_value: Optional[str] = None

# ── Boolean operators ─────────────────────────────────────────
is_valid = True and not False or True
is_ready = is_valid is not None

if __name__ == "__main__":
    checker = ColorChecker("fireslime")
    for name, info in PROBLEMS.items():
        ratio = checker.calculate_contrast(info["fg"], info["bg"])
        grade = checker.severity(ratio)
        print(f"  {name:12s}  ratio={ratio:5.2f}  grade={grade}")
