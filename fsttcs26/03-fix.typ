#import "@preview/polylux:0.4.0": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "../iowa_crisp.typ": *

#slide[

  = Proof Producing Horn Solving

  #v(0.8em)

  #text(0.98em)[

    #hide[
      *Tactic `Zap`* \
      Solve & Eliminate *_acyclic_* $kappa$-variables
    ]
    *Tactic `Fix`* \
    Solve & Eliminate *_cyclic_* $kappa$-variables
  ]
]


#let elim(body) = text(fill: luma(180), body)
#let ok = box(baseline: -0.35em, text(size: 0.75em, ttgreen[*$checkmark$*]))
#let bad = box(baseline: -0.35em, text(size: 0.75em, ttred[*$times$*]))
#let g_and = [#h(-0.35em)$smAnd$#h(-0.1em)]

#let goal_panel(width: auto, ctx, goal) = cstr_panel(width: width)[
  #ctx
  #v(-0.2em)
  #line(length: 100%, stroke: 0.75pt + luma(150))
  #v(-0.2em)
  $tack.r space$ #goal
]

#let hl_grey_it(size: 0.65em, body) = text(size: size, fill: luma(120), body)
#let hlAt(showStep, hideStep, body) = only(showStep, hl_even(body)) + only(hideStep, hl_even(color: white)[#body])

// Slide 24: Fix: weaken until fixpoint (round 1)
#slide[
  #v(-2em)
  = #text(size: 1.2em)[`Fix`]: Weaken Until Fixpoint #h(1em) #hl_grey_it(size: 1em)[_round 1_]

  #v(1.5em)

  #set text(size: 0.6em)
  #set par(leading: 0.45em)

  #align(center)[

    #hl_grey_it(size: 1.2em)[_*Candidate Solution:*_]
    #h(0.2em)
    #kv[$kappa(z, italic("hi"), italic("lo"))$] $dot(eq)$
    #hlAt("3", "1-2,4-")[$italic("lo") <= z$]
    $smAnd$
    #hlAt("4", "1-3,5-")[$z <= italic("lo")$]
    $smAnd$
    #only("1-4")[$z <= italic("hi")$]#only("5")[#hl_even[#elim[$z <= italic("hi")$]]]#only(
      "6-",
    )[#elim[$z <= italic("hi")$]]
    $smAnd$
    #only("1-5")[$z < italic("hi")$]#only("6")[#hl_even[#elim[$z < italic("hi")$]]]#only(
      "7-",
    )[#elim[$z < italic("hi")$]]
    $smAnd$
    #hlAt("7", "1-6,8-")[$z = italic("lo")$]
    $smAnd dots.c$
  ]

  #v(0.6em)

  #align(center)[
    #grid(
      columns: (auto, auto),
      column-gutter: 1.5em,
      row-gutter: 1.5em,
      align: top,
      // center + horizon,
      [#text(size: 1.4em)[*Constraint*]], [#text(size: 1.4em)[*Lean Oracle#super[#sym.dagger]*]],
      cstr_panel(width: 16em, linecolor: white)[
        #v(-0.4em)
        #hlAt("2", "1, 3-")[$forall italic("lo"), italic("hi"),$] \
        #h(1em) #hl_even(color: luma(150))[#kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$]] \
        #h(1em) $and space forall i, space kappa(i, italic("hi"), italic("lo")) and i < italic("hi") ->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space kappa(i + 1, italic("hi"), italic("lo"))$ \
      ],
      [#goal_panel(
          width: 26em,
          [
            #hlAt("2", "1,3-")[$italic("lo"), italic("hi") : sans("Int")$]
          ],
          [
            #hlAt("3", "1-2,4-")[$italic("lo") <= italic("lo")$]#uncover("3-")[#ok]
            #g_and
            #hlAt("4", "1-3,5-")[$italic("lo") <= italic("lo")$]#uncover("4-")[#ok]
            #g_and
            #hlAt("5", "1-4,6-")[$italic("lo") <= italic("hi")$]#uncover("5-")[#bad]
            #g_and
            #hlAt("6", "1-5,7-")[$italic("lo") < italic("hi")$]#uncover("6-")[#bad]
            #g_and
            #hlAt("7", "1-6,8-")[$italic("lo") = italic("lo")$]#uncover("7-")[#ok]
            #g_and $dots.c$
          ],
        )
        #super[#sym.dagger] `grind` + `aesop` or _any_ Lean tactic
      ],
    )
  ]
]

