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

// Slide 24: Fix: weaken until fixpoint (round 1)
#slide[
  #v(-0.5em)
  = #text(size: 1.2em)[`Fix`]: Weaken Until Fixpoint #h(1em) #hl_grey_it(size: 1em)[_round 1_]

  #v(1.5em)

  #set text(size: 0.6em)
  #set par(leading: 0.45em)

  #align(center)[

    #hl_grey_it(size: 1.2em)[_*Candidate Solution:*_]
    #h(0.2em)
    #kv[$kappa(z, italic("hi"), italic("lo"))$] $dot(eq)$
    #only("2")[#hl_even[$italic("lo") <= z$]]#only("1,3-")[$italic("lo") <= z$]
    $smAnd$
    #only("3")[#hl_even[$z <= italic("lo")$]]#only("1-2,4-")[$z <= italic("lo")$]
    $smAnd$
    #only("1-3")[$z <= italic("hi")$]#only("4")[#hl_even[#elim[$z <= italic("hi")$]]]#only(
      "5-",
    )[#elim[$z <= italic("hi")$]]
    $smAnd$
    #only("1-4")[$z < italic("hi")$]#only("5")[#hl_even[#elim[$z < italic("hi")$]]]#only(
      "6-",
    )[#elim[$z < italic("hi")$]]
    $smAnd$
    #only("6")[#hl_even[$z = italic("lo")$]]#only("1-5,7-")[$z = italic("lo")$]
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
      cstr_panel(width: 15em, linecolor: white)[
        #v(-0.4em)
        #hl_even[$forall italic("lo"), italic("hi"),$] \
        #h(1em) #hl_even[#kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$]] \
        #h(1em) $and space forall i, space kappa(i, italic("hi"), italic("lo")) and i < italic("hi") ->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space kappa(i + 1, italic("hi"), italic("lo"))$
      ],
      [#goal_panel(
          width: 26em,
          [
            $italic("lo"), italic("hi") : sans("Int")$
          ],
          [
            #only("2")[#hl_even[$italic("lo") <= italic("lo")$]]#only("1,3-")[$italic("lo") <= italic("lo")$]#uncover(
              "2-",
            )[#ok]
            #g_and
            #only("3")[#hl_even[$italic("lo") <= italic("lo")$]]#only("1-2,4-")[$italic("lo") <= italic("lo")$]#uncover(
              "3-",
            )[#ok]
            #g_and
            #only("4")[#hl_even[$italic("lo") <= italic("hi")$]]#only("1-3,5-")[$italic("lo") <= italic("hi")$]#uncover(
              "4-",
            )[#bad]
            #g_and
            #only("5")[#hl_even[$italic("lo") < italic("hi")$]]#only("1-4,6-")[$italic("lo") < italic("hi")$]#uncover(
              "5-",
            )[#bad]
            #g_and
            #only("6")[#hl_even[$italic("lo") = italic("lo")$]]#only("1-5,7-")[$italic("lo") = italic("lo")$]#uncover(
              "6-",
            )[#ok]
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
  = `Fix`: Weaken Until Fixpoint #h(1fr) #text(size: 0.65em, fill: luma(120))[_round 2_]

  #v(0.3em)

  #set text(size: 0.6em)
  #set par(leading: 0.45em)

  #align(center)[
    #kv[$kappa(z, italic("hi"), italic("lo"))$] $space eq.def space$
    #only("2")[#hl_even[$italic("lo") <= z$]]#only("1,3-")[$italic("lo") <= z$]
    $smAnd$
    #only("1-2")[$z <= italic("lo")$]#only("3")[#hl_even[#elim[$z <= italic("lo")$]]]#only(
      "4-",
    )[#elim[$z <= italic("lo")$]]
    $smAnd$
    #elim[$z <= italic("hi")$]
    $smAnd$
    #elim[$z < italic("hi")$]
    $smAnd$
    #only("1-3")[$z = italic("lo")$]#only("4")[#hl_even[#elim[$z = italic("lo")$]]]#only(
      "5-",
    )[#elim[$z = italic("lo")$]]
    $smAnd dots.c$
  ]

  #v(0.6em)

  #align(center)[
    #grid(
      columns: (auto, auto),
      column-gutter: 1.5em,
      align: center + horizon,
      cstr_panel(width: 14.5em)[
        #v(-0.4em)
        #hl_even[$forall italic("lo"), italic("hi"),$] \
        #h(1em) $kappa(italic("lo"), italic("hi"), italic("lo"))$ \
        #h(1em) $and space$ #hl_even[$forall i, space kappa(i, italic("hi"), italic("lo")) and i < italic("hi")$] $->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space$ #hl_even[#kv[$kappa(i + 1, italic("hi"), italic("lo"))$]]
      ],
      goal_panel(
        width: 21em,
        [
          $italic("lo"), italic("hi"), i : sans("Int")$ \
          $h_1 : italic("lo") <= i smAnd i <= italic("lo") smAnd i = italic("lo") smAnd dots.c$ \
          $h_2 : i < italic("hi")$
        ],
        [
          #only("2")[#hl_even[$italic("lo") <= i + 1$]]#only("1,3-")[$italic("lo") <= i + 1$]#uncover("2-")[#ok]
          #g_and
          #only("3")[#hl_even[$i + 1 <= italic("lo")$]]#only("1-2,4-")[$i + 1 <= italic("lo")$]#uncover("3-")[#bad]
          #g_and
          #only("4")[#hl_even[$i + 1 = italic("lo")$]]#only("1-3,5-")[$i + 1 = italic("lo")$]#uncover("4-")[#bad]
          #g_and $dots.c$
        ],
      ),
    )
  ]
]

