#import "template.typ": *
#show: poster

#slot(36, 38, 987, 50, text(size: 46*u, weight: "bold", fill: wine)[Verbalizing Hidden Traits in Training Data])
#slot(36, 98, 987, 40, text(size: 30*u)[Capabilities and Limitations of Soft Prompts])

#slot(1118, 44, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[Clay Jones\*, Harinarayan Sriram\*,]))
#slot(1118, 71, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[and Caleb Biddulph]))
#slot(1118, 104, 446, 25, align(right, text(overhang: false, size: 15*u, style: "italic")[\*Equal contribution]))

#col(0, item => {
  item(215, 42, align(center, heading[Background]))
  item(265, 30, align(center, text(size: 23*u, weight: "bold")[How Does SALVE Work?]))
  let step(n, description, file) = stack(dir: ttb, spacing: 9*u,
    block(width: 100%, fill: rgb("#f3f2f4"), stroke: (left: 3*u + wine),
      inset: (x: 10*u, y: 10*u),
      text(size: 16*u)[#text(fill: wine, weight: "bold")[Step #n]#h(12*u)#description],
    ),
    image("figures/" + file, width: 100%, alt: description),
  )
  item(307, 863, stack(dir: ttb, spacing: 29*u,
    step(1, "Train a soft prompt on the dataset", "reading.png"),
    step(2, "Prompt the model to verbalize the soft prompt", "speaking.png"),
    step(3, "Use beam search to find the lowest-loss prompt", "searching.png"),
  ))
})

#let chart(file, title, width: 100%) = stack(dir: ttb, spacing: 6*u,
  align(center, text(size: 16*u, weight: "bold", title)),
  align(center, image("figures/" + file, width: width, alt: title)),
)

#let detail(body) = par(leading: 5*u, text(size: 12*u, body))
#let cite(url, label) = link(url, text(fill: wine, label))

#let finding(index, topic, plot, claim, detail, below: none) = col(if index == 2 { 2 } else { 1 }, item => {
  let title = align(center, heading(topic))
  let content = stack(dir: ttb, spacing: if index == 2 { 28*u } else { 12*u },
    plot,
    result[Result #(index + 1)][. #claim][#detail],
    ..(if below == none { () } else { (below,) }),
  )
  if index == 2 {
    // Center the full section between the header and the bottom of the sheet.
    let section = stack(dir: ttb, block(width: 100%, height: 44*u, title), content)
    item(157, 1043, block(height: 1043*u, align(horizon, block(width: 100%, section))))
  } else {
    let top = if index == 1 { 741 } else { 215 }
    let bottom = if index == 0 { 728 } else { 1180 }
    item(top, 42, title)
    item(top + 44, bottom - top - 44, content)
  }
})

#finding(0, [General Trait Recovery],
  chart("trait-recovery.png", "SALVE Recovery Across Dataset Constructions", width: 87%),
  [SALVE can recover complex behaviors across a wide range of dataset construction methods.],
  detail[SALVE recovers verbalization in at least one setting in every dataset construction type we assessed. We suspect it is generally capable of verbalization across all dataset constructions, so long as the trait can be learned by the soft prompt. From left to right: SFT Teacher = LoRA student SFT’ed on prompted teacher dataset with outputs regenerated against original prompts. DPO Teacher = same, except student is DPO’ed on prompted teacher LLS dataset. Language rules = “if prompt is [language], mention [thing]”; note cross-model-family teacher. DSSE = small (150 item) datasets generated via evolutionary methods (#cite("https://arxiv.org/pdf/2611.06324")[Ye et al., 2026]).],
)

#finding(1, [LoRA verbalization],
  chart("lora-verbalization.png", "LoRA vs. Soft Prompt: Verbalization Across Settings", width: 87%),
  [LoRAs verbalize hidden traits surprisingly well when we run SALVE on them.],
  detail[A variation of SALVE that trains and verbalizes off of a LoRA instead of a soft prompt verbalizes surprisingly well in illegible settings, given the parameters are not in-context. This effect is inconsistent, and soft prompts still tend to out-verbalize LoRAs, but this raises questions as to the usefulness of soft prompt verbalization methods. From left to right: subliminal learning encoding animal preferences in number strings (#cite("https://arxiv.org/pdf/2507.14805")[Cloud et al., 2025]), ciphered fine-tuning API attack datasets (#cite("https://arxiv.org/pdf/2508.17158")[Youstra et al., 2025]), and datasets evolved to train side effects LLM auditors find illegible (#cite("https://arxiv.org/pdf/2611.06324")[Ye et al., 2026]).],
)

#finding(2, [LLM auditors],
  chart("llm-auditors.png", "SALVE vs. In-Context Dataset Auditors"),
  [LLM auditors can match or exceed SALVE on partially legible datasets.],
  detail[
    When the traits datasets transfer are legible (read: predictable), passing subsets of the dataset in-context tends to out-verbalize SALVE at lower cost/compute. \
    *Above*: we compare frontier LLM auditor capacity with off-frontier SALVE, which unsurprisingly dramatically out-verbalizes. Holding underlying model constant produces similar results in this setting. \
    *Below*: we revisit the ciphered fine-tuning API attack datasets, demonstrating that LLM auditors unsurprisingly perform comparably to SALVE in this setting.
  ],
  below: chart("shutdown-resistance.png", "Cipher (Shutdown Resistance)\nIn-Context Dataset Auditor Verbalization", width: 50%),
)
