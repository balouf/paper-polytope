#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *
#import "@preview/lovelace:0.3.0": line-label

#let vb = math.class("normal", sym.bar.v)
#let wo = math.class("normal", sym.without)
#let hfill-row(..figs) = grid(columns: figs.pos().len(), column-gutter: 1fr, ..figs)
#let qquad-row(..figs) = align(center, grid(columns: figs.pos().len(), column-gutter: 2em, ..figs))
= Supplementary material of #fullref(<sec:general>). <app:general>

== Algorithm of #fullref(<sec:basis-of-the-kernel-of-the-incidence-matrix>). <app:spanning>

Given a surjective-only graph~$G$
with an incidence matrix denoted by~$A$,
@algo:spanning
builds a basis of the kernel of~$A$ as follows.
The algorithm first identifies a spanning tree~$cT$ of~$G$ (Line~#nref(<algo:T>))
and an edge $a in E without cT$ such that
the set $cT union {a}$
contains an odd cycle (Line~#nref(<algo:edgek>)).
Then, for each edge $s in E without (cT union {a})$ (a set of cardinality $d = m - n$),
the algorithm builds (Lines #nref(<algo:vector>)--#nref(<algo:kayakpaddle-cycle2>))
a base vector~$b$ whose support
(i) is either an even cycle or a kayak paddle
and (ii) contains~$s$ and is included into $cT union {a, s}$.
We assume without loss of generality that the graph~$G$ is connected (in addition to being surjective-only). If not, we can apply the algorithm to each connected component separately, and then we embed the obtained vectors to $RR^n$ via zero padding.

#counter(figure.where(kind: "algorithm")).update(0)
#figure(
  kind: "algorithm",
  supplement: [Algorithm],
  algo2e[
    - *Data:* A connected surjective-only compatibility graph~$G = (V, E)$
    - *Result:* A basis $cB$ of the kernel of the incidence matrix~$A$ of $G$
    + $cT <-$ the set of edges of a spanning tree of~$G$ #line-label(<algo:T>)
    + $a <-$ an edge in $E without cT$
      such that $cT union {a}$
      contains an odd cycle
      #line-label(<algo:edgek>)
    + $cB <- emptyset$
    + *for* $s in E without (cT union {a})$ *do*
      + $b <- (0, 0, ..., 0) in RR^m$ #line-label(<algo:vector>)
      + *if* $cT union {a, s}$ _contains an even cycle_ $C_ell$ *then*
        + $c_1,...,c_ell$ $<-$ consecutive edges of $C_ell$
        + *for* $d in {1,...,ell}$ *do*
          + $k <-$ index of $c_d$ in $E$
          + $b_k <- (-1)^d$ #line-label(<algo:cycle>)
      + *else*
        + $cT union {a, s}$ contains a kayak paddle $KP_(ell, r, p)$ with $ell$ odd, $r$ odd, and $p >= 0$
        + $v_i <-$ node connecting the kayak's cycle $C_ell$ to the kayak central path $P_p$
        + $v_j <-$ node connecting the kayak's cycle $C_r$ to the kayak central path $P_p$
        + $c_1,...,c_ell$ $<-$ consecutive edges of $C_ell$, starting and ending at node $v_i$
        + *for* $d in {1,...,ell}$ *do*
          + $k <-$ index of $c_d$ in $E$
          + $b_k <- (-1)^d$ #line-label(<algo:kayakpaddle-cycle1>)
        + $c_1,...,c_p$ $<-$ consecutive edges of $P_p$, starting at node $v_i$ and ending at node $v_j$
        + *for* $d in {1,...,p}$ *do*
          + $k <-$ index of $c_d$ in $E$
          + $b_k <- 2(-1)^(d+1)$ #line-label(<algo:path>)
        + $c_1,...,c_r$ $<-$ consecutive edges of $C_r$, starting and ending at node $v_j$
        + *for* $d in {1,...,r}$ *do*
          + $k <-$ index of $c_d$ in $E$
          + $b_k <- (-1)^(d+p+1)$ #line-label(<algo:kayakpaddle-cycle2>)
      + $cB <- cB union {b}$
    + *return* $cB$
  ],
  caption: [Construction of a basis of the kernel of the incidence matrix~$A$ of the compatibility graph~$G$. This algorithm was initially introduced by @D73[Section~3] to build a basis of the eigenspace associated with the eigenvalue $-2$ of the adjacency matrix of a line graph
    (i.e., a graph whose nodes and edges represent, respectively, the edges and their incidence relations in another graph).],
) <algo:spanning-full>

We now verify that @algo:spanning terminates and yields the desired result.

#prop[
  @algo:spanning terminates and returns a basis of the kernel of the incidence matrix~$A$ of the compatibility graph~$G$.
] <prop:spanning>

#proof[
  The proof is based mainly on the notion of _cycle space_ in a graph.
  We briefly summarize the concepts
  that are useful to understand the proof (see @D05[Section~1.9] for details).

  A _spanning subgraph_ of a graph~$G=(V, E)$ is a subgraph $G^∘ =(V, E^∘)$ with $E^∘ subset.eq E$.
  Importantly, $G$ and $G^∘$ have the same set of nodes.
  A subgraph is _Eulerian_ if every vertex has an even degree (possibly zero). In particular, if $E^∘$ is a set of edges that form a cycle in~$G$, then the graph $(V, E^∘)$ is Eulerian. The _cycle space_ of $G$ is the vector space made of all Eulerian spanning subgraphs of $G$, using the symmetric difference of the edge sets for addition and the two-element field for scalar multiplication.
  Equivalently, the cycle space can be described
  as a vector space of the finite field $ZZ \/ 2 ZZ$:
  each vector $g = (g_1, g_2, ..., g_m)$ in this vector space
  satisfies $sum_(k in E_i) g_k = 0$ (modulo 2) for each $i in V$,
  and the addition and multiplication
  are the usual operations in $ZZ \/ 2 ZZ$.
  For example, if $G$ is the codomino graph of @fig:codomino-kernel,
  the spanning subgraphs $G_1$, $G_2$, and $G_3$ of $G$ with edge sets
  $E_1 = { {1, 2}, {1, 6}, {2, 3}, {3, 4}, {4, 5}, {5, 6 } }$,
  $E_2 = { {2, 3}, {2, 6}, {3, 5}, {5, 6} }$, and $E_3 = { {1, 2}, {1, 6}, {2, 6} }$, respectively,
  belong to the cycle space of~$G$.
  The edge set of the addition $G_1 + G_2$
  is the set ${ {1, 2}, {1, 6}, {2, 6}, {3, 4}, {3, 5}, {4, 5} }$
  of edges that are either in $E_1$ or in $E_2$, but not in both.
  Similarly, the edge set of $G_1 + G_3$ is ${{2, 3}, {2, 6}, {3, 4}, {4, 5}, {5, 6 }}$, and
  the edge set of $G_2 + G_3$ is ${ {1, 2}, {1, 6}, {2, 3}, {3, 5}, {5, 6 } }$.
  One can verify that
  ${G_1, G_2, G_3}$ forms a basis of the cycle space of~$G$.
  Importantly, in general, the dimension of the cycle space is $m-n+1$.

  *@algo:spanning terminates.*
  We first prove the existence of edge~$a$
  defined on Line~#nref(<algo:edgek>) of @algo:spanning.
  By definition of a spanning tree, $cT$ contains $n-1$ edges and,
  for each edge $a in E without cT$,
  $cT union {a}$ contains a unique cycle.
  The $m - n + 1 = |E without cT|$ cycles thus obtained are independent
  in the sense that each cycle contains at least one edge ($a$)
  that is not contained in the other cycles.
  Therefore, these $m - n + 1$ cycles form a basis of the cycle space of~$G$.
  Since a linear combination of even cycles
  cannot produce a subgraph consisting of a single odd cycle#footnote[A linear combination of even cycles may produce a subgraph consisting of an even number of disjoint odd cycles, as illustrated by $G_1+G_2$ in the example above, but not a subgraph consisting of one odd cycle. Indeed, the symmetric difference of two edge sets contains an even number of edges if both edge sets contain an even number of edges.],
  and since $G$ contains an odd cycle (as it is non-bipartite),
  then at least one of the $m - n + 1$ basis cycles is odd.

  We now verify that,
  for each $s in E without (cT union {a})$,
  $cT union {a, s}$
  contains either (i) an even cycle $C_ell$
  or (ii) a kayak paddle $KP_(ell, r, p)$ with two odd cycles.
  By construction, $cT union {a}$ contains
  a unique cycle~$C_r$,
  which is odd,
  and $cT union {s}$
  contains a unique cycle~$C_ell$.
  $cT union {a, s}$
  contains both $C_r$ and $C_ell$.
  We now proceed by elimination:
  - If $C_ell$ is even,
    then $C_ell$ is an even cycle
    included into $cT union {a, s}$,
    and we are in case~(i).
  - If $C_ell$ is odd
    and shares at least one edge with $C_r$,
    then the symmetric difference
    of $C_r$ and $C_ell$ is an even cycle,
    and it is again included
    into $cT union {a, s}$,
    so we are again in case~(i).
  - If $C_ell$ is odd
    and $C_r$ and $C_ell$ have no edge in common,
    then we are in case~(ii).

  *@algo:spanning returns the correct result.*
  We finally prove that
  the family $cB$ returned by @algo:spanning:
  (i) has cardinality $m - n$,
  (ii) is linearly independent,
  and (iii) is included into the kernel of~$A$.
  We prove each item one after another:
  #statements[
    + The family~$cB$ has cardinality~$m - n$:
      It suffices to observe that $cB$ has same cardinality as $E without (cT union {a})$,
      which we already mentioned has cardinality $m - n$.
    + The family~$cB$ is linearly independent:
      For each $s in E without (cT union {a})$,
      the basis vector constructed from edge~$s$
      is the only vector in~$cB$ whose support contains this edge.
    + The family~$cB$ is included into the kernel of~$A$:
      Let $b in cB$.
      Our goal is to prove that $b$ belongs to the kernel of~$A$,
      i.e., that $sum_(k in E_i) b_k = 0$ for each $i in V$.
      First observe that, for each $i in V$, we have
      $sum_(k in E_i) b_k = sum_(k in E_i inter S) b_k$,
      where $S$ is the support of the vector~$b$.
      In particular, we have immediately $sum_(k in E_i) b_k = 0$
      for each $i in V$ such that $E_i inter S = emptyset$.
      Now consider a node $i in V$ such that $E_i inter S != emptyset$.
      We make a case disjunction depending on the support~$S$ of~$b$:
      - If $S$ is an even cycle~$C_ell$,
        then $E_i inter S = {k_1, k_2}$,
        where $k_1$ and $k_2$ are two consecutive edges of the cycle~$C_ell$.
        Line~#nref(<algo:cycle>) in the algorithm implies that
        $b_(k_1) = - b_(k_2) in {1, -1}$.
        It follows that $sum_(k in E_i) b_k = b_(k_1) + b_(k_2) = 0$.
      - If $S$ is a kayak paddle $KP_(ell, r, p)$
        with odd cycles $C_ell$ and $C_r$ and central path~$P_p$, $p in NN$,
        we again distinguish several cases:
        / Node~$i$ does not belong to the central path#":": If $E_i inter S subset.eq C_ell$ or $E_i inter S subset.eq C_r$,
          we conclude as before.
        / Node~$i$ does not belong to a cycle#":": If $E_i inter S subset.eq P_p$,
          then $E_i inter S = {k_1, k_2}$
          where $k_1$ and $k_2$ are two consecutive edges of the path~$P_p$.
          Line~#nref(<algo:path>) of the algorithm implies
          that $b_(k_1) = - b_(k_2) in {2, -2}$.
          It follows that
          $sum_(k in E_i) b_k = b_(k_1) + b_(k_2) = 0$.
        / Node~$i$ belongs to a cycle and the central path#":": The only remaining case is
          when $E_i inter S$ intersects several sets among~$C_ell$, $C_r$, and $P_p$.
          If $p = 0$, that is, if the central path is the node~$i$, then $E_i inter S = {k_1, k_2, k_3, k_4}$,
          where~$k_1$ and~$k_2$ (resp.~$k_3$ and~$k_4$)
          are two consecutive edges in $C_ell$ (resp. $C_r$).
          Lines~#nref(<algo:kayakpaddle-cycle1>) and #nref(<algo:kayakpaddle-cycle2>)
          yield $b_(k_1) = b_(k_2) = -1$ and $b_(k_3) = b_(k_4) = 1$,
          which implies that
          $sum_(k in E_i) b_k = b_(k_1) + b_(k_2) + b_(k_3) + b_(k_4) = 0$.
          If $p >= 1$, then $E_i inter S = {k_1, k_2, k_3}$,
          where $k_1$ and $k_2$ are two consecutive edges of either $C_ell$ or $C_r$,
          and $k_3$ is an edge in $P_p$.
          Lines~#nref(<algo:kayakpaddle-cycle1>),
          #nref(<algo:path>),
          and #nref(<algo:kayakpaddle-cycle2>)
          of the algorithm imply that $b_(k_1) = b_(k_2) in {1, -1}$
          and that $b_(k_3) = -2 b_(k_1)$,
          so that we conclude again that the desired sum is zero.
  ]
]

