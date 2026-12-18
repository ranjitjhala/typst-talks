#import "@preview/polylux:0.4.0": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "../iowa_crisp.typ": *

#let ksol = $bot smOr (#ttgreen[*$(P smAnd Q)$*] smOr #ttpurple[*$(smNot P smAnd R)$*])$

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
  #uncover("2-")[
    Constraint partitions $kappa$-variables into _two kinds_
  ]
]

#slide[
  == Constraint splits $kappa$-variables into _two kinds_

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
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
          #align(center)[*Dependency Graph*]
        ]
      ]
    ]
  ]
]


#slide[
  == Constraint splits $kappa$-variables into _two kinds_

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #let c12 = black // darkblue
      #let c22 = black // myred
      #let c13 = black // darkgreen
      #let c23 = black // darkgreen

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

        #align(center + horizon)[
          #diagram(
            node-stroke: 1.5pt + black,
            node-fill: white,
            edge-stroke: 1.8pt + luma(50),
            spacing: (1.8em, 1.8em),
            node(
              (0, 0),
              move(dy: -0.15em)[$kappa_1$],
              shape: circle,
              radius: 1.15em,
              fill: darkgreen.lighten(80%),
              name: <k1>,
            ),
            node(
              (1, 0),
              move(dy: -0.15em)[$kappa_2$],
              shape: circle,
              radius: 1.15em,
              fill: darkblue.lighten(80%),
              name: <k2>,
            ),
            node(
              (2, 0),
              move(dy: -0.15em)[$kappa_3$],
              shape: circle,
              radius: 1.15em,
              fill: darkgreen.lighten(80%),
              name: <k3>,
            ),
            edge(<k1>, <k2>, "-|>", stroke: 1.8pt + c12),
            edge(<k2>, <k2>, "-|>", bend: 130deg, loop-angle: 90deg, stroke: 1.8pt + c22),
            edge(<k1>, <k3>, "-|>", bend: -45deg, stroke: 1.8pt + c13),
            edge(<k2>, <k3>, "-|>", stroke: 1.8pt + c23),
          )
        ]
        #align(center)[#ttgreen[*Acyclic:* *$kappa_1$*, *$kappa_3$*] #h(0.5em) #ttblue[*Cyclic:* *$kappa_2$*]]
        Feedback vertex set
      ]
    ]
  ]
]


#slide[
  == Constraint splits $kappa$-variables into _two kinds_

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #let c12 = black // darkblue
      #let c22 = black // myred
      #let c13 = black // darkgreen
      #let c23 = black // darkgreen

      #toolbox.side-by-side(columns: (1.35fr, 1.1fr), gutter: 0pt)[
        #set text(size: 0.90em)
        #align(center + horizon)[
          *Tactic `Zap`* \
          Solve #ttgreen[*_acyclic_*] $kappa$-variables

          *Tactic `Fix`* \
          Solve #ttblue[*_cyclic_*] $kappa$-variables
        ]
      ][
        #set text(size: 0.85em)

        #align(center + horizon)[
          #diagram(
            node-stroke: 1.5pt + black,
            node-fill: white,
            edge-stroke: 1.8pt + luma(50),
            spacing: (1.8em, 1.8em),
            node(
              (0, 0),
              move(dy: -0.15em)[$kappa_1$],
              shape: circle,
              radius: 1.15em,
              fill: darkgreen.lighten(80%),
              name: <k1>,
            ),
            node(
              (1, 0),
              move(dy: -0.15em)[$kappa_2$],
              shape: circle,
              radius: 1.15em,
              fill: darkblue.lighten(80%),
              name: <k2>,
            ),
            node(
              (2, 0),
              move(dy: -0.15em)[$kappa_3$],
              shape: circle,
              radius: 1.15em,
              fill: darkgreen.lighten(80%),
              name: <k3>,
            ),
            edge(<k1>, <k2>, "-|>", stroke: 1.8pt + c12),
            edge(<k2>, <k2>, "-|>", bend: 130deg, loop-angle: 90deg, stroke: 1.8pt + c22),
            edge(<k1>, <k3>, "-|>", bend: -45deg, stroke: 1.8pt + c13),
            edge(<k2>, <k3>, "-|>", stroke: 1.8pt + c23),
          )
        ]
        #align(center)[#ttgreen[*Acyclic:* *$kappa_1$*, *$kappa_3$*] #h(0.5em) #ttblue[*Cyclic:* *$kappa_2$*]]
      ]
    ]
  ]
]