// Slide 25: Fix: weaken until fixpoint (round 2)
#slide[

  #v(-0.5em)
  = #text(size: 1.2em)[`Fix`]: Weaken Until Fixpoint #h(1em) #hl_grey_it(size: 1em)[_round 2_]

  #v(1.5em)

  #set text(size: 0.6em)
  #set par(leading: 0.45em)

  #align(center)[
    #hl_grey_it(size: 1.2em)[_*Candidate Solution:*_]
    #h(0.2em)
    #kv[$kappa(z, italic("hi"), italic("lo"))$] $dot(eq)$
    #hlAt("5", "1-4,6-")[$italic("lo") <= z$]
    $smAnd$
    #only("1-5")[$z <= italic("lo")$]#only("6")[#hl_even[#elim[$z <= italic("lo")$]]]#only(
      "7-",
    )[#elim[$z <= italic("lo")$]]
    $smAnd$
    #elim[$z <= italic("hi")$]
    $smAnd$
    #elim[$z < italic("hi")$]
    $smAnd$
    #only("1-6")[$z = italic("lo")$]#only("7")[#hl_even[#elim[$z = italic("lo")$]]]#only(
      "8-",
    )[#elim[$z = italic("lo")$]]
    $smAnd dots.c$
  ]

  #v(0.6em)

  #align(center)[
    #grid(
      columns: (auto, auto),
      column-gutter: 1.5em,
      row-gutter: 1.8em,
      align: top,
      [#text(size: 1.4em)[*Constraint*]], [#text(size: 1.4em)[*Lean Oracle#super[#sym.dagger]*]],
      cstr_panel(width: 16em, linecolor: white)[
        #v(-0.4em)
        $forall italic("lo"), italic("hi"),$ \
        #h(1em) $kappa(italic("lo"), italic("hi"), italic("lo"))$ \
        #h(1em) $and space$ #hlAt(
          "2",
          "1, 3-",
        )[$forall i$] $,$ #hlAt(
          "3",
          "1-2, 4-",
        )[$kappa(i, italic("hi"), italic("lo"))$] #hlAt("4", "1-3, 5-")[$and i < italic("hi")$] $->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space$ #hl_even(color: luma(150))[#kv[$kappa(i + 1, italic("hi"), italic("lo"))$]]  \
      ],
      [#goal_panel(
          width: 26em,
          [
            $italic("lo"), italic("hi"),$ #hlAt("2", "1,3-")[$i$] $: sans("Int")$ \
            #hlAt(
              "3",
              "1-2, 4-",
            )[$h_1 : italic("lo") <= i smAnd i <= italic("lo") smAnd i = italic("lo") smAnd dots.c$] \
            #hlAt("4", "1-3, 5-")[$h_2 : i < italic("hi")$] \
          ],
          [
            #hlAt("5", "1-4,6-")[$italic("lo") <= i + 1$]#uncover("5-")[#ok]
            #g_and
            #hlAt("6", "1-5,7-")[$i + 1 <= italic("lo")$]#uncover("6-")[#bad]
            #g_and
            #hlAt("7", "1-6,8-")[$i + 1 = italic("lo")$]#uncover("7-")[#bad]
            #g_and $dots.c$
          ],
        )
        #super[#sym.dagger] `grind` + `aesop` or _any_ Lean tactic
      ],
    )
  ]
]