#cref(<fig:triamond-kernel>, <fig:codomino-kernel>) show possible runs of @algo:spanning on the triamond and codomino graphs, which both have a two-dimensional kernel.  Note that the basis is not unique and depends on our choice of the spanning tree $cT$ and the augmenting edge $a$ (see Lines~#nref(<algo:T>) and~#nref(<algo:edgek>) in @algo:spanning).

#let legend-entry(style, body) = {
  box(move(dy: -0.25em, line(length: 0.6cm, stroke: style)))
  box(inset: 0.3333em, body)
}
#subfig(
  columns: (1fr,),
  align(center, block(stroke: 0.4pt, inset: (x: 2pt), grid(columns: 2, align: left,
    legend-entry(spanner)[Spanning tree~$cT$],
    legend-entry(extra)[Augmenting edge~$a$],
    legend-entry(k1)[First kernel vector],
    legend-entry(k2)[Second kernel vector],
  ))),
  hfill-row(
  [#figure(graph({
    let P = place-nodes(threefan, d: 1.7)
    nodes(P)
    edge(P, 1, 5, style: spanner)
    edge(P, 4, 3, style: extra, label: $a$, side: "right")
    edge(P, 2, 4, style: spanner)
    edge(P, 5, 2, style: spanner)
    edge(P, 2, 3, style: spanner)
    edge(P, 1, 2, style: k1, label: $s_1$, side: "above")
    edge(P, 5, 4, style: k2, label: $s_2$, side: "above")
  }), caption: [Construction A.]) <fig:triamond-kernel-a>],
  [#figure(graph({
    let P = place-nodes(threefan, d: 1.7)
    nodes(P)
    edge(P, 1, 2, style: k1, label: $1$, side: "above")
    edge(P, 1, 5, style: k1, label: $-1$, side: "left")
    edge(P, 2, 5, style: k1, label: $1$, side: "left")
    edge(P, 2, 3, style: k1, label: $-1$, side: "above")
    edge(P, 2, 4, style: k1, label: $-1$, side: "right")
    edge(P, 3, 4, style: k1, label: $1$, side: "right")
    edge(P, 5, 4, label: $0$, side: "above")
  }), caption: [First vector for A ($KP_(3, 3, 0)$).]) <fig:triamond-kernel-b>],
  [#figure(graph({
    let P = place-nodes(threefan, d: 1.7)
    nodes(P)
    edge(P, 1, 2, label: $0$, side: "above")
    edge(P, 1, 5, label: $0$, side: "left")
    edge(P, 2, 4, label: $0$, side: "right")
    edge(P, 5, 4, style: k2, label: $1$, side: "above")
    edge(P, 5, 2, style: k2, label: $-1$, side: "left")
    edge(P, 3, 2, style: k2, label: $1$, side: "above")
    edge(P, 3, 4, style: k2, label: $-1$, side: "right")
  }), caption: [Second vector for A ($cC_4$).]) <fig:triamond-kernel-c>],
  ),
  hfill-row(
  [#figure(graph({
    let P = place-nodes(threefan, d: 1.7)
    nodes(P)
    edge(P, 1, 2, style: spanner)
    edge(P, 2, 3, style: spanner)
    edge(P, 3, 4, style: spanner)
    edge(P, 4, 5, style: spanner)
    edge(P, 1, 5, style: extra, label: $a$, side: "left")
    edge(P, 2, 4, style: k1, label: $s_1$, side: "right")
    edge(P, 2, 5, style: k2, label: $s_2$, side: "left")
  }), caption: [Construction B.]) <fig:triamond-kernel-d>],
  [#figure(graph({
    let P = place-nodes(threefan, d: 1.7)
    nodes(P)
    edge(P, 1, 2, style: k1, label: $-1$, side: "above")
    edge(P, 1, 5, style: k1, label: $1$, side: "left")
    edge(P, 2, 4, style: k1, label: $1$, side: "right")
    edge(P, 5, 4, style: k1, label: $-1$, side: "above")
    edge(P, 2, 5, label: $0$, side: "left")
    edge(P, 2, 3, label: $0$, side: "above")
    edge(P, 3, 4, label: $0$, side: "right")
  }), caption: [First vector for B ($cC_4$).]) <fig:triamond-kernel-e>],
  [#figure(graph({
    let P = place-nodes(threefan, d: 1.7)
    nodes(P)
    edge(P, 1, 2, label: $0$, side: "above")
    edge(P, 1, 5, label: $0$, side: "left")
    edge(P, 2, 4, label: $0$, side: "right")
    edge(P, 5, 4, style: k2, label: $-1$, side: "above")
    edge(P, 5, 2, style: k2, label: $1$, side: "left")
    edge(P, 3, 2, style: k2, label: $-1$, side: "above")
    edge(P, 3, 4, style: k2, label: $1$, side: "right")
  }), caption: [Second vector for B ($cC_4$).]) <fig:triamond-kernel-f>],
  ),
  caption: [
    Two possible constructions of a kernel basis for the triamond graph.
    Construction~A yields the basis vectors
    $b_1 = (1, -1, -1, -1, 1, 1, 0)$
    and $b_2 = (0, 0, 1, 0, -1, -1, 1)$.
    Construction~B yields the basis vectors
    $b_1 = (-1, 1, 0, 1, 0, 0, -1)$
    and $b_2 = (0, 0, -1, 0, 1, 1, -1)$.
  ],
  label: <fig:triamond-kernel>,
)