#slide[
  = Proof Producing Horn Solving

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #text(1.3em)[

        *Tactic `Zap`*\
        Solve & Eliminate *_Acyclic_* $kappa$-variables

        #hide[
          *Tactic `Fix`* \
          Solve & Eliminate *_Cyclic_* $kappa$-variables
        ]
      ]
    ]
  ]
]

#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: auto,
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space x < y ->$ \
          #h(1em) $forall v, space 0 <= v and v < x ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space x >= y ->$ \
          #h(1em) $forall v, space 0 <= v and v < y ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
      )
    ]
  ]
]


#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space #ttgreen[$x < y$] ->$ \
          #h(1em) $forall v, space 0 <= v and v < x ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space #ttgreen[$x >= y$] ->$ \
          #h(1em) $forall v, space 0 <= v and v < y ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
        [
          *Abbreviate*
          $
            #ttgreen[*$P$*] & #ttgreen[$space dot(eq) space x < y$] \
            #ttwhite[*$Q$*] & #ttwhite[$space dot(eq) space 0 <= v and v < x$] \
            #ttwhite[*$R$*] & #ttwhite[$space dot(eq) space v < x and v < y$]
          $
        ],
      )
    ]
  ]
]

#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space #ttgreen[*$P$*] ->$ \
          #h(1em) $forall v, space 0 <= v and v < x ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space #ttgreen[*$not P$*] ->$ \
          #h(1em) $forall v, space 0 <= v and v < y ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
        [
          *Abbreviate*
          $
            #ttgreen[*$P$*] & #ttgreen[$space dot(eq) space x < y$] \
            #ttwhite[*$Q$*] & #ttwhite[$space dot(eq) space 0 <= v and v < x$] \
            #ttwhite[*$R$*] & #ttwhite[$space dot(eq) space v < x and v < y$]
          $
        ],
      )
    ]
  ]
]

#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space P ->$ \
          #h(1em) $forall v, space #ttpurple[$0 <= v and v < x$] ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space not P ->$ \
          #h(1em) $forall v, space 0 <= v and v < y ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
        [
          *Abbreviate*
          $
                           P & space dot(eq) space x < y \
            #ttpurple[*$Q$*] & #ttpurple[$space dot(eq) space 0 <= v and v < x$] \
             #ttwhite[*$R$*] & #ttwhite[$space dot(eq) space v < x and v < y$]
          $
        ],
      )
    ]
  ]
]


#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space P ->$ \
          #h(1em) $forall v, space #ttpurple[*$Q$*] ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space not P ->$ \
          #h(1em) $forall v, space 0 <= v and v < y ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
        [
          *Abbreviate*
          $
                           P & space dot(eq) space x < y \
            #ttpurple[*$Q$*] & #ttpurple[$space dot(eq) space 0 <= v and v < x$] \
             #ttwhite[*$R$*] & #ttwhite[$space dot(eq) space v < x and v < y$]
          $
        ],
      )
    ]
  ]
]

#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space not P ->$ \
          #h(1em) $forall v, space #ttred[$0 <= v and v < y$] ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
        [
          *Abbreviate*
          $
                        P & space dot(eq) space x < y \
                        Q & space dot(eq) space 0 <= v and v < x \
            #ttred[*$R$*] & #ttred[$space dot(eq) space v < x and v < y$]
          $
        ],
      )
    ]
  ]
]


#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space not P ->$ \
          #h(1em) $forall v, space #ttred[*$R$*] ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
        [
          *Abbreviate*
          $
                        P & space dot(eq) space x < y \
                        Q & space dot(eq) space 0 <= v and v < x \
            #ttred[*$R$*] & #ttred[$space dot(eq) space v < x and v < y$]
          $
        ],
      )
    ]
  ]
]


#slide[
  = Solve #ihide[& Eliminate] _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
          $and space not P ->$ \
          #h(1em) $forall v, space R ->$ \
          #h(2em) #kv[$kappa(v, x, y)$] \
        ],
        [
          #v(-5em)

          #ttwhite[
            *Key Idea*\
            Collect hypotheses _defining_ $kappa$-heads
          ]

          #v(1em)

          #cstr_panel(width: 18.15em)[
            #text(size: .95em)[
              $kappa(v, x, y) space dot(eq) space #ttblack[*$???$*]$
            ]
          ]
        ],
      )
    ]
  ]
]