// Slide 26: Fix: weaken until fixpoint (round 3)
#slide[
  #v(-0.75em)
  = #text(size: 1.2em)[`Fix`]: Weaken Until Fixpoint #h(1em) #hl_grey_it(size: 1em)[_round 3_]

  #v(1.5em)

  #set text(size: 0.6em)
  #set par(leading: 0.45em)

  #align(center)[
    #hl_grey_it(size: 1.2em)[_*Candidate Solution:*_]
    #h(0.2em)
    #kv[$kappa(z, italic("hi"), italic("lo"))$] $dot(eq)$
    #hlAt("3", "1-2, 4-")[$italic("lo") <= z$]
    $smAnd$ #elim[$z <= italic("lo")$]
    $smAnd$ #elim[$z <= italic("hi")$]
    $smAnd$ #elim[$z < italic("hi")$]
    $smAnd$ #elim[$z = italic("lo")$]
    $smAnd dots.c$
  ]

  #v(0.6em)

  #align(center)[
    #grid(
      columns: (auto, auto),
      column-gutter: 1.5em,
      row-gutter: 1.8em,
      align: top,
      [#text(size: 1.4em)[*Constraint*]], [#text(size: 1.4em)[*Lean Oracle#super[#sym.dagger]*]],
      cstr_panel(width: 16em, linecolor: white)[
        #v(-0.4em)
        $forall italic("lo"), italic("hi"),$ \
        #h(1em) #kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$] \
        #h(1em) $and space$ $forall i,$
        #hlAt(
          "2",
          "1, 3-",
        )[$kappa(i, italic("hi"), italic("lo"))$]
        $and i < italic("hi")$ $->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space$ #hl_even(color: luma(150))[#kv[$kappa(i + 1, italic("hi"), italic("lo"))$]]
      ],
      [#goal_panel(
          width: 26em,
          [
            $italic("lo"), italic("hi"), i : sans("Int")$ \
            #hlAt("2", "1, 3-")[$h_1 : italic("lo") <= i smAnd dots.c$] \
            $h_2 : i < italic("hi")$ \
          ],
          [#hlAt("3", "1-2, 4-")[$italic("lo") <= i + 1$]#uncover("3-")[#ok] #g_and $dots.c$],
        )
        #super[#sym.dagger] `grind` + `aesop` or _any_ Lean tactic
      ],
    )
  ]
]

// Slide 27: Sherlock Holmes quote + solution
#slide[
  = Solve & Eliminate _Cyclic_ Variables

  #block(height: 3.4in, width: 100%)[
    #align(center + horizon)[
      #block(width: 90%)[
        #grid(
          columns: (auto, 1fr),
          column-gutter: 1em,
          align: horizon,
          image("../img/sherlock.jpg", height: 3.2in),
          [
            #align(left)[
              #text(size: 1.05em, style: "italic")[
                “When you have eliminated the impossible, whatever remains,
                however improbable, must be the truth.”
              ]
            ]
            #align(right)[
              #text(size: 0.85em, fill: luma(100))[— Sherlock Holmes]
            ]
          ],
        )
      ]
    ]
  ]

  #align(center)[
    #text(size: 0.85em)[
      *Fixpoint Solution:* #h(0.2em) #text(size: 1.2em)[#kv[$kappa(z, italic("hi"), italic("lo"))$] $dot(eq) italic("lo") <= z$]
    ]
  ]
]

