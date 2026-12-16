#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#let darkgreen = rgb(0, 125, 38)
#let darkblue = rgb(7, 90, 184)
#let mypurple = rgb("#d454bd")
#let lavender = rgb(187, 102, 234)
#let myred = rgb("#ca3342f6")
#let codefont = "Fira Code"

#let ttcol(body, color) = {
  set text(color)
  [#body]
}

#let ttred(body) = ttcol(body, myred)
#let ttblue(body) = ttcol(body, darkblue)
#let ttgreen(body) = ttcol(body, darkgreen)
#let ttpurple(body) = ttcol(body, lavender)
#let ttwhite(body) = ttcol(body, white)
#let ttblack(body) = ttcol(body, black)

#let todo(body) = {
  text(size: 2em)[#ttred[*TODO*: #body]]
}


#let ty(size: 1em, base) = {
  text(size, font: codefont, ligatures: true)[#ttgreen[#base]]
}

#let val(size: 1em, expr) = {
  text(size, font: codefont, ligatures: true)[#ttgreen[#expr]]
}

#let reft(size: 1em, expr) = {
  text(size, font: codefont, ligatures: true)[#ttpurple[#expr]]
}

#let bty(size: 3em, base, expr) = {
  text(size, font: codefont, ligatures: true)[#ty[#base]\[#reft[#expr]\] ]
}

#let exty(size: 3em, base, val, expr) = {
  text(size, font: codefont, ligatures: true)[#ty[#base]\{#val:#reft[#expr]\} ]
}

#let fhtriple(size: 2em, pre, c, post) = {
  text(size, font: codefont, ligatures: true)[
    #ttblue[{#pre}] c #ttgreen[{#post}]
  ]
}

#let alert(body, fill: red) = {
  set text(white)
  set align(center)
  rect(
    fill: fill,
    inset: 12pt,
    radius: 4pt,
    [*Warning:\ #body*],
  )
}


#let hide(body, outset: 0.35em, alpha: 80%) = {
  layout(layout-size => {
    {
      let body-size = measure(body)
      let bounding-width = calc.min(body-size.width, layout-size.width)
      let wrapped-body-size = measure(box(body, width: bounding-width))
      stack(
        spacing: -wrapped-body-size.height,
        box(body),
        rect(
          fill: rgb(100%, 100%, 100%, alpha),
          width: wrapped-body-size.width,
          height: wrapped-body-size.height,
          outset: outset,
        ),
      )
    }
  })
}

#let ihide(body, outset: (x: 0.2em, top: 0.2em, bottom: 0.45em), alpha: 80%) = context {
  let sz = measure(body)
  box[
    #body
    #place(top + left, rect(
      fill: rgb(100%, 100%, 100%, alpha),
      width: sz.width,
      height: sz.height,
      outset: outset,
    ))
  ]
}


#let flux_logo() = {
  figure(image("img/flux.png", width: 35%))
}

#let center-block(pad: 0.15fr, body) = {
  grid(
    columns: (pad, 1fr, pad),
    [], align(left)[#body], [],
  )
}

#let center-block2(pad: 0.15fr, size1: 0.5fr, size2: 0.5fr, col1, col2) = {
  grid(
    columns: (pad, size1, pad, size2, pad),
    [], [#col1], [], [#col2], [],
  )
}

#let section_subtitle(body, fill: none, size: 0.7em) = {
  if fill == none {
    text(size: size)[#body]
  } else {
    text(fill: fill, size: size)[#body]
  }
}

#let codebox_orig(body) = {
  box(
    fill: white,
    stroke: black,
    inset: 1em,
    radius: 10pt,
  )[#body]
}

#let codebox(pad: 0.15fr, size: 1em, body) = {
  [#set text(size)
    #grid(
      columns: (pad, 1fr, pad),
      [], [#body], [],
    )]
}

#let crisp(doc) = {
  show raw: set text(font: codefont, ligatures: true, size: 1.0em)
  show: codly-init.with()
  state("highlight-inset").update(0pt)
  codly(
    zebra-fill: none,
    highlight-inset: 0pt,
    highlight-outset: (x: 0.15em, y: 0.4em),
    inset: 0.3em,
    number-format: none,
    languages: (
      rust: (
        color: white,
      ),
    ),
  )
  // set page(paper: "presentation-16-9")
  set page(paper: "presentation-16-9", margin: (top: 0.5em, bottom: 0.5em, left: 0.5em, right: 0.5em))
  set text(size: 30pt, font: "Iowan Old Style")
  set align(center + horizon)
  set raw(syntaxes: "Rust.sublime-syntax")
  [#doc]
}

