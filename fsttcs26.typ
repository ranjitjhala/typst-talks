#import "@preview/polylux:0.4.0": *
#import "iowa_crisp.typ": *
#show: crisp

#include "fsttcs26/00-problem.typ"
#include "fsttcs26/01-approach.typ"
#include "fsttcs26/02-zap.typ"
#include "fsttcs26/03-fix.typ"
// #include "fsttcs26/04-results.typ"
// #include "fsttcs26/scratch.typ"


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

// constraint: utf8_blah

#slide[
  #my-outline-fsttcs26(8)
]

#slide[
  Jumple
]

#slide[
  = HEREHEREHERE
]
#slide[

  #text(size: 30pt)[*Foundational Constraints _for_ Expressive Refinements*]

  #v(0.5em)

  #toolbox.side-by-side(columns: (0.05fr, 1.5fr, 1.60fr))[][
    #align(left)[
      #text(0.65em)[
        #my-outline-fsttcs26(6, full: true)
      ]
    ]
  ][
    #figure(image("img/flux-qr.png", width: 95%))
  ]

]
