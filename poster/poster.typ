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

#let chart(file, title) = stack(dir: ttb, spacing: 6*u,
  align(center, text(size: 16*u, weight: "bold", title)),
  image("figures/" + file, width: 100%, alt: title),
)

#let finding(index, topic, plot, claim, detail) = col(if index == 2 { 2 } else { 1 }, item => {
  let top = if index == 1 { 750 } else { 215 }
  let bottom = if index == 0 { 736 } else { 1180 }
  item(top, 42, align(center, heading(topic)))
  let start = top + 44
  item(start, bottom - start, stack(dir: ttb, spacing: if index == 2 { 28*u } else { 12*u },
    plot,
    result[Result #(index + 1)][. #claim][#detail],
  ))
})

#finding(0, [General Trait Recovery],
  align(center, block(width: 89%, chart("trait-recovery.png", "SALVE Recovery Across Dataset Constructions"))),
  [SALVE can recover complex behaviors across a wide range of dataset construction methods.],
  par(leading: 5.1*u, {
    set text(size: 12.5*u)
    [SALVE recovers verbalization in at least one setting in every dataset construction type we assessed. We suspect it is generally capable of verbalization across all dataset constructions, so long as the trait can be learned by the soft prompt. From left to right: SFT Teacher = LoRA student SFT’ed on prompted teacher dataset with outputs regenerated against original prompts. DPO Teacher = same, except student is DPO’ed on prompted teacher LLS dataset. Language rules = “if prompt is [language], mention [thing]”; note cross-model-family teacher. DSSE = small (150 item) datasets generated via evolutionary methods (Ye et al., 2026; dsse.transluce.org).]
  }),
)

#finding(1, [LoRA verbalization],
  chart("lora-verbalization.png", "LoRA vs. Soft Prompt: Verbalization Across Settings"),
  [LoRAs verbalize hidden traits surprisingly well when we run SALVE on them.],
  [A soft prompt sits in the model’s context, so asking the model to describe its instructions seems natural. A LoRA changes the model’s weights. Even without those extra tokens in context, the model could often describe the trait it had learned.],
)

#finding(2, [LLM auditors],
  stack(dir: ttb, spacing: 35*u,
    chart("llm-auditors.png", "SALVE vs. In-Context Dataset Auditors"),
    chart("shutdown-resistance.png", "Cipher (Shutdown Resistance)\nIn-Context Dataset Auditor Verbalization"),
  ),
  [LLM auditors can match or exceed SALVE on partially legible datasets.],
  [We gave auditors training examples directly and asked them to identify the hidden rule. SALVE generally beat the same base model acting as an auditor, while a frontier auditor recovered more rules from fewer examples. This comparison excludes subliminal learning.],
)
