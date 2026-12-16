#import "@preview/polylux:0.4.0": *
#import "../iowa_crisp.typ": *

#slide[#my-outline-fsttcs26(4)]

#slide[
  = _Approach_

  Refinement types and Horn Constraints

  #v(1em)

]

#slide[
  = Refinement Types & Horn Constraints

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #figure(image("../img/flex-pipeline-1.png", height: 1.7in))

      #v(1em)

      The Verification Pipeline
    ]
  ]
]

#slide[
  = Refinement Types & Horn Constraints

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #figure(image("../img/flex-pipeline-2.png", height: 1.7in))

      #v(1em)

      The Verification Pipeline
    ]
  ]
]

#slide[
  = Refinement Types _to_ Horn Constraints

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #figure(image("../img/flex-pipeline-3.png", height: 1.7in))

      #v(1em)

      The Verification Pipeline
    ]
  ]
]


#slide[
  #v(-3em)

  = Refinement Types _to_ Horn Constraints

  #v(2.5em)

  #toolbox.side-by-side(columns: (0.05fr, 2fr, 1.5fr))[][
    #figure(image("../img/flex-pipeline-generate.png", height: 1.7in))
  ][
    #align(left)[
      1. Refinement Types

      #hide[2. Horn Constraints]

      #hide[3. Generation]

    ]
  ]
]

#slide[

  #v(-1.8em)

  = #text(1.2em)[Refinement Types]

  #v(3em)

  #exty(size: 2em)[i32][v][0<=v]

  #v(0.8em)

  #text(size: 1.2em)[
    #alternatives[
      #ttgreen[_Base Type_] #h(0.5em) _Value Name_ #h(0.5em) #ttpurple[_Constraint_]
    ][
      #ttgreen[`i32`] values that are #ttpurple[_non-negative_]
    ]
  ]

]

#slide[

  #v(-1.3em)

  = #text(1.2em)[Refinement Types]


  #v(2em)


  #codly(
    highlights: (
      (line: 2, start: 33, end: 44, fill: yellow),
    ),
  )
  #codebox(pad: 0.01fr, size: 1.00em)[
    ```rust

     fn get(self: &Vec<T>, i: usize{i < self.len}) -> &T


    ```
  ]


  #v(0.8em)

  #text(size: 1.2em)[
    *Pre-conditions* via _input_ types
  ]

]

#slide[

  #v(-1.3em)

  = #text(1.2em)[Refinement Types]


  #v(2em)


  #codly(
    highlights: (
      (line: 2, start: 33, end: 48, fill: yellow),
    ),
  )
  #codebox(pad: 0.01fr, size: 1.00em)[
    ```rust

     fn len(self: &Vec<T>) -> usize{v: v == self.len}


    ```
  ]


  #v(0.8em)

  #text(size: 1.2em)[
    *Post-conditions* via _output_ types
  ]

]

#slide[
  = Refinement Types _to_ Horn Constraints

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.05fr, 2fr, 1.5fr))[][
        #figure(image("../img/flex-pipeline-generate.png", height: 1.7in))
      ][
        #align(left)[
          #hide[1. Refinement Types]

          2. Horn Constraints

          #hide[3. Generation]

        ]
      ]
    ]
  ]
]

#slide[
  = Horn Constraints

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #uncover("2-")[
        #text(size: 0.8em)[
          *Variables* $x, y, z, ... in cal(V)$
          #h(1.2em)
          *Lean Term* $t, phi.alt in cal(T)$
          #h(1.2em)
          *#ttblue[$kappa$]-variable* $#ttblue[$kappa$] in cal(K)$
        ]
      ]

      #v(1.0em)

      #text(size: 0.85em)[
        #align(center)[
          #grid(
            columns: (auto, auto, auto),
            column-gutter: (1em, 0.4em),
            row-gutter: 0.6em,
            align: (right + bottom, left + bottom, left + bottom),
            uncover("3-")[*Sorts*],
            uncover("3-")[$b$],
            uncover("3-")[$::= upright("Int") mid(|) upright("Bool") mid(|) upright("BitVec") space n mid(|) dots.c$],

            uncover("4-")[*Atoms*],
            uncover("4-")[$p$],
            uncover("4-")[$::= phi.alt mid(|) #ttblue[$kappa$] (t_1,...,t_n)$],

            uncover("5-")[*Constraints*],
            uncover("5-")[$c$],
            uncover("5-")[$::= p mid(|) c and c mid(|) p -> c mid(|) forall x : b. space c$],

            uncover("6-")[*Horn Constraints*],
            uncover("6-")[$C$],
            uncover("6-")[$::= exists #ttblue[$kappa$]. space c$],
          )
        ]
      ]
    ]
  ]
]

