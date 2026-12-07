#import "@preview/polylux:0.4.0": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "../iowa_crisp.typ": *

#slide[
  #v(-1em)

  = Proof Producing Horn Solving

  #v(2.5em)

  #figure(image("../img/flex-pipeline-4.png", height: 1.7in))

  #v(1em)

  The Verification Pipeline

]


#slide[

  = CHCs as Lean Propositions

  #v(1em)

  #toolbox.side-by-side(columns: (1fr, 1.4fr), gutter: 30pt)[
    #move(dx: 1em)[
      #local(display-name: false, display-icon: false)[
        #codly(
          highlights: (
            // (line: 2, start: 5, end: 40, fill: yellow),
          ),
        )
        #text(size: 0.65em)[
          ```lean
          theorem c_foreach :
            ∃ κ: Int → Int → Int → Prop,
            ∀ lo hi,
              κ lo lo hi ∧
              ∀ i, κ i lo hi ∧ i < hi →
                (lo ≤ i ∧ i < hi) ∧
                κ (i + 1) lo hi
            := by ...
          ```
        ]
      ]]
  ][
    #figure(image("../img/flex-pipeline-5.png", height: 1.7in))
  ]

  #hide(alpha: 100%)[CHCs _as_ Lean Propositions]

]

#slide[

  = CHCs as Lean Propositions

  #v(1em)

  #toolbox.side-by-side(columns: (1fr, 1.4fr), gutter: 30pt)[
    #move(dx: 1em)[
      #local(display-name: false, display-icon: false)[
        #codly(
          highlights: (
            (line: 2, start: 5, end: 40, fill: yellow),
          ),
        )
        #text(size: 0.65em)[
          ```lean
          theorem c_foreach :
            ∃ κ: Int → Int → Int → Prop,
            ∀ lo hi,
              κ lo lo hi ∧
              ∀ i, κ i lo hi ∧ i < hi →
                (lo ≤ i ∧ i < hi) ∧
                κ (i + 1) lo hi
            := by ...
          ```
        ]
      ]]
  ][
    *Horn Variables*\
    Existentially quantified

  ]

  #hide(alpha: 100%)[CHCs _as_ Lean Propositions]

]



#slide[

  = CHCs as Lean Propositions

  #v(1em)

  #toolbox.side-by-side(columns: (1fr, 1.4fr), gutter: 30pt)[
    #move(dx: 1em)[
      #local(display-name: false, display-icon: false)[
        #codly(
          highlights: (
            (line: 8, start: 6, end: 11, fill: yellow),
          ),
        )
        #text(size: 0.65em)[
          ```lean
          theorem c_foreach :
            ∃ κ: Int → Int → Int → Prop,
            ∀ lo hi,
              κ lo lo hi ∧
              ∀ i, κ i lo hi ∧ i < hi →
                (lo ≤ i ∧ i < hi) ∧
                κ (i + 1) lo hi
            := by ...
          ```
        ]
      ]]
  ][
    *Horn Solver*\

    Solve for $kappa$-variables

  ]

  #hide(alpha: 100%)[CHCs _as_ Lean Propositions]

]

#slide[

  = Solve for $kappa$-variables

  #v(1em)

  Constraint partitions $kappa$-variables into _two kinds_
]

#slide[

  #v(-1em)

  == Constraint splits $kappa$-variables into _two kinds_

  #v(1em)

  #let c12 = darkblue
  #let c22 = myred
  #let c13 = darkgreen
  #let c23 = darkgreen

  #toolbox.side-by-side(columns: (1.35fr, 1.1fr), gutter: 0pt)[
    #align(left + horizon)[
      $
        & forall x. \
        & #h(1.8em) x = 0 -> kappa_1(x) \
        & space and space kappa_1(x) #text(c12)[$->$] kappa_2(x) \
        & space and space kappa_2(x) #text(c22)[$->$] kappa_2(x+1) \
        & space and space kappa_1(x) #text(c13)[$->$] kappa_2(x) #text(c23)[$->$] kappa_3(x) \
        & space and space kappa_3(x) -> 0 <= x \
      $
    ]
  ][
    #set text(size: 0.85em)
    #uncover("2-")[
      #align(center + horizon)[
        #diagram(
          node-stroke: 1.5pt + black,
          node-fill: white,
          edge-stroke: 1.8pt + luma(50),
          spacing: (1.8em, 1.8em),
          node((0, 0), move(dy: -0.15em)[$kappa_1$], shape: circle, radius: 1.15em, name: <k1>),
          node((1, 0), move(dy: -0.15em)[$kappa_2$], shape: circle, radius: 1.15em, name: <k2>),
          node((2, 0), move(dy: -0.15em)[$kappa_3$], shape: circle, radius: 1.15em, name: <k3>),
          edge(<k1>, <k2>, "-|>", stroke: 1.8pt + c12),
          edge(<k2>, <k2>, "-|>", bend: 130deg, loop-angle: 90deg, stroke: 1.8pt + c22),
          edge(<k1>, <k3>, "-|>", bend: -45deg, stroke: 1.8pt + c13),
          edge(<k2>, <k3>, "-|>", stroke: 1.8pt + c23),
        )
      ]
      #only(2)[#align(center)[*Dependency Graph*]]
      #only("3-")[#align(center)[*Acyclic:* $kappa_1$, $kappa_3$ #h(0.5em) *Cyclic:* $kappa_2$]]
    ]

  ]
]





#slide[

  #v(-3em)

  = Proof Producing Horn Solving

  #v(2em)

  #text(1.3em)[

    #one-by-one[
      Solve *_acyclic_* $kappa$-variables
    ][
      #hide[Solve *_cyclic_* $kappa$-variables]
    ]
  ]
]


#slide[#my-outline-fsttcs26(6)]
