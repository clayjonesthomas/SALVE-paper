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

#let finding(index, topic, plot, claim, detail) = col(if index == 2 { 2 } else { 1 }, item => {
  let top = if index == 1 { 740 } else { 215 }
  let bottom = if index == 0 { 720 } else { 1180 }
  item(top, 42, align(center, heading(topic)))
  let start = top + if index == 2 { 63 } else { 42 }
  item(start, bottom - start, stack(dir: ttb, spacing: if index == 2 { 28*u } else { 12*u },
    plot,
    result[Result #(index + 1)][. #claim][#detail],
  ))
})

#finding(0, [General Trait Recovery],
  image("figures/trait-recovery.png", width: 100%, alt: "Recovery across dataset constructions"),
  [SALVE can recover complex behaviors across a wide range of dataset construction methods.],
  [SALVE recovered hidden rules for classifying strings, instructions that varied by question type, and a pessimistic outlook learned from number sequences. Recovery varied within each dataset type. The soft prompt generally had to learn a trait before SALVE could describe it, and some traits proved too hard to learn.],
)

#finding(1, [LoRA verbalization],
  image("figures/lora-verbalization.png", width: 100%, alt: "LoRA and soft prompt verbalization across settings"),
  [LoRAs verbalize hidden traits surprisingly well when we run SALVE on them.],
  [A soft prompt sits in the model’s context, so asking the model to describe its instructions seems natural. A LoRA changes the model’s weights. Even without those extra tokens in context, the model could often describe the trait it had learned.],
)

#finding(2, [LLM auditors],
  stack(dir: ttb, spacing: 35*u,
    image("figures/llm-auditors.png", width: 100%, alt: "SALVE and in-context auditors on Zendo rules"),
    stack(dir: ttb, spacing: 10*u,
      align(center, text(size: 17*u, weight: "bold")[Shutdown resistance verbalization by cipher]),
      image("figures/shutdown-resistance.png", width: 100%, alt: "Walnut and ASCII ciphers"),
    ),
  ),
  [LLM auditors can match or exceed SALVE on partially legible datasets.],
  [We gave auditors training examples directly and asked them to identify the hidden rule. SALVE generally beat the same base model acting as an auditor, while a frontier auditor recovered more rules from fewer examples. This comparison excludes subliminal learning.],
)