#slide[
  = Refinement Types _to_ Horn Constraints

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.05fr, 2fr, 1.5fr))[][
        #figure(image("../img/flex-pipeline-generate.png", height: 1.7in))
      ][
        #align(left)[
          #hide[1. Refinement Types]

          #hide[2. Horn Constraints]

          3. Generation
        ]
      ]
    ]
  ]
]


#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (
            // (line: 4, start: 3, end: 35, fill: yellow),
          ),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          #v(1em)
          \ // *Closure Type Contract*\
          \ // `f` called on values in `lo..hi`
          \
          \
          \
          \
        ]
      ]
    ]
  ]
]


#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (
            (line: 4, start: 3, end: 35, fill: yellow),
          ),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          #v(1em)
          *Closure Type Contract*\
          `f` called on values in `lo..hi`
          \
          \
          \
          \
        ]
      ]
    ]
  ]
]



#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (
            (line: 6, start: 11, end: 16, fill: yellow),
          ),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          *"Loop Invariant"*\
          `i` : #ty[`usize`]`{`$v$`:` #kv[$kappa(v, l o, h i)$]`}`

          $forall l o, h i.$ \
          #h(0.8em) #kv[$kappa(l o, l o, h i)$] \
          \ // #h(0.8em) $and space forall i.$ \
          \ // #h(1.6em) #kv[$kappa(i, l o, h i)$] $and i < h i ->$ \
          \ // #h(2.4em) $l o <= i < h i$ \
          \ // #h(2.4em) $and$ #hl[#kv[$kappa(i + 1, l o, h i)$]]
        ]
      ]
    ]
  ]
]


#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (
            (line: 7, start: 3, end: 7, fill: yellow),
          ),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          *"Loop Invariant"*\
          `i` : #ty[`usize`]`{`$v$`:` #kv[$kappa(v, l o, h i)$]`}`

          $forall l o, h i.$ \
          #h(0.8em) #kv[$kappa(l o, l o, h i)$] \
          #h(0.8em) #hl[$and space forall i.$] \
          #h(1.6em) #hl[#kv[$kappa(i, l o, h i)$]] $and$ $i < h i$ $->$ \
          \ // #h(2.4em) $l o <= i < h i$ \
          \ // #h(2.4em) $and$ #hl[#kv[$kappa(i + 1, l o, h i)$]]
        ]
      ]
    ]
  ]
]


#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (
            (line: 7, start: 9, end: 14, fill: yellow),
          ),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          *"Loop Invariant"*\
          `i` : #ty[`usize`]`{`$v$`:` #kv[$kappa(v, l o, h i)$]`}`

          $forall l o, h i.$ \
          #h(0.8em) #kv[$kappa(l o, l o, h i)$] \
          #h(0.8em) $and space forall i.$ \
          #h(1.6em) #kv[$kappa(i, l o, h i)$] $and$ #hl[$i < h i$] $->$ \
          \ // #h(2.4em) $l o <= i < h i$ \
          \ // #h(2.4em) $and$ #hl[#kv[$kappa(i + 1, l o, h i)$]]
        ]
      ]
    ]
  ]
]

#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (
            (line: 4, start: 22, end: 34, fill: yellow),
            (line: 8, start: 5, end: 8, fill: yellow),
          ),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          *"Loop Invariant"*\
          `i` : #ty[`usize`]`{`$v$`:` #kv[$kappa(v, l o, h i)$]`}`

          $forall l o, h i.$ \
          #h(0.8em) #kv[$kappa(l o, l o, h i)$] \
          #h(0.8em) $and space forall i.$ \
          #h(1.6em) #kv[$kappa(i, l o, h i)$] $and$ $i < h i$ $->$ \
          #h(2.4em) #hl[$l o <= i < h i$] \
          \ // #h(2.4em) $and$ #hl[#kv[$kappa(i + 1, l o, h i)$]]
        ]
      ]
    ]
  ]
]





