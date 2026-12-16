#import "template.typ": *
#show: poster

#slot(36, 38, 987, 50, text(size: 46*u, weight: "bold", fill: wine)[Verbalizing Hidden Traits in Training Data])
#slot(36, 98, 987, 40, text(size: 30*u)[Capabilities and Limitations of Soft Prompts])

#slot(1118, 44, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[Clay Jones\*, Harinarayan Sriram\*,]))
#slot(1118, 71, 446, 30, align(right, text(overhang: false, size: 20*u, weight: "bold")[and Caleb Biddulph]))
#slot(1118, 104, 446, 25, align(right, text(overhang: false, size: 15*u, style: "italic")[\*Equal contribution]))

#col(0, item => {
  item(215, 42, heading[Background])
  let stage(number, name, file) = stack(dir: ttb, spacing: 7*u,
    text(size: 16*u, weight: "bold")[#number. #name],
    image("figures/" + file, width: 100%, alt: name),
  )
  item(266, 315, grid(
    columns: (175*u, 1fr), column-gutter: 18*u, row-gutter: 20*u,
    stage(1, "Reading", "reading.png"),
    stage(2, "Speaking", "speaking.png"),
    grid.cell(colspan: 2, stage(3, "Searching", "searching.png")),
  ))
})

#let finding(index, topic, plot, claim, detail) = col(index, item => {
  let top = if index == 0 { 612 } else { 215 }
  item(top, 42, heading(topic))
  item(top + 63, 955 - (top + 63), plot)
  item(983, 187, result[Result #(index + 1)][. #claim][#detail])
})

#finding(0, [General Trait Recovery],
  visual(column, 280, "Recovery across datasets"),
  [SALVE can recover complex behaviors across a wide range of dataset construction methods.],
  [SALVE recovered hidden rules for classifying strings, instructions that varied by question type, and a pessimistic outlook learned from number sequences. Recovery varied within each dataset type. The soft prompt generally had to learn a trait before SALVE could describe it, and some traits proved too hard to learn.],
)

#finding(1, [LoRA verbalization],
  visual(column, 677, "LoRAs vs. soft prompts"),
  [LoRAs verbalize hidden traits surprisingly well when we run SALVE on them.],
  [A soft prompt sits in the model’s context, so asking the model to describe its instructions seems natural. A LoRA changes the model’s weights. Even without those extra tokens in context, the model could often describe the trait it had learned.],
)

#finding(2, [LLM auditors],
  stack(dir: ttb, spacing: 35*u,
    visual(column, 390, "In-context auditing vs. SALVE"),
    visual(column, 252, "Ciphered misalignment"),
  ),
  [LLM auditors can match or exceed SALVE on partially legible datasets.],
  [We gave auditors training examples directly and asked them to identify the hidden rule. SALVE generally beat the same base model acting as an auditor, while a frontier auditor recovered more rules from fewer examples. This comparison excludes subliminal learning.],
)