// Slide 28: Fix: rewriting the constraint
#slide[
  = Solve & Eliminate _Cyclic_ Variables

  #block(height: 3.4in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.50em)
      #set par(leading: 0.4em)
      #grid(
        columns: (auto, auto, auto, auto, auto),
        column-gutter: 1.5em,
        align: center + horizon,
        cstr_panel(width: 15.5em)[
          #v(-0.4em)
          $exists #kv[$kappa$],$ \
          #h(0.5em) $forall italic("lo"), italic("hi"),$ \
          #h(1em) #kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$] \
          #h(1em) $and space forall i, space #kv[$kappa(i, italic("hi"), italic("lo"))$] and i < italic("hi") ->$ \
          #h(2em) $italic("lo") <= i and i < italic("hi")$ \
          #h(2em) $and space #kv[$kappa(i + 1, italic("hi"), italic("lo"))$]$ \
        ],
        uncover("2-", diagram(
          spacing: (3.2em, 0em),
          edge((0, 0), (1, 0), "=>", stroke: 2pt + black, label: [`fix `], label-sep: 0.6em),
        )),
        uncover("2-", cstr_panel(width: 12em)[
          #v(-0.4em)
          $forall italic("lo"), italic("hi"),$ \
          #h(0.5em) #hl_even[*$top$*] \
          #h(0.5em) $and space forall i, space #hl_even[$italic("lo") <= i$] and i < italic("hi") ->$ \
          #h(1.5em) $italic("lo") <= i and i < italic("hi")$ \
          #h(1.5em) $and space #hl_even[*$top$*]$ \
        ]),
        uncover("3-", diagram(
          spacing: (3.2em, 0em),
          edge((0, 0), (1.2, 0), "=>", stroke: 2pt + black, label: [`grind `], label-sep: 0.6em),
        )),
        uncover("3-", text(size: 1.5em)[
          #v(0.5em)
          *no*\
          *goals*
        ]),
      )
    ]
  ]

  #align(center)[
    #text(size: 0.85em)[
      *Fixpoint Solution:* #h(0.2em) #text(size: 1.2em)[#kv[$kappa(z, italic("hi"), italic("lo"))$] $dot(eq) italic("lo") <= z$]
    ]
  ]

  // #align(center)[
  //   #text(size: 1.25em)[
  //     *Solution:* #h(0.4em) #kv[$kappa(z, italic("hi"), italic("lo"))$] $space eq.def space italic("lo") <= z$
  //   ]
  // ]
]

// Slide 29: Cyclic vs. acyclic constraints
#slide[
  = Cyclic vs. Acyclic Constraints

  #v(0.8em)

  #set text(size: 0.65em)
  #set par(leading: 0.45em)

  #align(center)[
    #grid(
      columns: (auto, auto),
      column-gutter: 2em,
      row-gutter: 0.6em,
      align: center + horizon,
      text(size: 1.2em)[*Acyclic*], text(size: 1.2em)[*Cyclic*],
      cstr_panel(width: 17em)[
        #v(-0.4em)
        $exists #kv[$kappa$], forall x, y,$ \
        #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ $v < x and v < y$ \
        $and space x < y ->$ \
        #h(1em) $forall v, space 0 <= v and v < x ->$ #kv[$kappa(v, x, y)$] \
        $and space x >= y ->$ \
        #h(1em) $forall v, space 0 <= v and v < y ->$ #kv[$kappa(v, x, y)$] \
      ],
      cstr_panel(width: 16em)[
        #v(-0.4em)
        $exists #kv[$kappa$], forall italic("lo"), italic("hi"),$ \
        #h(1em) #kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$] \
        #h(1em) $and space forall i,$ \
        #h(1.5em) $#kv[$kappa(i, italic("hi"), italic("lo"))$] and i < italic("hi") ->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space #kv[$kappa(i + 1, italic("hi"), italic("lo"))$]$\
      ],

      text(size: 1.1em)[solved by *`zap`*], text(size: 1.1em)[solved by *`fix`*],
    )
  ]
]

#slide[

  = Proof Producing Horn Solving

  #v(0.8em)

  #text(0.98em)[

    #hide[
      *Tactic `Zap`* \
      Solve *_acyclic_* $kappa$-variables

    ]
    *Tactic `Fix`* \
    Solve *_cyclic_* $kappa$-variables
  ]
]

#slide[

  = Proof Producing Horn Solving

  #v(0.8em)

  #text(0.98em)[

    #hide[
      *Tactic `Zap`* \
      Solve *_acyclic_* $kappa$-variables

      *Tactic `Fix`* \
      Solve *_cyclic_* $kappa$-variables
    ]

    *$mu$-Specifications* \
    Proved with Lean machinery
  ]
]

#slide[

  #v(-4em)
  = *$mu$-Specifications* proved with Lean

  #v(3em)

  #text(size: 2em)[`[demo]`]

]

// constraint: utf8_blah

#slide[
  #my-outline-fsttcs26(8)
]
