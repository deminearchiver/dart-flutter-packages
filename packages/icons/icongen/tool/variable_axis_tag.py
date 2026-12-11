# /// script
# requires-python = ">=3.11"
# dependencies = [
#   "axisregistry==0.6.0",
# ]
# ///

import argparse
import math
from pathlib import Path
import re
import shutil
import subprocess
import sys

from axisregistry import AxisProto, AxisRegistry

DEFAULT_OUTPUT = (
    Path(__file__).resolve().parent.parent
    / "lib"
    / "src"
    / "types"
    / "variable_axis_tag.dart"
)

_EXCESSIVE_WHITESPACE_RE = re.compile(r"[ \t]{2,}")


def create_table_lines(header: list[str], rows: list[list[str]]) -> list[str]:
    widths = [max(len(str(item)) for item in col) for col in zip(header, *rows)]

    def row(items: list[str]) -> str:
        return (
            "| "
            + " | ".join(str(item).ljust(width) for item, width in zip(items, widths))
            + " |"
        )

    return [
        row(header),
        "| " + " | ".join("-" * width for width in widths) + " |",
        *map(row, rows),
    ]


def normalize_description_lines(description: str) -> list[str]:
    lines = [
        _EXCESSIVE_WHITESPACE_RE.sub(" ", line.strip())
        for line in description.splitlines()
    ]
    while lines and not lines[0]:
        lines.pop(0)
    while lines and not lines[-1]:
        lines.pop()
    return lines


def generate_dart_source(axis_registry: AxisRegistry) -> str:
    lines: list[str] = [
        "// GENERATED CODE - DO NOT MODIFY BY HAND",
        "",
        "/// A 4-character tag that identifies a variable font axis.",
        "extension type const VariableAxisTag._(",
        "  /// The underlying 4-character string value of this tag.",
        "  String _,",
        ") implements String {",
        "  /// Creates a [VariableAxisTag].",
        "  this;",
        "",
        "  /// Creates a [VariableAxisTag] from a 4-character string.",
        "  const new fromJson(String json)",
        "    : assert(",
        "        json.length == 4,",
        '        "Variable axis tag must contain exactly 4 characters.",',
        "      ),",
        "      _ = json;",
        "",
        "  /// Returns the underlying string value of this tag.",
        "  String toJson() => _;",
        "",
    ]

    sorted_axes: list[tuple[str, AxisProto]] = sorted(
        axis_registry.items(),
        key=lambda item: item[0].lower(),
    )

    for index, (tag, proto) in enumerate(sorted_axes):
        if index > 0:
            lines.append("")

        name: str = proto.display_name.strip()
        description_lines = normalize_description_lines(proto.description)
        default_value: float = proto.default_value
        min_value: float = proto.min_value
        max_value: float = proto.max_value
        precision: int = proto.precision
        step = math.pow(10, precision)

        table = create_table_lines(
            ["Default:", "Min:", "Max:", "Step:"],
            [[f"{default_value}", f"{min_value}", f"{max_value}", f"{step}"]],
        )

        docs: list[str] = [
            f'Variable font axis tagged "{tag}" - {name}.',
            "",
            *description_lines,
            "",
            "The [Google Fonts CSS v2 API](https://developers.google.com/fonts/docs/css2) "
            "defines the axis as:",
            "",
            *table,
        ]
        for line in docs:
            lines.append(f"  /// {line}" if line else "  ///")

        # Force compile-time assertion instead of raising an error.
        constructor_name = "_" if len(tag) == 4 else "fromJson"
        lines.append(
            f'  static const {tag.lower()} = VariableAxisTag.{constructor_name}("{tag}");'
        )

    lines.append("}")
    return "\n".join(lines) + "\n"


def format_dart_source(source: str, *, target_path: Path) -> str:
    dart_executable = shutil.which("dart")
    if dart_executable is None:
        raise RuntimeError(
            "Could not find `dart` executable on PATH to format generated output."
        )

    result = subprocess.run(
        [dart_executable, "format", "--stdin-name", str(target_path)],
        input=source,
        text=True,
        encoding="utf-8",
        capture_output=True,
        check=True,
    )
    return result.stdout


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Generate lib/src/types/variable_axis_tag.dart "
            "from Google Fonts axisregistry."
        ),
    )
    output_group = parser.add_mutually_exclusive_group()
    output_group.add_argument(
        "-o",
        "--output",
        type=Path,
        default=DEFAULT_OUTPUT,
        help="Path to write the generated Dart file (default: %(default)s).",
    )
    output_group.add_argument(
        "--stdout",
        action="store_true",
        help="Write the formatted Dart source to standard output instead of a file.",
    )
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> None:
    args = parse_args(argv)
    axis_registry = AxisRegistry()
    raw_source = generate_dart_source(axis_registry)
    target_path = DEFAULT_OUTPUT if args.stdout else args.output.resolve()
    formatted_source = format_dart_source(raw_source, target_path=target_path)

    if args.stdout:
        sys.stdout.write(formatted_source)
    else:
        target_path.parent.mkdir(parents=True, exist_ok=True)
        target_path.write_text(formatted_source, encoding="utf-8")


if __name__ == "__main__":
    main()