#subfig(
  columns: (1fr,),
  hfill-row(
  [#figure(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 6, style: spanner)
    edge(P, 2, 6, style: spanner)
    edge(P, 5, 6, style: spanner, label: hide[0], side: "below")
    edge(P, 3, 5, style: spanner)
    edge(P, 4, 5, style: spanner)
    edge(P, 3, 4, style: extra, label: $a$, side: "above")
    edge(P, 1, 2, style: k1, label: $s_1$, side: "above")
    edge(P, 2, 3, style: k2, label: $s_2$, side: "above")
  }), caption: [Construction A.]) <fig:codomino-kernel-a>],
  [#figure(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 2, style: k1, label: $1$, side: "above")
    edge(P, 6, 2, style: k1, label: $-1$, side: "right", shift: (-.1, 0))
    edge(P, 1, 6, style: k1, label: $-1$, side: "below", shift: (-.1, 0))
    edge(P, 5, 6, style: k1, label: $2$, side: "below")
    edge(P, 4, 3, style: k1, label: $1$, side: "above")
    edge(P, 4, 5, style: k1, label: $-1$, side: "below", shift: (.1, 0))
    edge(P, 5, 3, style: k1, label: $-1$, side: "left", shift: (.1, 0))
    edge(P, 2, 3, label: $0$, side: "above")
  }), caption: [First vector for A ($KP_(3, 3, 1)$).]) <fig:codomino-kernel-b>],
  [#figure(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 6, label: $0$, side: "below")
    edge(P, 1, 2, label: $0$, side: "above")
    edge(P, 4, 3, label: $0$, side: "above")
    edge(P, 4, 5, label: $0$, side: "below")
    edge(P, 2, 3, style: k2, label: $1$, side: "above")
    edge(P, 5, 3, style: k2, label: $-1$, side: "left", shift: (.1, 0))
    edge(P, 6, 2, style: k2, label: $-1$, side: "right", shift: (-.1, 0))
    edge(P, 6, 5, style: k2, label: $1$, side: "below")
  }), caption: [Second vector for A ($cC_4$).]) <fig:codomino-kernel-c>],
  ),
  hfill-row(
  [#figure(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 2, style: spanner)
    edge(P, 2, 3, style: spanner)
    edge(P, 3, 4, style: spanner)
    edge(P, 4, 5, style: spanner)
    edge(P, 6, 5, style: spanner, label: hide[0], side: "below")
    edge(P, 3, 5, style: extra, label: $a$, side: "left")
    edge(P, 1, 6, style: k1, label: $s_1$, side: "below")
    edge(P, 2, 6, style: k2, label: $s_2$, side: "right")
  }), caption: [Construction B.]) <fig:codomino-kernel-d>],
  [#figure(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 2, style: k1, label: $-1$, side: "above")
    edge(P, 2, 3, style: k1, label: $1$, side: "above")
    edge(P, 3, 4, style: k1, label: $-1$, side: "above", shift: (.1, 0))
    edge(P, 4, 5, style: k1, label: $1$, side: "below")
    edge(P, 5, 6, style: k1, label: $-1$, side: "below", shift: (-.1, 0))
    edge(P, 6, 1, style: k1, label: $1$, side: "below")
    edge(P, 2, 6, label: $0$, side: "right")
    edge(P, 5, 3, label: $0$, side: "left")
  }), caption: [First vector for B ($cC_6$).]) <fig:codomino-kernel-e>],
  [#figure(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 6, label: $0$, side: "below")
    edge(P, 1, 2, label: $0$, side: "above")
    edge(P, 4, 3, label: $0$, side: "above")
    edge(P, 4, 5, label: $0$, side: "below")
    edge(P, 2, 3, style: k2, label: $-1$, side: "above")
    edge(P, 5, 3, style: k2, label: $1$, side: "left")
    edge(P, 6, 2, style: k2, label: $1$, side: "right")
    edge(P, 6, 5, style: k2, label: $-1$, side: "below")
  }), caption: [Second vector for B ($cC_4$).]) <fig:codomino-kernel-f>],
  ),
  caption: [
    Two possible constructions of a kernel basis for the codomino graph.
    Construction~A yields the vectors
    $b_1 = (1, -1, 0, -1, 1, -1, -1, 2)$
    and $b_2 = (0, 0, 1, -1, 0, -1, 0, 1)$.
    Construction~B yields the vectors
    $b_1 = (-1, 1, 1, 0, -1, 0, 1, -1)$
    and $b_2 = (0, 0, -1, 1, 0, 1, 0, -1)$.
  ],
  label: <fig:codomino-kernel>,
)

== Proof of @prop:vertex in #fullref(<sec:poly-vertex>) (borrowed from~@CS22). <app:prop-vertex>
We prove that the negations of #nref(<cond:vertex-1>) and #nref(<cond:vertex-2>) are equivalent.
Let $A^star$ denote the incidence matrix of~$G^star$.

By @def:vertex, if $mu$ is not a vertex of $Lann$, there exist $z_1, z_2 in Lann wo {mu}$ and $0<theta<1$ such that $mu=theta z_1+(1-theta)z_2$. The coordinates of the vectors $z_1$ and $z_2$ are non-negative, so this equality implies that their supports are included into the support $E^star$ of the vector~$mu$. In particular, if $tilde(mu)$ and $tilde(z)_1$ denote the restrictions of $mu$ and $z_1$ to coordinates in $E^star$, respectively, then $A^star tilde(mu) = A mu = lambda = A z_1 = A^star thin tilde(z)_1$ with $tilde(mu) != tilde(z)_1$, which means that $G^star=(V, E^star)$ is not injective.

Conversely, if $G^star$ is not injective, there exists a non-zero vector $tilde(z)$ in $RR^(|E^star|)$ such that $A^star thin tilde(z)= 0$. If we embed $tilde(z)$ into $RR^(|E|)$ with zero-padding, we obtain a non-zero vector~$z$ such that $A z = 0$, and whose support is included into that of the vector~$mu$. This implies that there exists $epsilon>0$ such that both $mu-epsilon z$ and $mu+epsilon z$ belong to $Lann$. The convex combination $mu=1/2 (mu-epsilon z) + 1/2 (mu+epsilon z)$ proves that the vector~$mu$ is not a vertex of $Lann$.

The last part directly derives from #cref(<cond:dimensions-2>, <cond:dimensions-5>) in @prop:dimensions.
#h(1fr) #Halmos

== Additional examples and results for #fullref(<sec:poly-vertex>). <app:facets>

Following @prop:vertex, the bijectivity of a vertex is determined by the number of its coordinates that are positive in edge coordinates, that is, by the cardinality of the set of edges that form its support.
Recall that the $d$-dimensional polytope $Lann$ is actually characterized by the $m$ inequalities $mu_k >= 0$ for each $k in E$. In particular, this polytope has at most $m$ facets, one for each inequality, but it typically has fewer. Indeed, some inequalities may be redundant and/or not tight, in a sense that will be defined in @def:inequalities below. For example, by looking more closely at the general solution obtained for the diamond graph in @fig:diamond, we conclude that:
- The inequality $mu_(2, 3) >= 0$ is satisfied trivially by every vector $mu in La$,
  as we have $mu_(2, 3)=beta > 0$.
  Therefore, this inequality
  does not define a facet of $Lann$.
- If $lambda_1 macron(lambda)_2<macron(lambda)_3 lambda_4$,
  the inequality $mu_(1,2) >= 0$
  supersedes the inequality $mu_(3,4) >= 0$,
  and conversely.
  If $lambda_1 macron(lambda)_2 = macron(lambda)_3 lambda_4$,
  these two inequalities are equivalent.
  In both cases, the inequalities $mu_(1,2) >= 0$ and $mu_(3,4) >= 0$
  lead to a single facet of $Lann$.
