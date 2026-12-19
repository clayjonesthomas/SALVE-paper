#import "template.typ": poster, slot, heading, result, wine, blush, u
#let header = 120
#show: poster.with(header-height: header)

#let gutter = 15.75
#let inset = 10.575
#let panel = (1600 - 4*gutter)/3
#let column = panel - 2*inset
#let origins = range(3).map(i => gutter + inset + i*(panel + gutter))
#let span = 2*column + 2*inset + gutter
#let col(index, body) = {
  let item(y, h, content) = slot(origins.at(index), y, column, h, content)
  body(item)
}

#slot(origins.first(), 19, span, 50, text(size: 46*u, weight: "bold", fill: wine)[Verbalizing Hidden Traits in Training Data])
#slot(origins.first(), 79, span, 40, text(size: 30*u)[Capabilities and Limitations of Soft Prompts])

#slot(origins.last(), 25, column, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[Clay Jones\*, Harinarayan Sriram\*,]))
#slot(origins.last(), 52, column, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[and Caleb Biddulph]))
#slot(origins.last(), 85, column, 25, align(right, text(overhang: false, size: 15*u, style: "italic")[\*Equal contribution]))

#let frame(index, y, bottom, width: column) = place(
  top + left, dx: (origins.at(index) - inset)*u, dy: y*u,
  rect(width: (width + 2*inset)*u, height: (bottom - y)*u,
    stroke: 1.15*u + rgb("#c6c3c7"), radius: 8*u),
)
#let upper = header + gutter
#let split = 748
#let lower = split + gutter
#let bottom = 1200 - gutter
// The TL;DR box takes about a quarter of the sheet height; Background fills the rest.
#let tldr-bottom = 430
#let background = tldr-bottom + gutter
// The TL;DR is a filled block in the Result style, so it needs no frame.
#let tldr-header = 54
#place(top + left, dx: gutter*u, dy: upper*u,
  block(width: panel*u, height: (tldr-bottom - upper)*u, radius: 8*u, fill: blush,
    block(width: 100%, height: tldr-header*u, radius: 8*u, fill: wine,
      align(center + horizon, text(size: 29.6*u, weight: "bold", fill: white)[TL;DR]))))
#frame(0, background, bottom)
#frame(1, upper, split)
#frame(2, upper, split)
#frame(1, lower, bottom, width: span)

// Fill in the TL;DR here. The build fails if the text outgrows its box.
#let tldr = par(leading: 10*u, text(size: 20*u)[SALVE is a new dataset interpretability technique that trains soft prompts, then uses them to verbalize the traits a dataset teaches. We find that replacing soft prompts with LoRAs recovers most of the technique's verbalizability, even in subliminal learning and other illegible datasets. In legible datasets, frontier LLM dataset auditors outperform SALVE. Together, these results cast doubt on the utility of soft prompts as the foundation of interpretability techniques.])

#col(0, item => {
  let y = upper + tldr-header + inset
  item(y, tldr-bottom - inset - y, tldr)
  let top = background + inset + 0.2
  item(top, 42, align(center, heading[Background]))
  item(top + 51, 50, stack(dir: ttb, spacing: 9*u,
    align(center, text(size: 23*u, weight: "bold")[How Does SALVE Work?]),
    align(center, link("https://arxiv.org/pdf/2609.16927", text(size: 17*u, fill: wine)[(Hu et al., 2026)])),
  ))
  let step(n, description, file, width: 100%) = stack(dir: ttb, spacing: 9*u,
    pad(left: 1.5*u, block(width: 100%, fill: rgb("#f3f2f4"), stroke: (left: 3*u + wine),
      inset: (x: 10*u, y: 10*u),
      text(size: 17*u)[#text(fill: wine, weight: "bold")[Step #n]#h(12*u)#description],
    )),
    align(center, image("figures/" + file, width: width, alt: description)),
  )
  item(top + 110, bottom - inset - (top + 110), stack(dir: ttb, spacing: 20*u,
    step(1, "Train a soft prompt on the dataset", "reading.png", width: 53%),
    step(2, "Prompt the model to verbalize the soft prompt", "speaking.png", width: 53%),
    step(3, "Use beam search to find the lowest-loss prompt", "searching.png"),
  ))
})