#slide[
  = Solve #ihide[& Eliminate] _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) #hl[#ttblue[$v < x and v < y$]] \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #hl(fill: green)[#kv[$kappa(v, x, y)$]] \
          $and space not P ->$ \
          #h(1em) $forall v, space R ->$ \
          #h(2em) #hl(fill: purple)[#kv[$kappa(v, x, y)$]] \
        ],
        [
          #v(-5em)

          *Key Idea*\
          Collect hypotheses _defining_ $kappa$-heads

          #v(1em)

          #cstr_panel(width: 18.15em)[
            #text(size: 0.95em)[
              $kappa(v, x, y) space dot(eq) space #ttblack[*$???$*]$
            ]
          ]
        ],
      )
    ]
  ]
]

#slide[
  = Solve #ihide[& Eliminate] _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.85em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto),
        column-gutter: 1em,
        row-gutter: 0.5em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space$#kv[$kappa(v, x, y)$] $->$ \
          #h(2em) #hl[#ttblue[$v < x and v < y$]] \
          $and space #ttgreen[*$P$*] ->$ \
          #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
          #h(2em) #hl(fill: green)[#kv[$kappa(v, x, y)$]] \
          $and space #ttpurple[*$not P$*] ->$ \
          #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
          #h(2em) #hl(fill: purple)[#kv[$kappa(v, x, y)$]] \
        ],
        [
          #v(-5em)

          *Key Idea*\
          Collect hypotheses _defining_ $kappa$-heads

          #v(1em)

          #cstr_panel(width: 18.15em)[
            #text(size: 0.95em)[
              $kappa(v, x, y) space dot(eq) space ksol$
            ]
          ]
        ],
      )
    ]
  ]
]

#slide[
  = #ihide[Solve &] Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        align: center + horizon,
        [], [], uncover("3-")[*$C[kappa := S]$*],
        uncover("2-")[
          #cstr_panel(width: 10em)[
            #v(-0.5em)
            $forall x, y,$ \
            #h(1em) $forall v, space$#hl_even[#kv[$kappa(v, x, y)$]] $->$ \
            #h(2em) #ttblue[$v < x and v < y$] \
            $and space #ttgreen[*$P$*] ->$ \
            #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
            #h(2em) #hl_even[#kv[$kappa(v, x, y)$]] \
            $and space #ttpurple[*$not P$*] ->$ \
            #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
            #h(2em) #hl_even[#kv[$kappa(v, x, y)$]] \
          ]
        ],
        uncover("3-")[
          #diagram(
            spacing: (4.5em, 0em),
            edge((0, 0), (1.5, 0), "=>", stroke: 2pt + black, label: [Substitute], label-sep: 0.8em),
          )
        ],
        uncover("3-")[
          #cstr_panel(width: 10em)[
            #v(-0.5em)
            $forall x, y,$ \
            #h(1em) $forall v, space #hl_even[$S$] ->$ \
            #h(2em) #ttblue[$v < x and v < y$] \
            $and space #ttgreen[*$P$*] ->$ \
            #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
            #h(2em) #hl_even[$S$] \
            $and space #ttpurple[*$not P$*] ->$ \
            #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
            #h(2em) #hl_even[$S$] \
          ]],
      )

      $kappa(v, x, y) space dot(eq) space bot smOr (#ttgreen[*$(P smAnd Q)$*] smOr #ttpurple[*$(smNot P smAnd R)$*]) space dot(eq)$ *$S$*
    ]
  ]
]


#slide[
  = #ihide[Solve &] Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        align: center + horizon,
        [*$C[kappa := S]$*], [], uncover("2-")[*$C'$*],
        cstr_panel(width: 10em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[*$P$*] ->$ \
          #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
          #h(2em) #hl_even[$S$] \
          $and space #ttpurple[*$not P$*] ->$ \
          #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
          #h(2em) #hl_even[$S$] \
        ],
        uncover("2-")[
          #diagram(
            spacing: (4.5em, 0em),
            edge((0, 0), (1.5, 0), "=>", stroke: 2pt + black, label: [Elim-Head], label-sep: 0.8em),
          )
        ],
        uncover("2-")[
          #cstr_panel(width: 10em)[
            #v(-0.5em)
            $forall x, y,$ \
            #h(1em) $forall v, space S ->$ \
            #h(2em) #ttblue[$v < x and v < y$] \
            $and space #ttgreen[*$P$*] ->$ \
            #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
            #h(2em) #hl_even[*$top$*] \
            $and space #ttpurple[*$not P$*] ->$ \
            #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
            #h(2em) #hl_even[*$top$*] \
          ]
        ],
      )

      $kappa(v, x, y) space dot(eq) space bot smOr (#ttgreen[*$(P smAnd Q)$*] smOr #ttpurple[*$(smNot P smAnd R)$*]) space dot(eq)$ *$S$*
    ]
  ]
]