- If $lambda_1 macron(lambda)_3 < macron(lambda)_2 lambda_4$, the inequality $mu_(1,3) >= 0$ supersedes the inequality $mu_(2,4) >= 0$, and conversely. If $lambda_1 macron(lambda)_3 = macron(lambda)_2 lambda_4$,
  these two inequalities are equivalent.
  In both cases, the inequalities $mu_(1,3) >= 0$ and $mu_(2,4) >= 0$
  lead to a single facet of $Lann$.
#repeated(<fig:diamond>, caption: [Matching rates in the diamond graph with the normalization $lambda_1+lambda_4=1/2$. $2 beta = lambda_2+lambda_3 - 1/2$ is the difference between the arrival rates of ${2, 3}$ and ${1, 4}$.
  $macron(lambda)_2= lambda_2 - beta$ and $macron(lambda)_3= lambda_3 - beta$ represent the residual rates that classes~$2$ and~$3$ can provide to classes~$1$ and~$4$.])[
  #graph({
    let P = place-nodes(bifan, d: 2.5)
    nodes(P)
    edge(P, 1, 2, label: $2 lambda_1 macron(lambda)_2+alpha$, side: "above", sloped: true)
    edge(P, 1, 3, label: $2 lambda_1 macron(lambda)_3-alpha$, side: "below", sloped: true)
    edge(P, 2, 4, label: $2 macron(lambda)_2 lambda_4-alpha$, side: "above", sloped: true)
    edge(P, 4, 3, label: $2 macron(lambda)_3 lambda_4+alpha$, side: "below", sloped: true)
    edge(P, 2, 3, label: $beta$, side: "right")
  })
]
All in all, the $1$-dimensional convex polytope~$Lann$ associated with the diamond graph of @fig:diamond has two facets, even if it is defined by five inequalities.
@def:inequalities below will help us relate these notions to the number of zero coordinates of the vertices of the convex polytope~$Lann$.

#dfn(name: [Adapted from @BP83 @Z95])[
  Let $k in E$.
  #statements[
    + The inequality $mu_k >= 0$ is said to be _tight_ if there exists a vector $mu in Lann$ such that $mu_k=0$, in which case we also say that this inequality is tight for the vector~$mu$.
    + The inequality $mu_k >= 0$ is said to be _redundant_ if removing this inequality does not change the polytope $Lann$, in the sense that
      #nonum($ Lann = {mu in RR^m: A mu = lambda #math-text[ and ] mu_ell >= 0 #math-text[ for each ] ell in E without {k}}. $)
      Otherwise, this inequality
      is called _irredundant_.
    + The matching problem $(G, lambda)$ is called _essential_ if all tight inequalities are irredundant.
    + The polytope $Lann$ is said to be _simple_ if every vertex of $Lann$ belongs to exactly $d$ facets, which is the minimal number of facets a vertex belongs to.
  ]
] <def:inequalities>

Importantly, the number of positive coordinates of a vertex~$mu$ (considered in @coro:achievable) is the number of inequalities that are not tight for this vertex. More generally, @def:inequalities has the following intuitive interpretation. An inequality is tight if the convex polytope~$Lann$ intersects the hyperplane obtained by transforming this inequality into an equality. Non-tight inequalities are "useless" (and redundant) because they are never satisfied as equalities by any vector in~$Lann$. The matching problem $(G, lambda)$ is essential if each tight inequality defines a distinct facet of the convex polytope~$Lann$. Under this condition, the number of facets that contain a vertex is equal to the number of inequalities that are tight for this vertex. In particular, as we will see in @prop:simple, if the matching problem $(G, lambda)$ is essential and the polytope $Lann$ is simple, then every vertex satisfies exactly $d$ (tight) inequalities as equalities, which means that this vertex has $d$ zero coordinates, and therefore $n = m - d$ positive coordinates, so that this vertex is bijective.

All these notions are illustrated in
#cref(<ex:essential>, <ex:non-essential>, <ex:non-simple>)
below, which show in particular that a matching problem $(G, lambda)$ may be essential even if the polytope $Lann$ is not simple, and conversely.
Consistently with the discussion above on @fig:diamond,
these examples use a kernel basis to verify effortlessly whether an inequality is tight and/or irredundant.

#exa(name: [Essential matching problem])[
  @fig:codomino-simple considers a codomino graph with the vector of arrival rates $lambda =(4, 5, 3, 2, 3, 5)$.
  A particular solution to~@eq:system
  is $mu^∘ = (2, 2, 1, 2, 1, 1, 1, 1) in RR^8$,
  and the basis of $ker(A)$ consists of the vectors
  $b_1 = (-1, 1, 1, 0, -1, 0, 1, -1)$
  and $b_2 = (0, 0, -1, 1, 0, 1, 0, -1)$
  obtained in construction~B
  of @fig:codomino-kernel.
  The generic solution to~@eq:system
  is shown in @fig:codomino-general.

  The inequalities are listed in @tab:essential.
  The 2-dimensional polytope~$Lann$,
  shown in @fig:codomino-simple-polytope in kernel basis,
  is characterized by five tight inequalities which are also irredundant:
  #nonum($ -1 &<= alpha_1 <= 1,
    &#h(4em) alpha_2 &>= -1,
    &#h(4em) alpha_1 - alpha_2 &>= -1,
    &#h(4em) alpha_1 + alpha_2 &<= 1. $)
  The matching problem $(G, lambda)$
  is essential.
  In kernel basis,
  the vertices of
  the convex polytope~$Lann$ are
  $(0, 1)$, $(-1, 0)$, $(1, 0)$,
  $(-1, -1)$, and $(1, -1)$,
  and we can verify on @fig:codomino-simple-polytope
  that each vertex belongs to exactly 2 facets.
  Therefore $Lann$ is simple (more generally, all 2-dimensional polytopes are simple).
  All in all, each vertex of $Lann$ has 2 zero coordinates and 6 positive coordinates in edge coordinates, so that this vertex is bijective.
  These vertices are represented
  in edge basis in #cref(<fig:ys1>, <fig:ys2>, <fig:ys3>, <fig:ys4>, <fig:ys5>).
] <ex:essential>

#let ineq-table(..rows) = table(
  columns: 4,
  stroke: 0.4pt,
  inset: (x: 6pt, y: 3pt),
  align: center + horizon,
  [Edge basis], [Kernel basis], [Tight?], [Irredundant?],
  ..rows,
)
#let tnode(p, body, anchor: "center", shift: (0, 0), color: black) = cetz.draw.content(
  (p.at(0) + shift.at(0), p.at(1) + shift.at(1)), text(fill: color, body),
  anchor: anchor, padding: 0.1176)
#let arrow-line(a, b, paint: black) = cetz.draw.line(a, b,
  stroke: (paint: paint, thickness: 0.4pt),
  mark: (end: "straight", stroke: (paint: paint, thickness: 0.4pt)))
#let unscaled(style, s) = style + (thickness: style.thickness / s)

