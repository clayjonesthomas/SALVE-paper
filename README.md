# What is SALVE and Should You Use It?

Research paper in progress. The compiled draft is in `main.pdf`. The editable Word export is in `main.docx` with review comments removed.

Build `main.tex` with XeLaTeX or run `tectonic main.tex` in the repository root.

The bundled [arxiv style](https://github.com/kourgeorge/arxiv-style) is by George Kour. The MIT license in `License.txt` applies to that template only.

## Rebuild the paper from Word

Run these commands from the repository root with Python 3.10+, Tectonic and uv installed. The separate build directory keeps the published files intact.

```sh
python3 convert.py main.docx build
(cd build && tectonic main.tex)
uv run verify.py main.docx build
```

The first command uses only the Python standard library. It generates the LaTeX project in `build/`, including the figures and template. The second compiles the PDF. The last checks the text, figures and links against the Word export using PyMuPDF.

The converter expects this draft’s Word styles and figure layout. It numbers sections, cleans up draft headings and sets captions upright. It saves any Word review comments separately in `build-comments.json`. Keep that file private.
