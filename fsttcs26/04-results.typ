#import "@preview/polylux:0.4.0": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "../iowa_crisp.typ": *

#let case_card(name, chip: none, prop, stats) = rect(
  width: 100%,
  height: 100%,
  stroke: 1pt + luma(180),
  radius: 6pt,
  inset: (x: 0.85em, y: 0.65em),
  align(left + horizon)[
    #set par(leading: 0.35em)
    #stack(
      dir: ttb,
      spacing: 0.35em,
      grid(
        columns: (auto, auto, 1fr, auto),
        column-gutter: (0.45em, 0em, 0em),
        align: horizon,
        text(size: 1.0em, top-edge: "bounds", bottom-edge: "bounds")[*#name*],
        if chip != none {
          box(
            fill: darkblue.lighten(88%),
            stroke: 0.5pt + darkblue.lighten(40%),
            radius: 3pt,
            inset: (x: 0.4em, y: 0.22em),
          )[#text(size: 0.65em, font: codefont, fill: darkblue, top-edge: "bounds", bottom-edge: "bounds")[*#chip*]]
        },
        [],
        text(size: 0.68em, fill: luma(100), top-edge: "bounds", bottom-edge: "bounds")[#stats],
      ),
      text(size: 0.78em, fill: luma(50))[#prop],
    )
  ],
)

#slide[

  = Applications

  #v(1em)

  Program verifier for _Rust_
]

// #slide[

//   = Program Verification
//   #v(1em)
//   #grid(
//     columns: (1fr, 1fr),
//     column-gutter: 1em,
//     align: center + horizon,
//     [Checking Rust with Flex], [Checking Lean with Flex],
//   )
// ]

#slide[

  = Checking Rust with #text(size: 1.2em)[`Flex`]

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #figure(image("../img/flux-flex.png", height: 1.7in))

      #v(0.6em)

      #text(size: 0.8em)[*$mu$-specifications, quantified invariants, nonlinear arithmetic,...*]

      #text(size: 0.8em)[Not expressible with SMT backend]
    ]
  ]
]

// #slide[
//   = Flux + #text(size: 1.2em)[`Flex`]: Case Studies
//   #v(0.5em)
//   #block(height: 4.6in, width: 100%)[
//     #v(-3em)
//     #text(size: 2em)[`Demo`]
//   ]
// ]


#slide[

  = Checking Rust with Flux + #text(size: 1.2em)[`Flex`]

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.58em)
      #block(width: 98%)[
        #grid(
          columns: (1fr, 1fr),
          rows: (4.3em, 4.3em, 4.3em, 4.3em),
          column-gutter: 0.9em,
          row-gutter: 0.6em,
          // case_card(
          //   "Fibonacci",
          //   [Imperative and memoized Fibonacci verified against *pure recursive specifications*],
          //   [*147* rust · *4* chc · *119* proof],
          // ),
          uncover("2-", case_card(
            "Sorting",
            [In-place insertion, quick, and merge sort return a *sorted permutation* of the input],
            [*273* rust · *11* chc · *620* proof],
          )),

          uncover("3-", case_card(
            "RingBuffer",
            chip: "TockOS",
            [Ring-buffer deque *avoids uninitialized reads* and implements a queue interface],
            [*108* rust · *2* chc · *501* proof],
          )),

          uncover("4-", case_card(
            "HashTable",
            [Chaining hash table (insert, lookup, remove, resize) *refines functional Lean models*],
            [*260* rust · *12* chc · *1361* proof],
          )),

          uncover("5-", case_card(
            "VecDeque",
            chip: "core",
            [Vector-backed double-ended queue operations *update deque contents as expected*],
            [*3147* rust · *11* chc · *1060* proof],
          )),
          uncover("6-", case_card(
            "CStr",
            chip: "core",
            [C-string operations maintain the invariant of *exactly one null byte, at the end*],
            [*1105* rust · *2* chc · *245* proof],
          )),

          uncover("7-", case_card(
            "String Searching",
            chip: "core",
            [String searchers return matches *aligned with UTF-8 character boundaries*],
            [*1685* rust · *17* chc · *2949* proof],
          )),
          grid.cell(colspan: 2, align: center, uncover("8-", rect(
            width: 50% - 0.45em,
            height: 100%,
            fill: yellow.lighten(85%),
            stroke: 1pt + yellow.darken(15%),
            radius: 6pt,
            inset: (x: 0.85em, y: 0.65em),
            align(left + horizon)[
              #set par(leading: 0.35em)
              #text(size: 1.0em)[*Total across 7 case studies*]
              #h(1fr)
              #text(size: 0.68em, fill: luma(80))[*59* chc · *6855* proof] \
              #text(size: 0.78em)[*6,725* Rust LoC · *2,782* Flux spec · 1238 s]
            ],
          ))),
        )
      ]
    ]
  ]
]


#slide[

  #v(-5em)
  = Checking Rust with Flux + #text(size: 1.2em)[`Flex`]

  #v(3em)

  #text(size: 2em)[`[demo]`]

]

#slide[

  = Applications

  #v(1em)

  Program verifier for _Rust_ & _*Lean*_
]

#slide[

  #v(-5em)

  = Refined Lean with #text(size: 1.2em)[`Flex`]

  #v(3em)

  #text(size: 2em)[`[demo]`]

]