#slide[
  #uncover("2-")[== Must Prove _Rewritten_ Goal Implies _Original_]

  #v(0.3em)

  #figure(image("../img/boromir-simply-rewrite-meme.jpg", width: 60%))

  #v(-1em)

  #uncover("3-")[#text(size: 1.2em)[*Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$]]
]

#slide[
  == *Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        align: center + horizon,
        [*$C'$*], [], [*$C[kappa := S]$*],
        cstr_panel(width: 10em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[*$P$*] ->$ \
          #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
          #h(2em) *$top$* \
          $and space #ttpurple[*$not P$*] ->$ \
          #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
          #h(2em) *$top$* \
        ],
        diagram(
          spacing: (1.5em, 0em),
          edge((0, 0), (1.5, 0), "->", stroke: 2pt + black, label: [], label-sep: 0.8em),
        ),
        cstr_panel(width: 10em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[*$P$*] ->$ \
          #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
          #h(2em) $S$ \
          $and space #ttpurple[*$not P$*] ->$ \
          #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
          #h(2em) $S$ \
        ],
      )

      #v(0.5em)

      $kappa(v, x, y) space dot(eq) space bot smOr (#ttgreen[*$(P smAnd Q)$*] smOr #ttpurple[*$(smNot P smAnd R)$*]) space dot(eq)$ *$S$*
    ]
  ]
]



#slide[
  == *Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        align: center + horizon,
        [*$C'$*], [], [*$C[kappa := S]$*],
        cstr_panel(width: 10em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[*$P$*] ->$ \
          #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
          #h(2em) *$top$* \
          $and space #ttpurple[*$not P$*] ->$ \
          #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
          #h(2em) *$top$* \
        ],
        diagram(
          spacing: (1.5em, 0em),
          edge((0, 0), (1.5, 0), "->", stroke: 2pt + black, label: [], label-sep: 0.8em),
        ),
        cstr_panel(width: 16em)[
          #v(-0.5em)
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[*$P$*] ->$ \
          #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
          #h(2em) $ksol$ \
          $and space #ttpurple[*$not P$*] ->$ \
          #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
          #h(2em) $ksol$ \
        ],
      )

      #v(0.5em)

      $kappa(v, x, y) space dot(eq) space bot smOr (#ttgreen[*$(P smAnd Q)$*] smOr #ttpurple[*$(smNot P smAnd R)$*]) space dot(eq)$ *$S$*
    ]
  ]
]


// #slide[
//   == *Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$

//   #v(0.5em)

//   #block(height: 4.6in, width: 100%)[
//     #align(center + horizon)[
//       #set text(size: 0.6em)
//       #set par(leading: 0.4em)

//       #grid(
//         columns: (auto, auto, auto),
//         column-gutter: 1.5em,
//         row-gutter: 0.5em,
//         align: center + horizon,
//         [*$C'$*], [], [*$C[kappa := S]$*],
//         cstr_panel(width: 10em)[
//           #v(-0.5em)
//           $forall x, y,$ \
//           #h(1em) $forall v, space S ->$ \
//           #h(2em) #ttblue[$v < x and v < y$] \
//           $and space #ttgreen[*$P$*] ->$ \
//           #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
//           #h(2em) *$top$* \
//           $and space #ttpurple[*$not P$*] ->$ \
//           #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
//           #h(2em) *$top$* \
//         ],
//         diagram(
//           spacing: (1.5em, 0em),
//           edge((0, 0), (1.5, 0), "->", stroke: 2pt + black, label: [], label-sep: 0.8em),
//         ),
//         cstr_panel(width: 16em)[
//           #v(-0.5em)
//           $forall x, y,$ \
//           #h(1em) $forall v, space S ->$ \
//           #h(2em) #ttblue[$v < x and v < y$] \
//           $and space #ttgreen[*$P$*] ->$ \
//           #h(1em) $forall v, space #ttgreen[*$Q$*] ->$ \
//           #h(2em) $ksol$ \
//           $and space #ttpurple[*$not P$*] ->$ \
//           #h(1em) $forall v, space #ttpurple[*$R$*] ->$ \
//           #h(2em) $ksol$ \
//         ],
//       )