#subfig(
  columns: (1fr,),
  align(center)[#figure(ineq-table(
    $mu_(1,2) >= 0$, $alpha_1 <= 2$, xmark, xmark,
    $mu_(1,6) >= 0$, $alpha_1 >= -2$, xmark, xmark,
    $mu_(2,3) >= 0$, $alpha_1 - alpha_2 >= -1$, cmark, cmark,
    $mu_(2,6) >= 0$, $alpha_2 >= -2$, xmark, xmark,
    $mu_(3,4) >= 0$, $alpha_1 <= 1$, cmark, cmark,
    $mu_(3,5) >= 0$, $alpha_2 >= -1$, cmark, cmark,
    $mu_(4,5) >= 0$, $alpha_1 >= -1$, cmark, cmark,
    $mu_(5,6) >= 0$, $alpha_1 + alpha_2 <= 1$, cmark, cmark,
  ), kind: image, caption: [Inequalities.]) <tab:essential>],
  qquad-row(
    [#figure(graph({
      let P = place-nodes(codomino, d: 2.4)
      nodes(P)
      edge(P, 1, 2, label: $2 - alpha_1$, side: "above", sloped: true)
      edge(P, 1, 6, label: $2 + alpha_1$, side: "below", sloped: true)
      edge(P, 2, 3, label: $1 + alpha_1 - alpha_2$, side: "above")
      edge(P, 2, 6, label: $2 + alpha_2$, side: "above", sloped: true)
      edge(P, 3, 4, label: $1 - alpha_1$, side: "above", sloped: true)
      edge(P, 5, 3, label: $1 + alpha_2$, side: "above", sloped: true)
      edge(P, 4, 5, label: $1 + alpha_1$, side: "below", sloped: true)
      edge(P, 5, 6, label: $1 - alpha_1 - alpha_2$, side: "below")
    }), caption: [Generic solution to~@eq:system.]) <fig:codomino-general>],
    [#figure(graph({
      let S(p) = sc(p, 1.3)
      arrow-line(S((-1.5, 0)), S((1.5, 0)))
      tnode(S((1.5, 0)), $alpha_1$, anchor: "west")
      arrow-line(S((0, -1.3)), S((0, 1.3)))
      tnode(S((0, 1.3)), $alpha_2$, anchor: "south")
      tnode((0, 0), [0], anchor: "north-east")
      let (v1, v2, v3, v4, v5) = ((-1, -1), (-1, 0), (0, 1), (1, 0), (1, -1)).map(S)
      cetz.draw.line(v1, v2, v3, v4, v5, close: true,
        stroke: (paint: tikz-blue, thickness: 1.2pt), fill: tikz-blue.transparentize(80%))
      tnode(v1, $(-1, -1)$, anchor: "north", color: tikz-orange)
      tnode(v3, $(0, 1)$, anchor: "west", shift: S((0, .1)), color: tikz-orange)
      tnode(v2, $(-1, 0)$, anchor: "south-east", shift: S((.12, .1)), color: tikz-orange)
      tnode(v4, $(1, 0)$, anchor: "south-west", shift: S((-.12, .1)), color: tikz-orange)
      tnode(v5, $(1, -1)$, anchor: "north", color: tikz-orange)
      for v in (v1, v2, v3, v4, v5) { vertex-dot(v, fill: tikz-orange) }
    }), caption: [Polytope $Lann$ in kernel basis.]) <fig:codomino-simple-polytope>],
  ),
  hfill-row(
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 2, style: k2, label: $2$, side: "above")
      edge(P, 1, 6, style: k2, label: $2$, side: "below")
      edge(P, 2, 3, label: $0$, side: "above")
      edge(P, 2, 6, style: k2, label: $3$, side: "right")
      edge(P, 3, 4, style: k2, label: $1$, side: "above")
      edge(P, 3, 5, style: k2, label: $2$, side: "left")
      edge(P, 4, 5, style: k2, label: $1$, side: "below")
      edge(P, 5, 6, label: $0$, side: "below")
    }), caption: [Edge coordinates of $(0, 1)$.]) <fig:ys1>],
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 6, style: k2, label: $1$, side: "below")
      edge(P, 1, 2, style: k2, label: $3$, side: "above")
      edge(P, 4, 3, style: k2, label: $2$, side: "above")
      edge(P, 4, 5, label: $0$, side: "below")
      edge(P, 2, 3, label: $0$, side: "above")
      edge(P, 5, 3, style: k2, label: $1$, side: "left")
      edge(P, 6, 2, style: k2, label: $2$, side: "right")
      edge(P, 6, 5, style: k2, label: $2$, side: "below")
    }), caption: [Edge coordinates of $(-1, 0)$.]) <fig:ys2>],
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 2, style: k2, label: $1$, side: "above")
      edge(P, 1, 6, style: k2, label: $3$, side: "below")
      edge(P, 2, 3, style: k2, label: $2$, side: "above")
      edge(P, 2, 6, style: k2, label: $2$, side: "right")
      edge(P, 3, 4, label: $0$, side: "above")
      edge(P, 3, 5, style: k2, label: $1$, side: "left")
      edge(P, 4, 5, style: k2, label: $2$, side: "below")
      edge(P, 5, 6, label: $0$, side: "below")
    }), caption: [Edge coordinates of $(1, 0)$.]) <fig:ys3>],
  ),
  qquad-row(
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 6, style: k2, label: $1$, side: "below")
      edge(P, 1, 2, style: k2, label: $3$, side: "above")
      edge(P, 4, 3, style: k2, label: $2$, side: "above")
      edge(P, 4, 5, label: $0$, side: "below")
      edge(P, 2, 3, style: k2, label: $1$, side: "above")
      edge(P, 5, 3, label: $0$, side: "left")
      edge(P, 6, 2, style: k2, label: $1$, side: "right")
      edge(P, 6, 5, style: k2, label: $3$, side: "below")
      spacer((P.at("1").at(0) - .4, P.at("1").at(1)))
      spacer((P.at("4").at(0) + .4, P.at("4").at(1)))
    }), caption: [Edge coordinates of $(-1, -1)$.]) <fig:ys4>],
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 2, style: k2, label: $1$, side: "above")
      edge(P, 1, 6, style: k2, label: $3$, side: "below")
      edge(P, 2, 3, style: k2, label: $3$, side: "above")
      edge(P, 2, 6, style: k2, label: $1$, side: "right")
      edge(P, 3, 4, label: $0$, side: "above")
      edge(P, 3, 5, label: $0$, side: "left")
      edge(P, 4, 5, style: k2, label: $2$, side: "below")
      edge(P, 5, 6, style: k2, label: $1$, side: "below")
    }), caption: [Edge coordinates of $(1, -1)$.]) <fig:ys5>],
  ),
  caption: [An essential matching problem $(G, lambda)$
    with a simple polytope $Lann$.
    The vector of arrival rates is
    $lambda = (4, 5, 3, 2, 3, 5) in RR^6$,
    a particular solution to~@eq:system
    is $mu^∘ = (2, 2, 1, 2, 1, 1, 1, 1) in RR^8$,
    and the chosen base vectors for $ker(A)$ are
    $b_1 = (-1, 1, 1, 0, -1, 0, 1, -1)$ and
    $b_2 = (0, 0, -1, 1, 0, 1, 0, -1)$.
  ],
  label: <fig:codomino-simple>,
)

#exa(name: [Non-essential matching problem])[
  @fig:codomino-multiple shows the same codomino graph as in @ex:essential, with the same basis of $ker(A)$, but with the vector of arrival rates $lambda = (2, 4, 4, 2, 2, 2)$.
  A particular solution to~@eq:system
  is $mu^∘ = (1, 1, 2, 1, 1, 1, 1, 0)$,
  and the general solution is shown
  in @fig:codomino-multiple-general.

  The inequalities are listed in @tab:non-essential.
  The 2-dimensional convex polytope $Lann$
  is shown in kernel basis
  in @fig:codomino-multiple-polytope.
  All inequalities are tight, but only one is irredundant,
  so we conclude that
  the matching problem $(G, lambda)$
  is not essential,
  even if the polytope $Lann$ is still simple.
  Correspondingly, even if each vertex
  belongs to exactly two facets,
  they all have
  more than 2 zero coordinates, so none of them is bijective.
  For example, the vertex $(1, -1)$ in kernel basis has coordinates
  $(0, 2, 4, 0, 0, 0, 2, 0)$ in edge basis (@fig:y3).
  This vertex has 5 zero coordinates in edge coordinates
  (and only 3 positive coordinates) even if it belongs to only 2 facets.
] <ex:non-essential>

