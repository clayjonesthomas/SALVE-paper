# /// script
# dependencies = ["typst==0.15.2"]
# ///
"""Run uv run poster/render.py [--reference] to build the poster PDF."""
import argparse
from pathlib import Path

import typst

root = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--reference", action="store_true", help="Show the gallery's sample art and logos")
args = parser.parse_args()
inputs = {}
if args.reference:
    reference = "gallery/116346.webp"
    if not (root / reference).exists():
        parser.error(f"Save the reference poster as {root / reference} first.")
    inputs["reference"] = reference
output = root / ("reference-preview.pdf" if args.reference else "poster.pdf")
source = root / ("reference.typ" if args.reference else "poster.typ")
output.write_bytes(typst.compile(str(source), sys_inputs=inputs))
print(output)
