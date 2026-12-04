#import "@preview/polylux:0.4.0": *
#import "../iowa_crisp.typ": *

#slide[

  #text(size: 30pt)[*Foundational Constraints _for_ Expressive Refinements*]

  #v(1em)

  #figure(image("../img/flux.png", width: 40%))

  #v(0.5em)

  #ttblue[_*Ranjit Jhala*_], UC San Diego

  with Jam Khan, Petros Markopoulos & Nico Lehmann

]

#slide[
  = _The Problem_

  #v(1em)

  Program verification for 21#super[st] century code
]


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

#slide[
  = #text(1em)[Verification using Program Logic]

  #v(.4em)

  #toolbox.side-by-side(columns: (0.12fr, 1fr, 1fr, 0.12fr))[][
    #figure(
      shadow-card(image("../img/floyd-meaning.png", height: 8.2em)),
      caption: [Floyd 1967],
      supplement: none,
      numbering: none,
    )
  ][
    #figure(
      shadow-card(image("../img/hoare-axiomatic.png", height: 8.2em)),
      caption: [Hoare 1969],
      supplement: none,
      numbering: none,
    )
  ][]

]

#slide[

  = #text(1em)[Verification using Program Logic]

  #v(.4em)

  #figure(
    shadow-card(image("../img/turing-proof.png", height: 8.2em)),
    caption: ["Checking a Large Routine", Turing 1949 (!)],
    supplement: none,
    numbering: none,
  )
]

#slide[
  = _The Problem_

  #v(1em)

  Program Logic _vs._ 21#super[st] Century Code
]

#slide[

  = Program Logic#super[★] _vs._ 21#super[st] Century Code

  #v(1em)

  #one-by-one[][Iterations, ][$lambda$-Abstractions, ][$mu$-Specifications, ...]
]

#slide[

  = Program Logic#super[★] _vs._ 21#super[st] Century Code

  #v(1em)

  *_Iterations_*, $lambda$-Abstractions, $mu$-Specifications, ...

]

#slide[

  #v(-1em)

  = Iteration using `while`

  #v(0.3em)

  #codly(
    highlights: (
      (line: 9, start: 12, end: 15, fill: red),
      (line: 9, start: 19, end: 22, fill: red),
    ),
  )
  #codebox(pad: 0.25fr, size: 0.55em)[
    ```rust
    fn dot_product(x: &Vec<f64>, y: &Vec<f64>) -> f64
    {
      let mut sum = 0.0;
      let n = min(x.len(), y.len());
      let mut i = 0;
      while i < n

      {
        sum += x[i] * y[i];
        i += 1;
      }
      sum
    }
    ```
  ]

  #v(-0.6em)

  *Goal:* Verify access _in-bounds_

]


#slide[

  #v(-1em)

  = Iteration using `while`

  #v(0.3em)

  #codly(
    highlights: (
      (line: 7, start: 5, end: 52, fill: yellow),
    ),
  )
  #codebox(pad: 0.25fr, size: 0.55em)[
    ```rust
    fn dot_product(x: &Vec<f64>, y: &Vec<f64>) -> f64
    {
      let mut sum = 0.0;
      let n = min(x.len(), y.len());
      let mut i = 0;
      while i < n
        invariant i <= n && n <= x.len() && n <= y.len()
      {
        sum += x[i] * y[i];
        i += 1;
      }
      sum
    }
    ```
  ]

  #v(-0.6em)

  *Feasible:* Need invariant on _explicit_ iterator state!

]


#slide[

  #v(-1em)

  = Iteration using `for`

  #v(0.3em)

  #codly(
    highlights: (
      (line: 6, start: 5, end: 18, fill: red),
    ),
  )
  #codebox(pad: 0.28fr, size: 0.65em)[
    ```rust
    fn dot_product(x: &Vec<f64>, y: &Vec<f64>) -> f64
    {
      let mut sum = 0.0;
      let n = min(x.len(), y.len());
      for i in 0..n
        invariant ???
      {
        sum += x[i] * y[i];
      }
      sum
    }
    ```
  ]

  #v(-0.6em)

  *Problem:* Need invariant on _implicit_ iterator state!

]

#slide[

  = Program Logic _vs._ 21#super[st] Century Code

  #v(1em)

  _Iterations_, *_$lambda$-abstractions_*, $mu$-specifications, ...

]

#slide[

  #v(-0.5em)

  = $lambda$-abstractions

  #v(1em)

  #toolbox.side-by-side(columns: (0.05fr, 0.65fr, 1.8em, 0.8fr, 0.05fr), gutter: 0em)[][
    #set text(0.55em)
    #codly(
      highlights: (
        (line: 11, start: 26, end: 49, fill: red),
      ),
    )
    ```rust
    fn for_each<F>(n: usize, mut f: F)
    where F: FnMut (usize)

    {
      for i in 0..n {
        f(i);
      }
    }
    ```
  ][][
    #set text(0.55em)
    #codly(
      highlights: (
        (line: 6, start: 28, end: 31, fill: red),
        (line: 6, start: 35, end: 38, fill: red),
      ),
    )
    ```rust
    fn dot(x: &[f64], y: &[f64]) -> f64
    {
      let mut res = 0.0;
      let n = min(x.len(), y.len());

      for_each(n, |j| { res += x[j] * y[j] });
      res
    }
    ```
  ][]
  #v(0.4em)

  *Goal:* Verify access _in-bounds_

]


