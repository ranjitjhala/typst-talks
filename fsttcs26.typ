#import "@preview/polylux:0.4.0": *
#import "iowa_crisp.typ": *
#show: crisp

#include "fsttcs26/00-problem.typ"
// #include "fsttcs26/01-approach.typ"
// #include "fsttcs26/02-generate.typ"
// #include "fsttcs26/03-solve.typ"
// #include "fsttcs26/04-results.typ"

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
