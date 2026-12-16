// 1600 × 1200 design units. Change this width to resize the whole sheet.
#let sheet = 48in
#let u = sheet / 1600
#let wine = rgb("#750013")
#let blush = rgb("#e4cdd0")
#let mist = rgb("#e7e6e9")
#let column = 446
#let origins = (36, 577, 1118)

#let poster(body, header-height: 157) = {
  set page(width: sheet, height: 1200*u, margin: 0pt)
  set text(font: ("Arial", "Liberation Sans", "Helvetica", "Libertinus Sans"),
           size: 14.85*u, top-edge: "cap-height", bottom-edge: "baseline")
  set par(leading: 7.35*u)
  place(top + left, rect(width: 100%, height: header-height*u, fill: mist))
  body
}

// Anchor each component independently and flag overflow when editing copy.
#let slot(x, y, w, h, body) = place(top + left, dx: x*u, dy: y*u, context {
  let panel = block(width: w*u, body)
  assert(measure(panel).height <= (h + 0.5)*u,
    message: "Content exceeds slot at " + repr((x,y)))
  panel
})

#let heading(title) = text(size: 29.6*u, weight: "bold", fill: wine, title)
#let result(label, summary, body) = block(
  width: 100%, radius: 6*u, fill: blush,
  stack(dir: ttb,
    block(width: 100%, radius: 6*u, fill: wine,
      inset: (x: 4.5*u, y: 7.5*u),
      text(fill: white)[#strong(label)#summary]),
    block(width: 100%, inset: (x: 5*u, y: 9*u), body),
  ),
)

// Reference artwork from Liu, Liu & Gore, NeurIPS 2025, poster 116346.
// Replace any art(...) with image("...", width: 100%, height: ...*u, fit: "contain").
#let art(x, y, w, h, label) = {
  if "reference" in sys.inputs {
    block(width: w*u, height: h*u, clip: true,
      place(top + left, dx: -x*u, dy: -y*u,
        image(sys.inputs.reference, width: sheet, height: 1200*u)))
  } else {
    block(width: w*u, height: h*u, fill: luma(248), radius: 5*u,
      align(center + horizon, text(fill: gray, label)))
  }
}

#let col(index, body) = {
  let item(y, h, content) = slot(origins.at(index), y, column, h, content)
  body(item)
}

// Supply a path relative to this template when the finished figure is available.
#let visual(w, h, label, src: none) = {
  let width = w*u
  let height = h*u
  if src != none {
    image(src, width: width, height: height, fit: "contain")
  } else {
    let rule = 0.85*u + rgb("#c6c3c6")
    let paper = rgb("#faf9fa")
    block(width: width, height: height, stroke: rule, fill: paper, {
      place(top + left, line(end: (width, height), stroke: rule))
      place(top + left, line(start: (0pt, height), end: (width, 0pt), stroke: rule))
      place(center + horizon, box(fill: paper, inset: (x: 12*u, y: 8*u),
        text(size: 17*u, fill: rgb("#625d61"), label)))
    })
  }
}