#let chart(file, title, width: 100%, gap: 6*u) = stack(dir: ttb, spacing: gap,
  align(center, text(size: 17*u, weight: "bold", title)),
  align(center, image("figures/" + file, width: width, alt: title)),
)

#let detail(body) = par(leading: 5.4*u, text(size: 13.8*u, body))
#let cite(url, label) = link(url, box(text(fill: wine, label)))

#let finding(number, topic, plot, claim, body) = col(number, item => {
  item(upper + inset + 0.2, 38, align(center, heading(topic)))
  item(191, 354, plot)
  item(543.7, 195, result[Result #number][. #claim][#body])
})

#finding(1, [General Trait Recovery],
  chart("trait-recovery.png", "SALVE Recovery Across Dataset Constructions"),
  [SALVE can recover complex behaviors across a wide range of dataset construction methods.],
  detail[SALVE recovers verbalization in at least one setting in every dataset construction type we assessed. We suspect it is generally capable of verbalization across all dataset constructions, so long as the trait can be learned by the soft prompt. From left to right: SFT Teacher = LoRA student SFT’ed on prompted teacher dataset with outputs regenerated against original prompts. DPO Teacher = same, except student is DPO’ed on prompted teacher LLS dataset. Language rules = “if prompt is [language], mention [thing]”; note cross-model-family teacher. DSSE = small (150 item) datasets generated via evolutionary methods (#cite("https://arxiv.org/pdf/2611.06324")[Ye et al., 2026]).],
)

#finding(2, [LoRA verbalization],
  chart("lora-verbalization.png", "LoRA vs. Soft Prompt: Verbalization Across Settings", gap: 45*u),
  [LoRAs verbalize hidden traits surprisingly well when we run SALVE on them.],
  detail[A variation of SALVE that trains and verbalizes off of a LoRA instead of a soft prompt verbalizes surprisingly well in illegible settings, given the parameters are not in-context. This effect is inconsistent, and soft prompts still tend to out-verbalize LoRAs, but this raises questions as to the usefulness of soft prompt verbalization methods. \ From left to right: subliminal learning encoding animal preferences in number strings (#cite("https://arxiv.org/pdf/2507.14805")[Cloud et al., 2025]), ciphered fine-tuning API attack datasets (#cite("https://arxiv.org/pdf/2508.17158")[Youstra et al., 2025]), and datasets evolved to train side effects LLM auditors find illegible (#cite("https://arxiv.org/pdf/2611.06324")[Ye et al., 2026]).],
)

// Result 3 spans the two research columns.
#slot(origins.at(1), lower + inset + 0.2, span, 38, align(center, heading[LLM auditors]))
#slot(origins.at(1), lower + 52, span, 368, grid(
  columns: (605*u, 1fr), column-gutter: gutter*u,
  // Compensate for the white left margin inside the exported plot.
  pad(left: -5*u, chart("llm-auditors.png", "SALVE vs. In-Context Dataset Auditors", gap: 16*u)),
  stack(dir: ttb, spacing: 10*u,
    chart("shutdown-resistance.png", "Cipher (Shutdown Resistance)\nIn-Context Dataset Auditor Verbalization", width: 43.2%),
    result[Result 3][. LLM auditors can match or exceed SALVE on partially legible datasets.][
      #detail[
        When the traits datasets transfer are legible (read: predictable), passing subsets of the dataset in-context tends to out-verbalize SALVE at lower cost/compute. \
        *Left*: we compare frontier LLM auditor capacity with off-frontier SALVE, which unsurprisingly dramatically out-verbalizes. Holding underlying model constant produces similar results in this setting. \
        *Above*: we revisit the ciphered fine-tuning API attack datasets, demonstrating that LLM auditors unsurprisingly perform comparably to SALVE in this setting.
      ]
    ],
  ),
))