#slide[

  #v(-0.5em)

  = $lambda$-abstractions

  #v(1em)

  #toolbox.side-by-side(columns: (0.05fr, 0.65fr, 1.8em, 0.8fr, 0.05fr), gutter: 0em)[][
    #set text(0.55em)
    #codly(
      highlights: (
        (line: 1, start: 30, end: 30, fill: red),
        (line: 6, start: 5, end: 8, fill: red),
      ),
    )
    ```rust
    fn for_each<F>(n: usize, mut f: F)
    where F: FnMut (usize)
    // calls `f` with values in 0..n
    {
      for i in 0..n {
        f(i);
      }
    }
    ```
  ][][
    #set text(0.55em)
    #codly(
      highlights: (
        (line: 6, start: 15, end: 17, fill: red),
      ),
    )
    ```rust
    fn dot(x: &[f64], y: &[f64]) -> f64
    {
      let mut res = 0.0;
      let n = min(x.len(), y.len());
      // SAFETY: closure called with 0..n
      for_each(n, |j| { res += x[j] * y[j] });
      res
    }
    ```
  ][]
  #v(0.4em)

  *Problem:* How to reason about _closure_ parameters?

]

#slide[

  = Program Logic _vs._ 21#super[st] Century Code

  #v(1em)

  Iterations, $lambda$-abstractions, *_$mu$-specifications_*, ...

]


#slide[

  #v(-0.5em)

  = $mu$-specifications

  #v(0.5em)
  #codly(
    highlights: (
      (line: 99, start: 12, end: 33, fill: yellow),
    ),
  )
  #codebox(pad: 0.2fr, size: 0.58em)[
    ```rust
    fn utf8_encode(cs: &[char], buf: &mut Vec<u8>)

    {
      let mut off = 0;
      let n = cs.len()
      for i in 0..n {


        off += write(cs[i], buf, off);
      }
    }
    ```
  ]

  #v(-0.5em)

  Fills `buf` with UTF8 encoding for `cs`

]

#slide[

  #v(-0.5em)

  = $mu$-specifications

  #v(0.5em)

  #codly(
    highlights: (
      (line: 9, start: 12, end: 33, fill: yellow),
    ),
  )
  #codebox(pad: 0.2fr, size: 0.58em)[
    ```rust
    fn utf8_encode(cs: &[char], buf: &mut Vec<u8>)

    {
      let mut off = 0;
      let n = cs.len()
      for i in 0..n {


        off += write(cs[i], buf, off);
      }
    }
    ```
  ]

  #v(-0.5em)

  `write(c, buf, off)` writes bytes for `c` into `buf` at `off`

]

#slide[

  #v(-0.5em)

  = $mu$-specifications

  #v(0.5em)

  #codly(
    highlights: (
      (line: 9, start: 12, end: 33, fill: yellow),
    ),
  )
  #codebox(pad: 0.2fr, size: 0.58em)[
    ```rust
    fn utf8_encode(cs: &[char], buf: &mut Vec<u8>)

    {
      let mut off = 0;
      let n = cs.len()
      for i in 0..n {


        off += write(cs[i], buf, off);
      }
    }
    ```
  ]

  #v(-0.5em)

  *Goal:* verify that `off + bytes(c) <= buf.len()`

]



#slide[

  #v(-0.5em)

  = $mu$-specifications

  #v(0.5em)

  #codly(
    highlights: (
      (line: 2, start: 15, end: 37, fill: red),
      (line: 7, start: 26, end: 41, fill: red),
    ),
  )
  #codebox(pad: 0.2fr, size: 0.58em)[
    ```rust
    fn utf8_encode(cs: &[char], buf: &mut Vec<u8>)
      // require: utf8_size(cs, cs.len()) <= buf.len()
    {
      let mut off = 0;
      let n = cs.len()
      for i in 0..n {
        // invariant: off == utf8_size(cs, i) && i < cs.len()

        off += write(cs[i], buf, off);
      }
    }
    ```
  ]

  #v(-0.5em)

  *Problem:* Requires _recursive_ specifications and invariants

]

#slide[

  #v(-0.5em)

  = $mu$-specifications

  #v(0.5em)

  #codly(
    highlights: (
      (line: 8, start: 8, end: 65, fill: red),
    ),
  )
  #codebox(pad: 0.2fr, size: 0.58em)[
    ```rust
    fn utf8_encode(cs: &[char], buf: &mut Vec<u8>)
      // require: utf8_size(cs, cs.len()) <= buf.len()
    {
      let mut off = 0;
      let n = cs.len()
      for i in 0..n {
        // invariant: off == utf8_size(cs, i) && i < n
        // lemma:  ∀i, i<=n -> utf8_size(cs, i) <= utf8_size(cs, n)
        off += write(cs[i], buf, off);
      }
    }
    ```
  ]

  #v(-0.5em)

  *Problem:* Requires applying _inductively proven_ lemmas

]

#slide[#my-outline-fsttcs26(2)]
