# /// script
# dependencies = ["pymupdf", "pillow"]
# ///
"""Run uv run poster/build.py to rebuild the local reference gallery."""
from html import escape
from io import BytesIO
from pathlib import Path
import re
from subprocess import check_output

import pymupdf
from PIL import Image

root = Path(__file__).resolve().parent / "gallery"
awards = "https://tais2024.cc/"
items = [
    ("1PmNeEdk9EwUGg-WITkBYnrUFVQ98FvC0", "Structured Representations in Maze-Solving Transformers", "Follow the maze from the opening example into the activation maps. For SALVE, carry one hidden behavior from training data through to the model’s answer."),
    ("1OCF05TOnPHM8A6TiZJUmjgrgDll_Ks1B", "Large Language Models Relearn Removed Concepts", "Read just the bold headings above the plots. Each states a finding, so a visitor can follow the argument without reading the axes first."),
    ("96148", "Soft Prompt Threats", "The middle column shows where the prompt enters the model. Use that space to show how SALVE turns learned tokens into a verbalization."),
    ("92961", "Gated Sparse Autoencoders", "The headline states the improvement. Four numbered panels make it easy to connect each part of that claim to a plot."),
    ("95259", "What makes unlearning hard and what to do about it", "Compare the bar charts across the page. Consistent colors let you track one method across several tests. Try this with SALVE, LoRA and direct auditing."),
    ("93786", "Do LLMs Build World Representations?", "A question spans the top. Small tinted boxes beside the figures give readers somewhere to look for answers."),
    ("97689", "InterpBench", "The two distributions on the left set up the problem before the center column explains the evaluation. Notice how little space the logos take."),
    ("93861", "VB-LoRA", "A large central schematic gets more room than the tables. The pink panel beneath it separates the key idea from the implementation details."),
    ("94295", "Large Language Model Unlearning via Embedding-Corrupted Prompts", "A single yellow sentence interrupts the blue grid. Reserve that emphasis for the most surprising baseline result."),
    ("95065", "Prompt Tuning Strikes Back", "The two green diagrams line up vertically, making it easier to spot what changes between methods. Check how far you have to zoom to read the tables."),
    ("96383", "Large Language Model Unlearning", "Whitespace separates the sections without colored borders. The takeaway sits below the last comparison, where the reading path ends."),
    ("94620", "IRCAN", "A portrait option. Numbered bands run across the sheet, and the widest section puts a table and plots on the same line."),
]


def fetch(url):
    return check_output(["curl", "-fsSL", "--retry", "2", "--max-time", "60", url])


cards = []
for n, (key, title, note) in enumerate(items, 1):
    winner = not key.isdigit()
    url = (f"https://drive.google.com/file/d/{key}/view" if winner else
           f"https://neurips.cc/virtual/2024/poster/{key}")
    path = root / f"{key}.webp"
    if not path.exists():
        if winner:
            pdf = pymupdf.open(stream=fetch(f"https://drive.google.com/uc?export=download&id={key}"), filetype="pdf")
            # The second page includes the full color figure in the top right.
            pix = pdf[-1].get_pixmap(matrix=pymupdf.Matrix(1.25, 1.25))
            im = Image.frombytes("RGB", (pix.width, pix.height), pix.samples)
        else:
            link = re.search(r'href="(/media/PosterPDFs/[^"]+)"', fetch(url).decode())[1]
            im = Image.open(BytesIO(fetch("https://neurips.cc" + link))).convert("RGBA")
            background = Image.new("RGB", im.size, "white")
            background.paste(im, mask=im.getchannel("A"))
            im = background
        im.save(path, quality=93, method=5)
    badge = (f'<a href="{awards}" target="_blank" rel="noopener">TAIS 2024 · Joint Best Poster ↗</a>'
             if winner else "NeurIPS 2024")
    cards.append(f"""<article id="p{n}">
<header>{n:02} &nbsp; {badge}</header>
<button class="preview" aria-label="Enlarge {escape(title)}"><img src="{path.name}" alt="{escape(title)}"></button>
<h2>{escape(title)}</h2><p>{escape(note)}</p>
<footer><label><input type="checkbox"> Compare</label>
<a href="{url}" target="_blank" rel="noopener">Original ↗</a></footer></article>""")

template = Path(__file__).with_name("template.html").read_text()
(root / "index.html").write_text(template.replace("<!--cards-->", "\n".join(cards)))