//       #v(0.5em)

//       $kappa(v, x, y) space dot(eq) space bot smOr (#ttgreen[*$(P smAnd Q)$*] smOr #ttpurple[*$(smNot P smAnd R)$*]) space dot(eq)$ *$S$*
//     ]
//   ]
// ]





#slide[
  == *Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        [*Certificate*], [*$C'$*], [], [*$C[kappa := S]$*],
        cstr_panel[
          $forall space "_",$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttblue[*$sans("id")$*] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttgreen[*$sans("right") dot sans("left")$*] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttpurple[*$sans("right") dot sans("right")$*]\
        ],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #ttgreen[*$top$*] \
          $and space not P ->$ \
          #h(1em) $forall v, space R ->$ \
          #h(2em) #ttpurple[*$top$*]\
        ],
        [#text(size: 2em)[*$-->$*]],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[$P$] ->$ \
          #h(1em) $forall v, space #ttgreen[$Q$] ->$ \
          #h(2em) $bot smOr$ (#ttgreen[*$(P smAnd Q)$*] $smOr (not P smAnd R)$) \
          $and space #ttpurple[$not P$] ->$ \
          #h(1em) $forall v, #ttpurple[$space R$] ->$ \
          #h(2em) $bot smOr ((P and Q) smOr$ #ttpurple[$(smNot P smAnd R)$])\
        ],
      )

      #v(0.5em)

      #text(1.3em)[*Certificate:* Records _path to disjunct_ for each eliminated head]
    ]
  ]
]

#slide[
  == *Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        [*Certificate*], [*$C'$*], [], [*$C[kappa := S]$*],
        cstr_panel[
          $forall space "_",$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #hl[#ttblue[*$sans("id")$*]] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttgreen[*$sans("right") dot sans("left")$*] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttpurple[*$sans("right") dot sans("right")$*]\
        ],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #hl[#ttblue[$v < x and v < y$]] \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #ttgreen[*$top$*] \
          $and space not P ->$ \
          #h(1em) $forall v, space R ->$ \
          #h(2em) #ttpurple[*$top$*]\
        ],
        [#text(size: 2em)[*$-->$*]],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #hl[#ttblue[$v < x and v < y$]] \
          $and space #ttgreen[$P$] ->$ \
          #h(1em) $forall v, space #ttgreen[$Q$] ->$ \
          #h(2em) $bot smOr$ (#ttgreen[*$(P smAnd Q)$*] $smOr (not P smAnd R)$) \
          $and space #ttpurple[$not P$] ->$ \
          #h(1em) $forall v, #ttpurple[$space R$] ->$ \
          #h(2em) $bot smOr ((P and Q) smOr$ #ttpurple[$(smNot P smAnd R)$])\
        ],
      )

      #v(0.5em)

      #text(1.3em)[*Certificate:* Records _path to disjunct_ for each eliminated head]
    ]
  ]
]


#slide[
  == *Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        [*Certificate*], [*$C'$*], [], [*$C[kappa := S]$*],
        cstr_panel[
          $forall space "_",$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttblue[*$sans("id")$*] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #hl(fill: green)[#ttgreen[*$sans("right") dot sans("left")$*]] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttpurple[*$sans("right") dot sans("right")$*]\
        ],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #hl(fill: green)[#ttgreen[*$top$*]] \
          $and space not P ->$ \
          #h(1em) $forall v, space R ->$ \
          #h(2em) #ttpurple[*$top$*]\
        ],
        [#text(size: 2em)[*$-->$*]],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[$P$] ->$ \
          #h(1em) $forall v, space #ttgreen[$Q$] ->$ \
          #h(2em) $bot smOr$ (#hl(fill: green)[#ttgreen[*$(P smAnd Q)$*]] $smOr (not P smAnd R)$) \
          $and space #ttpurple[$not P$] ->$ \
          #h(1em) $forall v, #ttpurple[$space R$] ->$ \
          #h(2em) $bot smOr ((P and Q) smOr$ #ttpurple[$(smNot P smAnd R)$])\
        ],
      )

      #v(0.5em)

      #text(1.3em)[*Certificate:* Records _path to disjunct_ for each eliminated head]
    ]
  ]
]