// Slide 26: Fix: weaken until fixpoint (round 3)
#slide[
  = `Fix`: Weaken Until Fixpoint #h(1fr) #text(size: 0.65em, fill: luma(120))[_round 3_]

  #v(0.3em)

  #set text(size: 0.6em)
  #set par(leading: 0.45em)

  #align(center)[
    #kv[$kappa(z, italic("hi"), italic("lo"))$] $space eq.def space$
    $italic("lo") <= z$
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
      align: center + horizon,
      cstr_panel(width: 14.5em)[
        #v(-0.4em)
        #hl_even[$forall italic("lo"), italic("hi"),$] \
        #h(1em) #hl_even[#kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$]] \
        #h(1em) $and space$ #hl_even[$forall i, space kappa(i, italic("hi"), italic("lo")) and i < italic("hi")$] $->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space$ #hl_even[#kv[$kappa(i + 1, italic("hi"), italic("lo"))$]]
      ],
      stack(
        dir: ttb,
        spacing: 0.8em,
        uncover("2-", goal_panel(
          width: 19em,
          [$italic("lo"), italic("hi") : sans("Int")$],
          [$italic("lo") <= italic("lo")$ #ok $smAnd dots.c$],
        )),
        uncover("3-", goal_panel(
          width: 19em,
          [
            $italic("lo"), italic("hi"), i : sans("Int")$ \
            $h_1 : italic("lo") <= i smAnd dots.c$ \
            $h_2 : i < italic("hi")$
          ],
          [$italic("lo") <= i + 1$ #ok $smAnd dots.c$],
        )),
      ),
    )
  ]
]

// Slide 27: Sherlock Holmes quote + solution
#slide[
  #v(2em)

  #align(center)[
    #block(width: 82%)[
      #align(left)[
        #text(size: 1.05em, style: "italic")[
          “When you have eliminated the impossible, whatever remains,
          however improbable, must be the truth.”
        ]
      ]
      #align(right)[
        #text(size: 0.85em, fill: luma(100))[— Sherlock Holmes]
      ]
    ]
  ]

  #v(2em)

  #align(center)[
    #text(size: 0.85em)[
      *Solution:* #h(0.5em) #hl_even[#kv[$kappa(z, italic("hi"), italic("lo"))$] $space eq.def space italic("lo") <= z$]
    ]
  ]
]

// Slide 28: Fix: rewriting the constraint
#slide[
  = `Fix`: Rewriting the Constraint

  #v(0.5em)

  #set text(size: 0.6em)
  #set par(leading: 0.4em)

  #align(center)[
    #grid(
      columns: (auto, auto, auto, auto, auto),
      column-gutter: 0.7em,
      align: center + horizon,
      cstr_panel(width: 13.5em)[
        #v(-0.4em)
        $exists #kv[$kappa$],$ \
        #h(0.5em) $forall italic("lo"), italic("hi"),$ \
        #h(1em) #kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$] \
        #h(1em) $and space forall i, space #kv[$kappa(i, italic("hi"), italic("lo"))$] and i < italic("hi") ->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space #kv[$kappa(i + 1, italic("hi"), italic("lo"))$]$
      ],
      uncover("2-", diagram(
        spacing: (3.2em, 0em),
        edge((0, 0), (1.2, 0), "=>", stroke: 2pt + black, label: [`fix`], label-sep: 0.6em),
      )),
      uncover("2-", cstr_panel(width: 12em)[
        #v(-0.4em)
        $forall italic("lo"), italic("hi"),$ \
        #h(0.5em) #hl_even[*$top$*] \
        #h(0.5em) $and space forall i, space #hl_even[$italic("lo") <= i$] and i < italic("hi") ->$ \
        #h(1.5em) $italic("lo") <= i and i < italic("hi")$ \
        #h(1.5em) $and space #hl_even[*$top$*]$
      ]),
      uncover("3-", diagram(
        spacing: (3.2em, 0em),
        edge((0, 0), (1.2, 0), "=>", stroke: 2pt + black, label: [`grind`], label-sep: 0.6em),
      )),
      uncover("3-", cstr_panel[
        #ttgreen[*no goals*]
      ]),
    )
  ]

  #v(1em)

  #uncover("2-")[
    #align(center)[
      #text(size: 1.25em)[
        *Solution:* #h(0.4em) #kv[$kappa(z, italic("hi"), italic("lo"))$] $space eq.def space italic("lo") <= z$
      ]
    ]
  ]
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
      cstr_panel(width: 16em)[
        #v(-0.4em)
        $exists #kv[$kappa$],$ \
        #h(0.5em) $forall n,$ \
        #h(1em) $forall j, space #kv[$kappa(j, n)$] -> j < n$ \
        #h(1em) $and space forall v, space (0 <= v and v < n) -> #kv[$kappa(v, n)$]$
      ],
      cstr_panel(width: 16em)[
        #v(-0.4em)
        $exists #kv[$kappa$],$ \
        #h(0.5em) $forall italic("lo"), italic("hi"),$ \
        #h(1em) #kv[$kappa(italic("lo"), italic("hi"), italic("lo"))$] \
        #h(1em) $and space forall i,$ \
        #h(1.5em) $#kv[$kappa(i, italic("hi"), italic("lo"))$] and i < italic("hi") ->$ \
        #h(2em) $italic("lo") <= i and i < italic("hi")$ \
        #h(2em) $and space #kv[$kappa(i + 1, italic("hi"), italic("lo"))$]$
      ],

      text(size: 1.1em)[solved by *`zap`*], text(size: 1.1em)[solved by *`fix`*],
    )
  ]
]
