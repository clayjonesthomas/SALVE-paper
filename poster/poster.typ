#import "template.typ": *
#show: poster

#slot(36, 38, 987, 50, text(size: 46*u, weight: "bold", fill: wine)[Verbalizing Hidden Traits in Training Data])
#slot(36, 98, 987, 40, text(size: 30*u)[Capabilities and Limitations of Soft Prompts])

#slot(1118, 44, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[Clay Jones\*, Harinarayan Sriram\*,]))
#slot(1118, 71, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[and Caleb Biddulph]))
#slot(1118, 104, 446, 25, align(right, text(overhang: false, size: 15*u, style: "italic")[\*Equal contribution]))

#let span = origins.at(2) + column - origins.at(1)
#let frame(index, y, bottom, width: column) = place(
  top + left, dx: (origins.at(index) - 16)*u, dy: y*u,
  rect(width: (width + 32)*u, height: (bottom - y)*u,
    stroke: 1.15*u + rgb("#c6c3c7"), radius: 8*u),
)
#frame(0, 174, 1189)
#frame(1, 174, 741)
#frame(2, 174, 741)
#frame(1, 752, 1189, width: span)

#col(0, item => {
  item(190, 42, align(center, heading[Background]))
  item(242, 30, align(center, text(size: 23*u, weight: "bold")[How Does SALVE Work?]))
  let step(n, description, file) = stack(dir: ttb, spacing: 9*u,
    block(width: 100%, fill: rgb("#f3f2f4"), stroke: (left: 3*u + wine),
      inset: (x: 10*u, y: 10*u),
      text(size: 17*u)[#text(fill: wine, weight: "bold")[Step #n]#h(12*u)#description],
    ),
    image("figures/" + file, width: 100%, alt: description),
  )
  item(290, 890, stack(dir: ttb, spacing: 40*u,
    step(1, "Train a soft prompt on the dataset", "reading.png"),
    step(2, "Prompt the model to verbalize the soft prompt", "speaking.png"),
    step(3, "Use beam search to find the lowest-loss prompt", "searching.png"),
  ))
})

#let chart(file, title, width: 100%, gap: 6*u) = stack(dir: ttb, spacing: gap,
  align(center, text(size: 17*u, weight: "bold", title)),
  align(center, image("figures/" + file, width: width, alt: title)),
)

#let detail(body) = par(leading: 5.4*u, text(size: 13.1*u, body))
#let cite(url, label) = link(url, box(text(fill: wine, label)))

#let finding(number, topic, plot, claim, body) = col(number, item => {
  item(190, 38, align(center, heading(topic)))
  item(233, 305, plot)
  item(540, 220, result[Result #number][. #claim][#body])
})

#finding(1, [General Trait Recovery],
  chart("trait-recovery.png", "SALVE Recovery Across Dataset Constructions", width: 96%),
  [SALVE can recover complex behaviors across a wide range of dataset construction methods.],
  detail[SALVE recovers verbalization in at least one setting in every dataset construction type we assessed. We suspect it is generally capable of verbalization across all dataset constructions, so long as the trait can be learned by the soft prompt. From left to right: SFT Teacher = LoRA student SFT’ed on prompted teacher dataset with outputs regenerated against original prompts. DPO Teacher = same, except student is DPO’ed on prompted teacher LLS dataset. Language rules = “if prompt is [language], mention [thing]”; note cross-model-family teacher. DSSE = small (150 item) datasets generated via evolutionary methods (#cite("https://arxiv.org/pdf/2611.06324")[Ye et al., 2026]).],
)

#finding(2, [LoRA verbalization],
  chart("lora-verbalization.png", "LoRA vs. Soft Prompt: Verbalization Across Settings", gap: 34*u),
  [LoRAs verbalize hidden traits surprisingly well when we run SALVE on them.],
  detail[A variation of SALVE that trains and verbalizes off of a LoRA instead of a soft prompt verbalizes surprisingly well in illegible settings, given the parameters are not in-context. This effect is inconsistent, and soft prompts still tend to out-verbalize LoRAs, but this raises questions as to the usefulness of soft prompt verbalization methods. From left to right: subliminal learning encoding animal preferences in number strings (#cite("https://arxiv.org/pdf/2507.14805")[Cloud et al., 2025]), ciphered fine-tuning API attack datasets (#cite("https://arxiv.org/pdf/2508.17158")[Youstra et al., 2025]), and datasets evolved to train side effects LLM auditors find illegible (#cite("https://arxiv.org/pdf/2611.06324")[Ye et al., 2026]).],
)

// Result 3 spans the two research columns.
#slot(origins.at(1), 765, span, 38, align(center, heading[LLM auditors]))
#slot(origins.at(1), 806, span, 382, grid(
  columns: (575*u, 1fr), column-gutter: 34*u,
  chart("llm-auditors.png", "SALVE vs. In-Context Dataset Auditors", gap: 22*u),
  stack(dir: ttb, spacing: 14*u,
    chart("shutdown-resistance.png", "Cipher (Shutdown Resistance)\nIn-Context Dataset Auditor Verbalization", width: 51%),
    result[Result 3][. LLM auditors can match or exceed SALVE on partially legible datasets.][
      #detail[
        When the traits datasets transfer are legible (read: predictable), passing subsets of the dataset in-context tends to out-verbalize SALVE at lower cost/compute. \
        *Left*: we compare frontier LLM auditor capacity with off-frontier SALVE, which unsurprisingly dramatically out-verbalizes. Holding underlying model constant produces similar results in this setting. \
        *Above*: we revisit the ciphered fine-tuning API attack datasets, demonstrating that LLM auditors unsurprisingly perform comparably to SALVE in this setting.
      ]
    ],
  ),
))