#subfig(
  columns: (1fr,),
  align(center)[#figure(ineq-table(
    $mu_(1,2) >= 0$, $alpha_1 <= 1$, cmark, xmark,
    $mu_(1,6) >= 0$, $alpha_1 >= -1$, cmark, xmark,
    $mu_(2,3) >= 0$, $alpha_1 - alpha_2 >= -2$, cmark, xmark,
    $mu_(2,6) >= 0$, $alpha_2 >= -1$, cmark, xmark,
    $mu_(3,4) >= 0$, $alpha_1 <= 1$, cmark, xmark,
    $mu_(3,5) >= 0$, $alpha_2 >= -1$, cmark, xmark,
    $mu_(4,5) >= 0$, $alpha_1 >= -1$, cmark, xmark,
    $mu_(5,6) >= 0$, $alpha_1 + alpha_2 <= 0$, cmark, cmark,
  ), kind: image, caption: [Inequalities]) <tab:non-essential>],
  qquad-row(
    [#figure(graph({
      let P = place-nodes(codomino, d: 2.4)
      nodes(P)
      edge(P, 1, 2, label: $1 - alpha_1$, side: "above", sloped: true)
      edge(P, 1, 6, label: $1 + alpha_1$, side: "below", sloped: true)
      edge(P, 2, 3, label: $2 + alpha_1 - alpha_2$, side: "above")
      edge(P, 2, 6, label: $1 + alpha_2$, side: "above", sloped: true)
      edge(P, 3, 4, label: $1 - alpha_1$, side: "above", sloped: true)
      edge(P, 5, 3, label: $1 + alpha_2$, side: "above", sloped: true)
      edge(P, 4, 5, label: $1 + alpha_1$, side: "below", sloped: true)
      edge(P, 5, 6, label: $- alpha_1 - alpha_2$, side: "below")
    }), caption: [Generic solution to~@eq:system.]) <fig:codomino-multiple-general>],
    [#figure(graph({
      let S(p) = sc(p, 1.1)
      arrow-line(S((-1.6, 0)), S((1.6, 0)))
      tnode(S((1.6, 0)), $alpha_1$, anchor: "west")
      arrow-line(S((0, -1.6)), S((0, 1.6)))
      tnode(S((0, 1.5)), $alpha_2$, anchor: "south")
      tnode((0, 0), [0], anchor: "north-east")
      let (v1, v2, v3) = ((-1, 1), (-1, -1), (1, -1)).map(S)
      cetz.draw.line(v1, v2, v3, close: true, stroke: none, fill: tikz-blue.transparentize(80%))
      tnode(v1, $(-1, 1)$, anchor: "south-east", color: tikz-orange)
      tnode(v2, $(-1, -1)$, anchor: "north", color: tikz-orange)
      tnode(v3, $(1, -1)$, anchor: "west", shift: S((.12, .1)), color: tikz-orange)
      let solid = (paint: tikz-blue, thickness: 1.2pt)
      let dashed = (paint: tikz-blue, thickness: 1.2pt, dash: "dashed")
      cetz.draw.line(v1, v2, v3, stroke: dashed)
      cetz.draw.line(v1, v3, stroke: solid)
      cetz.draw.line(S((-1.5, 0.5)), S((-.5, 1.5)), stroke: dashed)
      cetz.draw.line(S((1, -1.5)), S((1, -.5)), stroke: dashed)
      for v in (v1, v2, v3) { vertex-dot(v, fill: tikz-orange) }
    }), caption: [Polytope $Lann$ in kernel basis. Dashed lines show tight redundant inequalities.]) <fig:codomino-multiple-polytope>],
  ),
  hfill-row(
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 2, style: k2, label: $2$, side: "above")
      edge(P, 1, 6, label: $0$, side: "below")
      edge(P, 2, 3, label: $0$, side: "above")
      edge(P, 2, 6, style: k2, label: $2$, side: "right")
      edge(P, 3, 4, style: k2, label: $2$, side: "above")
      edge(P, 3, 5, style: k2, label: $2$, side: "left")
      edge(P, 4, 5, label: $0$, side: "below")
      edge(P, 5, 6, label: $0$, side: "below")
    }), caption: [Edge coordinates of $(-1, 1)$.]) <fig:y1>],
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 6, label: $0$, side: "below")
      edge(P, 1, 2, style: k2, label: $2$, side: "above")
      edge(P, 4, 3, style: k2, label: $2$, side: "above")
      edge(P, 4, 5, label: $0$, side: "below")
      edge(P, 2, 3, style: k2, label: $2$, side: "above")
      edge(P, 5, 3, label: $0$, side: "left")
      edge(P, 6, 2, label: $0$, side: "right")
      edge(P, 6, 5, style: k2, label: $2$, side: "below")
      spacer((P.at("1").at(0) - .4, P.at("1").at(1)))
      spacer((P.at("4").at(0) + .4, P.at("4").at(1)))
    }), caption: [Edge coordinates of $(-1, -1)$.]) <fig:y2>],
    [#figure(graph({
      let P = place-nodes(codomino, d: 1.28)
      nodes(P)
      edge(P, 1, 2, label: $0$, side: "above")
      edge(P, 1, 6, style: k2, label: $2$, side: "below")
      edge(P, 2, 3, style: k2, label: $4$, side: "above")
      edge(P, 2, 6, label: $0$, side: "right")
      edge(P, 3, 4, label: $0$, side: "above")
      edge(P, 3, 5, label: $0$, side: "left")
      edge(P, 6, 5, label: $0$, side: "below")
      edge(P, 5, 4, style: k2, label: $2$, side: "below")
    }), caption: [Edge coordinates of $(1, -1)$.]) <fig:y3>],
  ),
  caption: [Non-essential matching problem $(G, lambda)$
    with a simple polytope $Lann$.
    The vector of arrival rates is
    $lambda = (2, 4, 4, 2, 2, 2) in RR^6$,
    a particular solution to~@eq:system
    is $mu^∘ = (1, 1, 2, 1, 1, 1, 1, 0) in RR^8$,
    and the chosen base vectors for $ker(A)$ are
    $b_1 = (-1, 1, 1, 0, -1, 0, 1, -1)$ and
    $b_2 = (0, 0, -1, 1, 0, 1, 0, -1)$.
  ],
  label: <fig:codomino-multiple>,
)

#exa(name: [Non-simple polytope])[
  We finally exhibit an essential matching problem with a non-simple associated polytope. As 2-dimensional polytopes are simple, we need to consider a more complex example.
  We consider the matching problem of @fig:whirl-edges. The arrival rate is $lambda=(3,3,6,3,4,4,6,3,4,4) in RR^10$. The particular solution and kernel basis are shown on the edges.
  The set $Lann$,
  shown in @fig:whirl-polytope in kernel basis,
  is an Egyptian pyramid characterized by the following tight inequalities:
  #nonum($ alpha_3 >= 0,
    quad 1+alpha_1-alpha_3 >= 0,
    quad 1-alpha_1-alpha_3 >= 0,
    quad 1+alpha_2-alpha_3 >= 0,
    quad 1-alpha_2-alpha_3 >= 0. $)
  These five inequalities are irredundant (each one corresponds to exactly one of the five facets), so we conclude that the matching problem $(G, lambda)$ is essential.
  In kernel basis, the vertices of this convex polytope are
  $(-1,-1,0)$, $(1,-1, 0)$, $(1,1, 0)$,
  $(-1, 1,0)$, and $(0,0,1)$.
  These vertices are shown in edge basis in #cref(<fig:yw1>, <fig:yw2>, <fig:yw3>, <fig:yw4>, <fig:yw5>). The polytope~$Lann$ is not simple because the vertex $(0, 0, 1)$ (the "top" of the pyramid) belongs to 4 facets, while the polytope has dimension~3. Consistently, we can see in @fig:yw5 that this vertex has 4 zero coordinates and only 9 positive coordinates in edge basis; the subgraph defined by the support of this vertex is injective-only.
] <ex:non-simple>

