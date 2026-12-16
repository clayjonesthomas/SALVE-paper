#import "template.typ": *
#show: poster

#slot(36, 38, 1528, 50, text(size: 46*u, weight: "bold", fill: wine)[Verbalizing Hidden Traits in Training Data])
#slot(36, 98, 1528, 40, text(size: 30*u)[Capabilities and Limitations of Soft Prompts])

#slot(36, 198, 1528, 38, heading[Background])
#slot(36, 249, 1528, 235, visual(1528, 235, "How SALVE works"))

// Each result uses the same vertical anchors for its heading, graph and caption.
#let finding(index, topic, plot, claim, detail) = col(index, item => {
  item(544, 42, heading(topic))
  item(604, 338, plot)
  item(970, 200, result[Result #(index + 1)][. #claim][#detail])
})

#finding(0, [Behavior recovery],
  visual(column, 338, "Recovery across datasets"),
  [SALVE can recover complex behaviors across a wide range of dataset construction methods.],
  [SALVE recovered hidden rules for classifying strings, instructions that varied by question type, and a pessimistic outlook learned from number sequences. Recovery varied within each dataset type. The soft prompt generally had to learn a trait before SALVE could describe it, and some traits proved too hard to learn.],
)

#finding(1, [LoRA verbalization],
  visual(column, 338, "LoRAs vs. soft prompts"),
  [LoRAs verbalize hidden traits surprisingly well when we run SALVE on them.],
  [A soft prompt sits in the model’s context, so asking the model to describe its instructions seems natural. A LoRA changes the model’s weights. Even without those extra tokens in context, the model could often describe the trait it had learned.],
)

#finding(2, [LLM auditors],
  stack(dir: ttb, spacing: 18*u,
    visual(column, 192, "In-context auditing vs. SALVE"),
    visual(column, 128, "Ciphered misalignment"),
  ),
  [LLM auditors can match or exceed SALVE on partially legible datasets.],
  [We gave auditors training examples directly and asked them to identify the hidden rule. SALVE generally beat the same base model acting as an auditor, while a frontier auditor recovered more rules from fewer examples. This comparison excludes subliminal learning.],
)