#slide[
  == *Problem:* _Certify_ Rewrite $C' -> C[kappa := S]$

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.6em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.5em,
        [*Certificate*], [*$C'$*], [], [*$C[kappa := S]$*],
        cstr_panel[
          $forall space "_",$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttblue[*$sans("id")$*] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #ttgreen[*$sans("right") dot sans("left")$*] \
          $and space "_" ->$ \
          #h(1em) $forall space "_", space "_" ->$ \
          #h(2em) #hl(fill: purple)[#ttpurple[*$sans("right") dot sans("right")$*]] \
        ],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space P ->$ \
          #h(1em) $forall v, space Q ->$ \
          #h(2em) #ttgreen[*$top$*] \
          $and space not P ->$ \
          #h(1em) $forall v, space R ->$ \
          #h(2em) #hl(fill: purple)[#ttpurple[*$top$*]]\
        ],
        [#text(size: 2em)[*$-->$*]],
        cstr_panel[
          $forall x, y,$ \
          #h(1em) $forall v, space S ->$ \
          #h(2em) #ttblue[$v < x and v < y$] \
          $and space #ttgreen[$P$] ->$ \
          #h(1em) $forall v, space #ttgreen[$Q$] ->$ \
          #h(2em) $bot smOr$ (#ttgreen[*$(P smAnd Q)$*] $smOr (not P smAnd R)$) \
          $and space #ttpurple[$not P$] ->$ \
          #h(1em) $forall v, #ttpurple[$space R$] ->$ \
          #h(2em) $bot smOr ((P and Q) smOr$ #hl(fill: purple)[#ttpurple[$(smNot P smAnd R)$]])\
        ],
      )

      #v(0.5em)

      #text(1.3em)[*Certificate:* Records _path to disjunct_ for each eliminated head]
    ]
  ]
]

#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #set text(size: 0.52em)
      #set par(leading: 0.4em)

      #grid(
        columns: (auto, auto, auto, auto, auto),
        column-gutter: 1.5em,
        row-gutter: 0.1em,
        align: center + horizon,
        cstr_panel(width: 12em)[
          #v(-0.5em)
          $exists kappa, forall x, y,$ \
          #h(1em) $forall v, space$#hl_even(color: white)[#kv[$kappa(v, x, y)$]] $->$ \
          #h(2em) $v < x and v < y$ \
          $and space x < y ->$ \
          #h(1em) $forall v, space 0 <= v and v < x ->$ \
          #h(2em) #hl_even(color: white)[#kv[$kappa(v, x, y)$]] \
          $and space x >= y ->$ \
          #h(1em) $forall v, space 0 <= v and v < y ->$ \
          #h(2em) #hl_even(color: white)[#kv[$kappa(v, x, y)$]] \
        ],
        uncover("2-")[
          #diagram(
            spacing: (2.5em, 0em),
            edge((0, 0), (1.3, 0), "=>", stroke: 2pt + black, label: [*`zap `*], label-sep: 0.8em),
          )
        ],

        uncover("2-")[
          #cstr_panel(width: 21em)[
            #v(-0.5em)
            $forall x, y,$ \
            #h(1em) $forall v, space$#hl_even[$((x < y smAnd v < x) smOr (x >= y smAnd v < y))$] $->$ \
            #h(2em) $v < x and v < y$ \
            $and space x < y ->$ \
            #h(1em) $forall v, space 0 <= v and v < x ->$ \
            #h(2em) #hl_even[$top$] \
            $and space x >= y ->$ \
            #h(1em) $forall v, space 0 <= v and v < y ->$ \
            #h(2em) #hl_even[$top$] \
          ]
        ],
        uncover("3-")[
          #diagram(
            spacing: (2.5em, 0em),
            edge((0, 0), (1.3, 0), "=>", stroke: 2pt + black, label: [*`grind `*], label-sep: 0.8em),
          )
        ],
        uncover("3-")[
          #text(size: 0.8em)[
            #v(1em)
            *Goals*\
            *accomplished!*
          ]
        ],
      )
    ]
  ]
]

#slide[
  = Solve & Eliminate _Acyclic_ Variables

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side[

        *Solution*

        Disjunction of _hypotheses_

      ][
        #uncover("2-")[
          *Certificate* \

          _Paths_ to heads' disjuncts
        ]
      ]
    ]
  ]
]