#subfig(
  columns: (1fr,),
  hfill-row(
    [#figure(scale(65%, reflow: true, graph({
      let P = place-nodes(whirl, d: 2.6)
      let pl = unscaled(plain, .65)
      nodes(P)
      edge(P, 1, 2, style: pl, label: $alpha_3$, side: "above", sloped: true)
      edge(P, 2, 3, style: pl, label: $1-alpha_1-alpha_3$, side: "above", sloped: true)
      edge(P, 3, 4, style: pl, label: $2-alpha_2+alpha_3$, side: "above", sloped: true)
      edge(P, 4, 5, style: pl, label: $1+alpha_2-alpha_3$, side: "above", sloped: true)
      edge(P, 5, 6, style: pl, label: $1+alpha_3$, side: "below", sloped: true)
      edge(P, 6, 7, style: pl, label: $1-alpha_2-alpha_3$, side: "below", sloped: true)
      edge(P, 7, 8, style: pl, label: $2-alpha_1+alpha_3$, side: "below", sloped: true)
      edge(P, 8, 1, style: pl, label: $1+alpha_1-alpha_3$, side: "below", sloped: true)
      edge(P, 1, 9, style: pl, label: $2-alpha_1$, side: "left")
      edge(P, 9, 2, style: pl, label: $2+alpha_1$, side: "above", sloped: true)
      edge(P, 5, 10, style: pl, label: $2-alpha_2$, side: "right")
      edge(P, 10, 6, style: pl, label: $2+alpha_2$, side: "below", sloped: true)
      edge(P, 3, 7, style: pl, label: $3+alpha_1+alpha_2$, side: "left")
    })), caption: [Generic solution to~@eq:system.]) <fig:whirl-edges>],
    [#figure(graph({
      let S(p) = sc(p, 1.2)
      let faint = black.transparentize(70%)
      arrow-line(S((-1.6, 0)), S((1.6, 0)), paint: faint)
      tnode(S((1.6, 0)), $alpha_1$, anchor: "west")
      arrow-line(S((-.9, -.9)), S((1.4, 1.4)), paint: faint)
      tnode(S((1.4, 1.4)), $alpha_2$, anchor: "south")
      arrow-line(S((0, -.9)), S((0, 2.2)), paint: faint)
      tnode(S((0, 2.2)), $alpha_3$, anchor: "south")
      let (v1, v2, v3, v4, v5) = ((-1.6, -.6), (.4, -.6), (1.6, .6), (-.4, .6), (0, 2)).map(S)
      let face(..pts) = cetz.draw.line(..pts, close: true,
        stroke: (paint: tikz-blue, thickness: 1.2pt), fill: tikz-blue.transparentize(90%))
      face(v1, v2, v3, v4)
      face(v1, v4, v5)
      face(v3, v4, v5)
      face(v1, v2, v5)
      face(v3, v2, v5)
      tnode(v1, $(-1, -1, 0)$, anchor: "north", color: tikz-orange)
      tnode(v2, $(1, -1, 0)$, anchor: "north-west", color: tikz-orange)
      tnode(v3, $(1, 1, 0)$, anchor: "west", color: tikz-orange)
      tnode(v4, $(-1, 1, 0)$, anchor: "east", shift: S((-.6, 0)), color: tikz-orange)
      tnode(v5, $(0, 0, 1)$, anchor: "east", color: tikz-orange)
      for v in (v1, v2, v3, v4, v5) { vertex-dot(v, fill: tikz-orange) }
    }), caption: [Polytope $Lann$ in kernel basis.]) <fig:whirl-polytope>],
  ),
  grid(columns: (1fr, 1fr, 1fr),
    panel(scale(67%, reflow: true, graph({
      let P = place-nodes(whirl, d: 1.6)
      let pl = unscaled(plain, .67)
      let kk = unscaled(k2, .67)
      nodes(P)
      edge(P, 1, 2, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 2, 3, style: kk, label: $2$, side: "above", sloped: true)
      edge(P, 3, 4, style: kk, label: $3$, side: "above", sloped: true)
      edge(P, 4, 5, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 5, 6, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 6, 7, style: kk, label: $2$, side: "below", sloped: true)
      edge(P, 7, 8, style: kk, label: $3$, side: "below", sloped: true)
      edge(P, 8, 1, style: pl, label: $0$, side: "below", sloped: true)
      edge(P, 1, 9, style: kk, label: $3$, side: "left")
      edge(P, 9, 2, style: kk, label: $1$, side: "above", sloped: true)
      edge(P, 5, 10, style: kk, label: $3$, side: "right")
      edge(P, 10, 6, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 3, 7, style: kk, label: $1$, side: "left")
    })), [Edge coordinates of\ $(-1, -1, 0)$.], lbl: <fig:yw1>),
    panel(scale(67%, reflow: true, graph({
      let P = place-nodes(whirl, d: 1.6)
      let pl = unscaled(plain, .67)
      let kk = unscaled(k2, .67)
      nodes(P)
      edge(P, 1, 2, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 2, 3, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 3, 4, style: kk, label: $3$, side: "above", sloped: true)
      edge(P, 4, 5, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 5, 6, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 6, 7, style: kk, label: $2$, side: "below", sloped: true)
      edge(P, 7, 8, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 8, 1, style: kk, label: $2$, side: "below", sloped: true)
      edge(P, 1, 9, style: kk, label: $1$, side: "left")
      edge(P, 9, 2, style: kk, label: $3$, side: "above", sloped: true)
      edge(P, 5, 10, style: kk, label: $3$, side: "right")
      edge(P, 10, 6, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 3, 7, style: kk, label: $3$, side: "left")
    })), [Edge coordinates of\ $(1, -1, 0)$.], lbl: <fig:yw2>),
    panel(scale(67%, reflow: true, graph({
      let P = place-nodes(whirl, d: 1.6)
      let pl = unscaled(plain, .67)
      let kk = unscaled(k2, .67)
      nodes(P)
      edge(P, 1, 2, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 2, 3, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 3, 4, style: kk, label: $1$, side: "above", sloped: true)
      edge(P, 4, 5, style: kk, label: $2$, side: "above", sloped: true)
      edge(P, 5, 6, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 6, 7, style: pl, label: $0$, side: "below", sloped: true)
      edge(P, 7, 8, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 8, 1, style: kk, label: $2$, side: "below", sloped: true)
      edge(P, 1, 9, style: kk, label: $1$, side: "left")
      edge(P, 9, 2, style: kk, label: $3$, side: "above", sloped: true)
      edge(P, 5, 10, style: kk, label: $1$, side: "right")
      edge(P, 10, 6, style: kk, label: $3$, side: "below", sloped: true)
      edge(P, 3, 7, style: kk, label: $5$, side: "left")
    })), [Edge coordinates of\ $(1, 1, 0)$.], lbl: <fig:yw3>),
  ),
  qquad-row(
    [#figure(scale(67%, reflow: true, graph({
      let P = place-nodes(whirl, d: 1.6)
      let pl = unscaled(plain, .67)
      let kk = unscaled(k2, .67)
      nodes(P)
      edge(P, 1, 2, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 2, 3, style: kk, label: $2$, side: "above", sloped: true)
      edge(P, 3, 4, style: kk, label: $1$, side: "above", sloped: true)
      edge(P, 4, 5, style: kk, label: $2$, side: "above", sloped: true)
      edge(P, 5, 6, style: kk, label: $1$, side: "below", sloped: true)
      edge(P, 6, 7, style: pl, label: $0$, side: "below", sloped: true)
      edge(P, 7, 8, style: kk, label: $3$, side: "below", sloped: true)
      edge(P, 8, 1, style: pl, label: $0$, side: "below", sloped: true)
      edge(P, 1, 9, style: kk, label: $3$, side: "left")
      edge(P, 9, 2, style: kk, label: $1$, side: "above", sloped: true)
      edge(P, 5, 10, style: kk, label: $1$, side: "right")
      edge(P, 10, 6, style: kk, label: $3$, side: "below", sloped: true)
      edge(P, 3, 7, style: kk, label: $3$, side: "left")
    })), caption: [Edge coordinates of\ $(-1, 1, 0)$.]) <fig:yw4>],
    [#figure(scale(67%, reflow: true, graph({
      let P = place-nodes(whirl, d: 1.6)
      let pl = unscaled(plain, .67)
      let kk = unscaled(k2, .67)
      nodes(P)
      edge(P, 1, 2, style: kk, label: $1$, side: "above", sloped: true)
      edge(P, 2, 3, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 3, 4, style: kk, label: $3$, side: "above", sloped: true)
      edge(P, 4, 5, style: pl, label: $0$, side: "above", sloped: true)
      edge(P, 5, 6, style: kk, label: $2$, side: "below", sloped: true)
      edge(P, 6, 7, style: pl, label: $0$, side: "below", sloped: true)
      edge(P, 7, 8, style: kk, label: $3$, side: "below", sloped: true)
      edge(P, 8, 1, style: pl, label: $0$, side: "below", sloped: true)
      edge(P, 1, 9, style: kk, label: $2$, side: "left")
      edge(P, 9, 2, style: kk, label: $2$, side: "above", sloped: true)
      edge(P, 5, 10, style: kk, label: $2$, side: "right")
      edge(P, 10, 6, style: kk, label: $2$, side: "below", sloped: true)
      edge(P, 3, 7, style: kk, label: $3$, side: "left")
    })), caption: [Edge coordinates of\ $(0, 0, 1)$.]) <fig:yw5>],
  ),
  caption: [Essential matching problem $(G, lambda)$
    with a non-simple polytope $Lann$.
    The arrival rate is $lambda=(3,3,6,3,4,4,6,3,4,4) in RR^10$. A particular solution
    and the chosen base vectors for $ker(A)$ are implicitly shown on the edges of @fig:whirl-edges.
  ],
  label: <fig:whirl>,
)

In light of these examples, we can give the following characterization of the bijective vertices of $Lann$.

#prop[
  Let $mu$ be a vertex of $Lann$. The following statements are equivalent:
  #statements[
    + #item(<cond:simple-1>)
      $mu$ is bijective.
    + #item(<cond:simple-3>)
      $mu$ belongs to exactly $d$ facets of $Lann$ and none of the inequalities tight for $mu$ is redundant.
  ]
  In particular, all vertices of $Lann$ are bijective if, and only if, the matching problem $(G, lambda)$ is essential and the polytope $Lann$ is simple.
] <prop:simple>

#proof[
  To prove the equivalence of~#nref(<cond:simple-1>) and~#nref(<cond:simple-3>),
  we first remark that the number of zero edge coordinates of a vector $mu in Lann$ is by definition the number of inequalities that are tight for~$mu$. It is in particular at least the number of facets that intersect $mu$, with equality if, and only if, none of the inequalities tight for $mu$ is redundant.

  If a vector~$mu$ is a vertex of $Lann$, then $mu$ belongs to at least $d$ facets of $Lann$.
  Now, the vector~$mu$ is bijective if, and only if, $d$ of its coordinates are zero, which in view of the remark above is equivalent to say that $mu$ belongs to exactly $d$ facets of $Lann$ and none of the inequalities tight for $mu$ is redundant.

  As for the last statement, it follows directly from @def:inequalities.
]

