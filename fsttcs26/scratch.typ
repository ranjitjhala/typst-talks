#import "@preview/polylux:0.4.0": *
#import "../iowa_crisp.typ": *

#slide[

  = From Refinement Types _to_ CHCs

  #v(1em)

  #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
    #codly(
      highlights: (
        // (line: 3, start: 3, end: 48, fill: yellow),
      ),
    )
    #text(size: 0.75em)[
      ```rust
      fn foreach<F>(
        lo: usize,
        hi: usize,
        f: impl FnMut(usize{v:lo≤v<hi}
      ) {
        let mut i = lo;
        while i < hi {
          f(i);
          i += 1;
        }
      }
      ```
    ]
  ][][
    #align(left)[
      #set text(size: 0.8em)
      #set par(leading: 0.5em)
      *Loop Invariant*\
      `i` : #ty[`usize`]`{`$v$`:` #kv[$kappa(v, l o, h i)$]`}`

      $forall l o, h i.$ \
      #h(0.8em) #kv[$kappa(l o, l o, h i)$] \
      #h(0.8em) $and space forall i.$ \
      #h(1.6em) #kv[$kappa(i, l o, h i)$] $and i < h i ->$ \
      #h(2.4em) $l o <= i < h i$ \
      #h(2.4em) $and$ #kv[$kappa(i + 1, l o, h i)$]
    ]
  ]
]
