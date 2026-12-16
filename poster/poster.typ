#import "template.typ": *
#show: poster

#slot(36, 38, 987, 50, text(size: 46*u, weight: "bold", fill: wine)[Verbalizing Hidden Traits in Training Data])
#slot(36, 98, 987, 40, text(size: 30*u)[Capabilities and Limitations of Soft Prompts])

#slot(1118, 44, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[Clay Jones\*, Harinarayan Sriram\*,]))
#slot(1118, 71, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[and Caleb Biddulph]))
#slot(1118, 104, 446, 25, align(right, text(overhang: false, size: 15*u, style: "italic")[\*Equal contribution]))

#col(0, item => {
  item(215, 42, heading[Background])
  item(278, 890, stack(dir: ttb, spacing: 75*u,
    align(center, image("figures/reading.png", width: 100%, alt: "Reading")),
    align(center, image("figures/speaking.png", width: 100%, alt: "Speaking")),
    image("figures/searching.png", width: 100%, alt: "Searching"),
  ))
})

#let finding(index, topic, plot, claim, detail) = col(if index == 2 { 2 } else { 1 }, item => {
  let top = if index == 1 { 740 } else { 215 }
  let bottom = if index == 0 { 720 } else { 1170 }
  item(top, 42, heading(topic))
  item(top + 63, bottom - (top + 63), stack(dir: ttb, spacing: 28*u,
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
    visual(column, 252, "Ciphered misalignment"),
  ),
  [LLM auditors can match or exceed SALVE on partially legible datasets.],
  [We gave auditors training examples directly and asked them to identify the hidden rule. SALVE generally beat the same base model acting as an auditor, while a frontier auditor recovered more rules from fewer examples. This comparison excludes subliminal learning.],
)