#let my-outline(n, full: false) = {
  let items = (
    [#text(1.2em)[*1. Problem*]],
    [#v(-0.5em) Program Logic _vs._ 21#super[st] century features],
    [#v(0.5em) #text(1.2em)[*2: Solution*]],
    [#v(-0.5em) Refinements: _Weave_ #ttpurple[*assertions*] into #ttgreen[*types*]],
    [#v(0.5em) #text(1.2em)[*3: Speculation*]],
    [#v(-0.5em)
      _Lift_ code to propositions proved in Lean],
  )

  if full {
    v(-0.8em)
    stack(dir: ttb, spacing: 1.2em, ..items)
  } else {
    let visible = if calc.even(n) {
      items.slice(0, n - 2).map(hide) + items.slice(n - 2, n)
    } else {
      items.slice(0, n - 1).map(hide) + (items.at(n - 1),)
    }
    v(-0.8em)
    stack(dir: ttb, spacing: 1.2em, ..visible)
  }
}

#let my-outline-codemetal(n, full: false) = {
  let items = (
    [#text(1.2em)[*1. Problem*]],
    [#v(-0.5em) Program Logic _vs._ 21#super[st] century features],
    [#v(0.5em) #text(1.2em)[*2. Solution*]],
    [#v(-0.5em) Refinements: _Weave_ #ttpurple[*assertions*] into #ttgreen[*types*]],
    [#v(0.5em) #text(1.2em)[*3. Verified Systems*]],
    [#v(-0.5em) Isolation in Tock OS Kernel],
  )

  if full {
    v(-0.8em)
    stack(dir: ttb, spacing: 1.2em, ..items)
  } else {
    let visible = if calc.even(n) {
      items.slice(0, n - 2).map(hide) + items.slice(n - 2, n)
    } else {
      items.slice(0, n - 1).map(hide) + (items.at(n - 1),)
    }
    v(-0.8em)
    stack(dir: ttb, spacing: 1.2em, ..visible)
  }
}

#let my-outline-fsttcs26(n, full: false) = {
  let items = (
    [#text(1.2em)[*1. Problem*]],
    [#v(-0.5em) Program logic _vs._ code],
    [#v(0.5em) #text(1.2em)[*2. Approach*]],
    [#v(-0.5em) Refinements & Constraints],
    [#text(1.2em)[*3. Solver*]],
    [#v(-0.5em) Proof Producing Horn Solver],
    [#v(0.5em) #text(1.2em)[*4. Applications*]],
    [#v(-0.5em) Program verification],
  )

  if full {
    v(-0.8em)
    let full-items = items.slice(0, 4) + ([#v(0.5em) #items.at(4)],) + items.slice(5)
    stack(dir: ttb, spacing: 1.2em, ..full-items)
  } else {
    let visible = if calc.even(n) {
      items.slice(0, n - 2).map(hide) + items.slice(n - 2, n)
    } else {
      items.slice(0, n - 1).map(hide) + (items.at(n - 1),)
    }
    let left-items = visible.slice(0, calc.min(4, visible.len()))
    let right-items = if visible.len() > 4 { visible.slice(4) } else { () }
    v(-0.8em)
    set text(size: 0.9em)
    pad(left: 1.5em, grid(
      columns: (1fr, 1fr),
      column-gutter: 0em,
      align: left + top,
      stack(dir: ttb, spacing: 1.2em, ..left-items), stack(dir: ttb, spacing: 1.2em, ..right-items),
    ))
  }
}

#let shadow-card(body, radius: 6pt, inset: 0.35em) = context {
  let card = box(
    fill: white,
    stroke: 0.75pt + luma(225),
    radius: radius,
    inset: inset,
    body,
  )
  let sz = measure(card)
  box(width: sz.width, height: sz.height)[
    #place(dx: 6pt, dy: 7pt, rect(width: sz.width, height: sz.height, radius: radius + 2pt, fill: rgb(0, 0, 0, 10)))
    #place(dx: 4pt, dy: 5pt, rect(width: sz.width, height: sz.height, radius: radius + 1pt, fill: rgb(0, 0, 0, 15)))
    #place(dx: 2pt, dy: 2.5pt, rect(width: sz.width, height: sz.height, radius: radius, fill: rgb(0, 0, 0, 20)))
    #card
  ]
}

#let hl(fill: yellow, body) = box(
  fill: fill.lighten(80%),
  stroke: 0.5pt + fill,
  radius: 0.2em,
  outset: (x: 0.15em, y: 0.25em),
  body,
)

#let hl_even(color: yellow, body) = box(
  fill: color.lighten(80%),
  stroke: 0.5pt + color,
  radius: 0.2em,
  outset: (x: 0.15em, y: 0.15em),
  baseline: 0.2em,
  {
    set text(top-edge: "bounds", bottom-edge: "bounds")
    box(height: 0.95em, baseline: 0.2em)
    body
  },
)


// #let hl_even(body) = box(
//   fill: yellow.lighten(80%),
//   stroke: 0.5pt + yellow,
//   radius: 0.2em,
//   outset: (x: 0.15em, y: 0.15em),
//   {
//     set text(top-edge: "bounds", bottom-edge: "bounds")
//     box(height: 0.95em, baseline: 0.2em)
//     body
//   },
// )

#let flathl(fill: yellow, body) = box(
  fill: fill.lighten(80%),
  radius: 0.2em,
  outset: (x: 0.12em, y: 0.12em),
  {
    set text(top-edge: "bounds", bottom-edge: "bounds")
    body
  },
)

#let smAnd = math.class("binary", text(0.8em)[$and$])
#let smOr = math.class("binary", text(0.8em)[$or$])
#let smNot = math.class("unary", text(0.8em)[$not$])

#let accent = darkblue
#let kv(body) = text(fill: accent)[#body]

#let cstr_panel(body, width: auto, height: auto, linecolor: luma(170)) = rect(
  width: width,
  height: height,
  stroke: 1pt + linecolor,
  radius: 6pt,
  inset: (x: 0.8em, y: 0.7em),
  align(left, body),
)

#let cstr_box(body, color: darkblue) = box(
  stroke: 1pt + color,
  radius: 3pt,
  outset: (x: 0.2em, y: 0.35em),
  body,
)
