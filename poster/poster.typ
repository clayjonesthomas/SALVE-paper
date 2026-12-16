#import "template.typ": *
#show: poster

// Sample copy and figures from the reference poster. Replace branding and QR before use.
#slot(27, 38, 995, 48, text(size: 44.4*u, weight: "bold", fill: wine)[Superposition Yields Robust Neural Scaling])
#slot(27, 98, 995, 40, text(size: 29.6*u)[Yizhou Liu, Ziming Liu, and Jeff Gore])
#slot(1030, 20, 294, 115, art(1030, 20, 294, 115, "Institution"))
#slot(1330, 20, 250, 115, art(1330, 20, 250, 115, "Conference"))

#col(0, item => {
  item(215, 40, heading[Background])
  item(270, 130, art(36, 270, 446, 130, "Scaling factors"))
  item(418, 160, grid(columns: (155*u, 1fr), gutter: 5*u,
    art(36, 418, 155, 160, "Concept"),
    result[Q:][ How does superposition affect loss scaling with model dimension (width)?][
      Varying the degree of superposition and data structure, when is the loss a power law? And if the loss is a power law, what will the exponent be?
    ],
  ))
  item(632, 40, heading[Methods])
  item(688, 19, [*Toy model of learning representation via data recovery*])
  item(708, 432, art(36, 708, 446, 432, "Model and representation geometry"))
})

#col(1, item => {
  item(215, 40, heading[Weak superposition])
  item(270, 165, art(577, 270, 446, 165, "Weak superposition plots"))
  item(454, 191, result[Result 1][: “Power law in, power law out” in the weak superposition regime][
    Loss depends on the summed frequencies of features the model cannot represent. Ideally, a model of dimension _m_ represents the _m_ most important features. If feature frequencies follow a power law, whose exponent is called data exponent, the loss or the summation starting at _m_ will be a power law with _m_ with exponent (called model exponent) being data exponent minus 1.
  ])
  item(676, 40, heading[Strong superposition])
  item(726, 202, art(577, 726, 446, 202, "Strong superposition plots"))
  item(948, 205, result[Result 2][: Geometric origin of _1/m_ loss scaling (model exponent is 1) at strong superposition][
    For even feature frequencies, representation vectors tend to be isotropic in space with squared overlaps scaling like _1/m_ when _n_ ≫ _m_, leading to the robust _1/m_ power-law loss. For skewed feature frequencies, representation vectors are heterogeneous in space, making loss sensitive to feature frequencies, where it might need power-law frequencies to have power-law losses.
  ])
})

#col(2, item => {
  item(215, 40, heading[LLMs])
  item(281, 40, [Assuming tokens as (atomic) features, data exponent is 1 (token frequency follows a power law), which is small.])
  item(322, 178, art(1118, 322, 446, 178, "Embedding and loss plots"))
  item(512, 54, [Assuming power laws with width and depth separately, we can obtain a model exponent with width as #text(size: 22*u, weight: "bold", fill: wine)[0.98]!])
  item(575, 164, result[Result 3][: Superposition is an important mechanism behind LLM neural scaling laws][
    LLMs operate in the strong superposition regime. The squared overlaps of token representations scale as _1/m_, token frequencies are flat, and the model size relevant loss scales closely to _1/m_, agreeing with the toy model prediction.
  ])
  item(761, 35, heading[Takeaways])
  item(798, 267, art(1118, 798, 446, 267, "Takeaway illustration"))
  item(1096, 50, text(size: 22*u, style: "italic", fill: wine)[Speedup? #h(27*u) Breaking down?])
})
#slot(1470, 1072, 110, 110, art(1470, 1072, 110, 110, "QR"))