#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (
            (line: 9, start: 5, end: 11, fill: yellow),
          ),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          *"Loop Invariant"*\
          `i` : #ty[`usize`]`{`$v$`:` #kv[$kappa(v, l o, h i)$]`}`

          $forall l o, h i.$ \
          #h(0.8em) #kv[$kappa(l o, l o, h i)$] \
          #h(0.8em) $and space forall i.$ \
          #h(1.6em) #kv[$kappa(i, l o, h i)$] $and i < h i ->$ \
          #h(2.4em) $l o <= i < h i$ \
          #h(2.4em) $and$ #hl[#kv[$kappa(i + 1, l o, h i)$]]
        ]
      ]
    ]
  ]
]

#slide[
  = From Refinement Types _to_ CHCs (1/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.6fr, 0.01fr, 1.4fr))[][
        #codly(
          highlights: (),
        )
        #text(size: 0.75em)[
          ```rust
          fn foreach<F>(
            lo: usize,
            hi: usize,
            f: impl FnMut(usize{v:lo≤v<hi})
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
          $forall l o, h i.$ \
          #h(0.8em) #kv[$kappa(l o, l o, h i)$] \
          #h(0.8em) $and space forall i.$ \
          #h(1.6em) #kv[$kappa(i, l o, h i)$] $and i < h i ->$ \
          #h(2.4em) $l o <= i < h i$ \
          #h(2.4em) $and$ #kv[$kappa(i + 1, l o, h i)$]
        ]
      ]
    ]
  ]
]

#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.70em)
          #set par(leading: 0.5em)
          \ // #h(3em)  *Closure Parameter*\
          \ // #h(2.5em)  `j` : #ty[`usize`]`{`$v$`:` #kv[$kappa(v, x, y)$]`}`

          \ // $forall x, y.$ \
          \ // #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $-> j < x and j < y$ \
          \ // #h(0.8em) $and space x < y ->$ \
          \ // #h(1.8em) $forall v. space 0 <= v < x ->$ #kv[$kappa(v, x, y)$] \
          \ // #h(0.8em) $and space x >= y ->$ \
          \ // #h(1.8em) $forall v. space 0 <= v < y ->$ #kv[$kappa(v, x, y)$]
        ]
      ]
    ]
  ]
]

#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (
            (line: 4, start: 14, end: 16, fill: yellow),
          ),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.70em)
          #set par(leading: 0.5em)
          #h(3em)  *Closure Parameter*\
          #h(2.5em)  `j` : #ty[`usize`]`{`#hl[$v : #kv[$kappa(v, x, y)$]$]`}`


          \ // $forall x, y.$ \
          \ // #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $-> j < x and j < y$ \
          \ // #h(0.8em) $and space x < y ->$ \
          \ // #h(1.8em) $forall v. space 0 <= v < x ->$ #kv[$kappa(v, x, y)$] \
          \ // #h(0.8em) $and space x >= y ->$ \
          \ // #h(1.8em) $forall v. space 0 <= v < y ->$ #kv[$kappa(v, x, y)$]
        ]
      ]
    ]
  ]
]

#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (
            (line: 4, start: 25, end: 28, fill: yellow),
            (line: 4, start: 32, end: 35, fill: yellow),
          ),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.70em)
          #set par(leading: 0.5em)
          #h(3em)  *Closure Parameter*\
          #h(2.5em)  `j` : #ty[`usize`]`{`$v : #kv[$kappa(v, x, y)$]$`}`


          $forall x, y.$ \
          #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $->$ #hl[$j < x and j < y$] \
          \ // #h(0.8em) $and space x < y ->$ \
          \ // #h(1.8em) $forall v. space 0 <= v < x ->$ #kv[$kappa(v, x, y)$] \
          \ // #h(0.8em) $and space x >= y ->$ \
          \ // #h(1.8em) $forall v. space 0 <= v < y ->$ #kv[$kappa(v, x, y)$]
        ]
      ]
    ]
  ]
]

#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (
            (line: 5, start: 3, end: 22, fill: yellow),
          ),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.70em)
          #set par(leading: 0.5em)
          #h(3em)  *Closure Parameter*\
          #h(2.5em)  `j` : #ty[`usize`]`{`$v : #kv[$kappa(v, x, y)$]$`}`


          $forall x, y.$ \
          #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $->$ $j < x and j < y$ \
          #h(0.8em) $and space$ #hl[$x < y ->$] \
          \ // #h(1.8em) $forall v. space 0 <= v < x ->$ #kv[$kappa(v, x, y)$] \
          \ // #h(0.8em) $and space x >= y ->$ \
          \ // #h(1.8em) $forall v. space 0 <= v < y ->$ #kv[$kappa(v, x, y)$]
        ]
      ]
    ]
  ]
]


#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (
            (line: 6, start: 5, end: 30, fill: yellow),
          ),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.70em)
          #set par(leading: 0.5em)
          #h(3em)  *Closure Parameter*\
          #h(2.5em)  `j` : #ty[`usize`]`{`$v : #kv[$kappa(v, x, y)$]$`}`


          $forall x, y.$ \
          #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $->$ $j < x and j < y$ \
          #h(0.8em) $and space$ $x < y ->$ \
          #h(1.8em) #hl[$forall v. space 0 <= v < x -> kappa(v, x, y)$] \
          \
          #h(0.5em) *Function Subtyping* `body <: f`
        ]
      ]
    ]
  ]
]

#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (
            (line: 7, start: 5, end: 8, fill: yellow),
          ),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.70em)
          #set par(leading: 0.5em)
          #h(3em)  *Closure Parameter*\
          #h(2.5em)  `j` : #ty[`usize`]`{`$v : #kv[$kappa(v, x, y)$]$`}`


          $forall x, y.$ \
          #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $->$ $j < x and j < y$ \
          #h(0.8em) $and space$ $x < y ->$ \
          #h(1.8em) $forall v. space 0 <= v < x ->$ #kv[$kappa(v, x, y)$] \
          #h(0.8em) #hl[$and space x >= y ->$] \
          \ // #h(1.8em) $forall v. space 0 <= v < y ->$ #kv[$kappa(v, x, y)$]

        ]
      ]
    ]
  ]
]


#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (
            (line: 8, start: 5, end: 30, fill: yellow),
          ),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.70em)
          #set par(leading: 0.5em)
          #h(3em)  *Closure Parameter*\
          #h(2.5em)  `j` : #ty[`usize`]`{`$v : #kv[$kappa(v, x, y)$]$`}`


          $forall x, y.$ \
          #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $->$ $j < x and j < y$ \
          #h(0.8em) $and space$ $x < y ->$ \
          #h(1.8em) $forall v. space 0 <= v < x ->$ #kv[$kappa(v, x, y)$] \
          #h(0.8em) $and space x >= y ->$ \
          #h(1.8em) #hl[$forall v. space 0 <= v < y -> kappa(v, x, y)$] \
        ]
      ]
    ]
  ]
]




#slide[
  = From Refinement Types _to_ CHCs (2/2)

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.01fr, 1.65fr, 1.5fr), gutter: 0.5em)[][
        #codly(
          highlights: (),
        )
        #text(size: 0.66em)[
          ```rust
          fn dot(x: &[f64], y: &[f64]) -> f64
          {
            let mut res = 0.0;
            let body = |j|{res += x[j] * y[j]};
            if x.len() < y.len() {
              for_each(0, x.len(), body);
            } else {
              for_each(0, y.len(), body);
            }
            res
          }
          ```
        ]
      ][
        #align(left)[
          #set text(size: 0.85em)
          #set par(leading: 0.5em)

          $forall x, y.$ \
          #h(0.8em) $forall j. space$ #kv[$kappa(j, x, y)$] $->$ $j < x and j < y$ \
          #h(0.8em) $and space$ $x < y ->$ \
          #h(1.8em) $forall v. space 0 <= v < x ->$ #kv[$kappa(v, x, y)$] \
          #h(0.8em) $and space x >= y ->$ \
          #h(1.8em) $forall v. space 0 <= v < y ->$ #kv[$kappa(v, x, y)$] \
        ]
      ]
    ]
  ]
]

#slide[
  = Refinement Types _to_ Horn Constraints

  #v(0.5em)

  #block(height: 4.6in, width: 100%)[
    #align(center + horizon)[
      #toolbox.side-by-side(columns: (0.05fr, 2fr, 1.5fr))[][
        #figure(image("../img/flex-pipeline-generate.png", height: 1.7in))
      ][
        #align(left)[
          #hide[1. Refinement Types]

          #hide[2. Horn Constraints]

          3. Generation
        ]
      ]
    ]
  ]
]

#slide[#my-outline-fsttcs26(6)]