#rem[
  We can further explore the relationship between vertices and their support graph.
  Again consider a vertex~$mu$ of $Lann$,
  and let $G^star$ denote the support graph of~$mu$
  and $A^star$ its incidence matrix.
  According to #cref(<def:injective>, <def:surjective>, <def:only>),
  the subgraph~$G^star$ is injective if and only if
  each connected component of~$G^star$ is
  either a tree or a unicyclic graph with an odd cycle.
  For each connected component of $G^star$ that is a tree,
  and therefore a bipartite graph
  with parts $V_+$ and $V_-$,
  the existence of vertex~$mu$ implies that
  $ sum_(i in V_+) lambda_i
    = sum_(i in V_-) lambda_i. $ <eq:image>
  This equation follows
  by summing~@eq:system-equations
  over the nodes in $V_+$ on the one hand,
  summing~@eq:system-equations
  over the nodes in $V_-$ on the other hand,
  and verifying that the left-hand sides of both equations
  are equal.
  In fact, one can verify that
  the vector~$lambda$ belongs to the image of $A^star$
  if and only if $lambda$ satisfies @eq:image
  for each connected component of~$G^star$ that is a tree.
  Note that this condition is void if $G^star$ is bijective
  because, in this case, none of the connected components of $G^star$ is a tree.

  Conversely, one can wonder
  which injective subgraph~$G^star$ of~$G$
  defines a vertex of $Lann$.
  Satisfying~@eq:image
  for each tree connected component of~$G^star$
  only guarantees the existence
  of a (unique) solution $z in RR^p$
  to the conservation equation~$A^star z = lambda$.
  If each coordinate of~$z$ is positive, then
  we indeed obtain a vertex of $Lann$
  by embedding $z$ in $RR^m$ with zero padding;
  otherwise, $G^star$ does not define a vertex of~$Lann$.
] <rem:equal_rates>

== Proof of @prop:all-is-bijective in #fullref(<sec:all-is-bijective>). <app:all-is-bijective>

Let $C$ denote the set of normalized arrival rate vectors $lambda$ such that $(G, lambda)$ is stabilizable: #ddollar($ C={lambda in Delta^(n-1): (G, lambda)" stabilizable"}. $)
To prove @prop:all-is-bijective, we proceed as follows:
- We prove that $C$ is non-empty and convex, hence measurable.
- We prove that $C$ is an open set (for the Lebesgue measure), so its probability is positive and the conditional probability given $C$ is well-defined.
- We prove that if a vertex is injective-only, the vector $lambda$ must respect a constraint that reduces the dimension of the possible solutions, meaning that the measure of the event is null.

We first prove the different properties of $C$.

_$C$ is not empty._
We use @rem:degree-proportional: consider $lambda = A mu$, with $mu=(1/(2m),...,1/(2m))$.
The matching problem $(G,lambda)$ is stabilizable as all coordinates of $mu$ are positive. Moreover,
one can check that $lambda=(d_1/(2m),...,d_n/(2m))$, where $d_i$ is the degree of node $i$, so $lambda in Delta^(n-1)$ ($sum_i d_i=2m$). Hence, $lambda in C$.

_$C$ is convex._
Let $lambda_a$ and $lambda_b$ be two vectors of $C$. Let $mu_a in RR_(> 0)^m$ and $mu_b in RR_(> 0)^m$ be positive solutions to $A mu_a=lambda_a$ and $A mu_b = lambda_b$ respectively (such solutions exist as stated in @prop:stability-region-form).
For $0<x<1$, consider $lambda=x lambda_a + (1-x)lambda_b$. $lambda in Delta^(n-1)$ because $Delta^(n-1)$ is convex. Moreover, we have $A mu=lambda$, with $mu=x mu_a+(1-x)mu_b$. As $RR_(> 0)^m$ is convex, $mu in RR_(> 0)^m$, so $(G, lambda)$ is stabilizable (@prop:stability-region-form), hence $lambda in C$.

_$C$ is open in $Delta^(n-1)$._ Let $lambda in C$. For some $epsilon.alt>0$, let $lambda_epsilon.alt$ be an element of $Delta^(n-1)$ such that $||lambda-lambda_epsilon.alt||_1<epsilon.alt$. To prove that $C$ is open, we just need to show that $lambda_epsilon.alt in C$ if $epsilon.alt$ is small enough.
Let $mu in RR_(> 0)^m$ be a positive solution to $A mu=lambda$. Using #cref(<eq:linear-bijection>, <eq:pseudoinverse>), we can write $mu = A^+ lambda+mu_alpha$, with $mu_alpha = mu-A^+ lambda= (upright("Id")_(m times m) - A^+ A)mu in ker(A)$. Consider now $mu_epsilon.alt = A^+ lambda_epsilon.alt+mu_alpha$. We have $A mu_epsilon.alt = A A^+ lambda_epsilon.alt+A mu_alpha=lambda_epsilon.alt$ so $(lambda_epsilon.alt,mu_epsilon.alt)$ checks @eq:system. Moreover, $||mu-mu_epsilon.alt||_1=||A^+(lambda-lambda_epsilon.alt)||_1<||A^+||_1 epsilon.alt$, where $||A^+||_1<+infinity$ is the operator norm of $A^+$ associated to the 1-norm. All coordinates of $mu$ are positive, so if $epsilon.alt$ is small enough, it is also the case for $mu_epsilon.alt$, meaning that $(G, lambda_epsilon.alt)$ is stabilizable (@prop:stability-region-form). In other words, $lambda_epsilon.alt in C$.

This establishes that $C$ (i.e., the stabilizability of $(G, lambda)$) defines a proper conditional probability. We now examine the conditions under which the polytope $Lann$ of a stabilizable problem $(G, lambda)$ possesses an injective-only vertex.

Consider $lambda in Delta^(n-1)$. Let $mu$ be a solution to $A mu=lambda$. Using @def:edge-kernel-basis and the pseudoinverse approach from @sec:particular-solution, the kernel coordinates of $mu$ are $alpha=B^+(upright("Id")_(m times m) - A^+ A)mu$, so we can write
#ddollar($ mu = B alpha + A^+ lambda = D gamma"," $)
where $D=lr((B vb A^+))$ is the $m times m$ horizontal concatenation of $B$ and $A^+$, and $gamma = (alpha_1,..., alpha_d, lambda_1, ..., lambda_n)$ is the concatenation of $alpha$ and $lambda$.

Notice that $D$ depends solely on $G$ and is invertible. Its inverse can be verified as the vertical concatenation of $B^+(upright("Id")_(m times m) - A^+ A)$ and $A$: any matching-rate vector $mu$ uniquely defines $lambda$ and $alpha$.

We now assume that one vertex of the polytope is injective-only and look for the implications for $lambda$.

The existence of an injective-only vertex implies that there exists a subset of edges $K subset E$, with $|K|>d$, such that $mu$ is null on $K$ (recall that $d=m-n$ is the dimension of $ker(A)$).
Let $D vb_K$ denote the $|K| times m$ submatrix of $D$ formed by the rows corresponding to $K$, and let $B vb_K$ denote the $d$ first columns of $D vb_K$, that is the part of $D vb_K$ that handles $alpha$. As $|K|>d$, we have $ker lr(((B vb_K)^tr)) != {0}$, meaning that there exists a non-trivial linear combination $v in RR^(|K|) without {0}$ of the rows of $B vb_K$ such that $v B vb_K=0$.

Let $A^+ vb_K$ denote the $n$ last columns of $D vb_K$, that is the part of $D vb_K$ that handles $lambda$. We know that $v D vb_K != 0$ because $D$ is invertible, so its rows are linearly independent. As $v B vb_K=0$, this means that $v A^+ vb_K != 0$. The vector $u=v A^+ vb_K$ can be seen as a non-trivial linear combination of the coordinates of $lambda$.

We can now conclude: if the polytope $Lann$ associated to some $lambda in C$ admits an injective-only vertex, we have a subset of edges $K subset E$, with $|K|>d$ such that $D vb_K gamma = 0$. In particular, we must have $v D vb_K gamma = 0$, which simplifies as $u lambda=0$. In other words, for $mu$ to be null over $K$, the vector $lambda$ must belong to some hyperplane $L_u$ of dimension $n-1$ that can be built solely from $G$ and $K$. As $Delta^(n-1) != L_u$ (one is affine, the other is not), the intersection $Delta^(n-1) inter L_u$, if it exists, has a dimension at most $n-2$. In particular, the Lebesgue measure of $Delta^(n-1) inter L_u$ (over $Delta^(n-1)$) is null, meaning that the probability to nullify all edges of $K$ is null.

The number of subsets $K subset E$ such that $|K|>d$ is finite, so the probability to nullify all edges of any of them is also null, so the probability that the polytope $Lann$ associated to some $lambda in C$ admits an injective-only vertex is null.
#h(1fr) #Halmos
