#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *
#import "../lipics_template.typ": fonts

#let polytope(verts, labels, y-min: -1.3) = graph({
  let s = 1.3
  let p(x, y) = (s * x, s * y)
  let arrow = (end: "barbed", length: .1, width: .16)
  cetz.draw.line(p(-1.5, 0), p(1.5, 0), stroke: 0.4pt, mark: arrow)
  cetz.draw.content(p(1.5, 0), $alpha_1$, anchor: "west", padding: inner-sep)
  cetz.draw.line(p(0, y-min), p(0, 1.3), stroke: 0.4pt, mark: arrow)
  cetz.draw.content(p(0, 1.3), $alpha_2$, anchor: "south", padding: inner-sep)
  cetz.draw.content((0, 0), [0], anchor: "north-east", padding: inner-sep)
  cetz.draw.line(..verts.map(v => p(..v)), close: true,
    stroke: (paint: tikz-blue, thickness: 1.2pt), fill: tikz-blue.transparentize(80%))
  for (v, anchor, shift, body) in labels {
    let (x, y) = p(..v)
    cetz.draw.content((x + shift.at(0), y + shift.at(1)),
      text(fill: tikz-orange, body), anchor: anchor, padding: inner-sep)
  }
  for v in verts { vertex-dot(p(..v), fill: tikz-orange) }
})

= Polytope of solutions in surjective-only graphs. <sec:general>

@sec:unicyclic considered the case where the compatibility graph $G$ was bijective, so that the vector of matching rates for any stable policy was the unique solution to~@eq:system. Let us now assume that $G$ is surjective-only, meaning that: each connected component of~$G$ contains at least one odd cycle; at least one component contains either an even cycle or a pair of odd cycles (cf. #cref(<def:surjective>, <def:injective>, <def:only>)). In this case, the solution set of @eq:system is infinite. The matching-rate vector under any stable policy belongs to this set and has non-negative coordinates.

To better control the matching rates, we first need to understand the structure of the solution set of~@eq:system. To this end, @subsec:all-solutions generalizes the earlier examples from~@subsec:examples by systematically characterizing the affine space of all real-valued
solutions to~@eq:system.
Following this, @sec:polypoly describes the convex polytope formed by the solutions with non-negative coordinates, in particular its vertices, that is, its extreme points. Whether these solutions can be achieved through a stable matching policy is explored in~@sec:non-unicyclic. This section develops the structural machinery underlying our results; a reader mainly interested in the optimization results may
skim ahead to~@sec:non-unicyclic, referring back to @sec:general as needed.

== Affine space of real-valued solutions. <subsec:all-solutions>

We first consider the set of solutions to~@eq:system with real-valued (positive, zero, or negative) coordinates:
$ La = lr({ mu in RR^m: A mu = lambda }). $ <eq:Pi-def>
We now study the properties of $La$.
In @sec:coordinate-spaces, we recall that
$La$ is an affine space of dimension $d = m - n$
that can be described as a translation of the kernel of the incidence matrix~$A$ by a particular solution to~@eq:system. @sec:particular-solution gives examples of particular solutions that can be used. @sec:basis-of-the-kernel-of-the-incidence-matrix gives an algorithm to construct a basis for the kernel of the incidence matrix using a spanning tree of the graph~$G$.

=== Edge basis, kernel basis. <sec:coordinate-spaces>

The following proposition characterizes the solution set~$La$ of~@eq:system using the incidence matrix of the compatibility graph. #cref(<eq:Pi>) shows in particular that, up to translation, this solution set depends only on the structure of the compatibility graph~$G$, while the arrival rate vector~$lambda$ impacts only the translation vector.

#prop[
  Consider a matching problem $(G, lambda)$
  with a surjective-only compatibility graph~$G$,
  and let $A$ denote the incidence matrix of~$G$.
  The solution set $La$
  of~@eq:system
  is the affine space obtained by translating
  the kernel $ker(A)$ of the matrix~$A$
  by a particular solution $mu^circle.small$
  of~@eq:system, that is,
  $ La = lr({ mu^circle.small + mu: mu in ker(A) }). $ <eq:Pi>
  Furthermore, the vector space $ker(A)$
  and the affine space $La$
  have dimension $d = m - n$.
] <prop:affine-space>

#proof[
  That the set~$La$ is of the form~@eq:Pi
  is a well-known result in linear algebra.
  @def:surjective about surjectivity implies
  that the rank of~$A$ is~$n$, and we conclude from the rank-nullity theorem that the nullity of~$A$ is
  $d = m - n$.
  The affine space $La$ has the same dimension according to~@eq:Pi.
]
Thanks to @prop:affine-space,
given a particular solution~$mu^circle.small$
of~@eq:system
and a basis $cB = (b_1, b_2, dots, b_d)$ of $ker(A)$,
we can rewrite the affine space~$La$ as
#nonum($ La = lr({
  mu^circle.small + alpha_1 b_1 + alpha_2 b_2
  + dots + alpha_d b_d :
  alpha_1, alpha_2, dots, alpha_d in RR
  }). $)
Observe that the solutions in #cref(<ex:diamond>, <ex:paddle>) are written in this form. In general,
we can define the following affine isomorphism between the coordinate space~$RR^d$ and the $d$-dimensional affine space~$La$:
$ alpha = (alpha_1, alpha_2, dots, alpha_d)
  in RR^d
  |->
  mu = mu^circle.small
  + alpha_1 b_1
  + alpha_2 b_2
  + dots
  + alpha_d b_d in La. $ <eq:linear-bijection>
This allows us to define two coordinate systems,
_edge coordinates_ and _kernel coordinates_.

#dfn(name: [Edge basis, kernel basis])[
  Consider a matching problem~$(G, lambda)$
  with a surjective-only graph~$G$.
  Given a particular solution $mu^circle.small$ of~@eq:system
  and a basis $cB = (b_1, b_2, dots, b_d)$ of $ker(A)$,
  there are two natural bases to represent vectors in $La$:
  - _Edge basis_:
    A vector of $La$
    is described by its canonical coordinates
    $mu = (mu_1, mu_2, dots, mu_m) in RR^m$,
    solution to~@eq:system,
    where $mu_k$ represents
    a candidate matching rate
    along edge~$k$,
    for each $k in E$.
  - _Kernel basis_:
    A vector of $La$
    is described by its coordinates
    $alpha = (alpha_1, alpha_2, dots, alpha_d) in RR^d$
    in the basis~$cB$,
    where $d = m - n$
    is the dimension of the affine space~$La$.
  If~$B$ is the $m times d$ matrix giving the coordinates of the vectors of the basis~$cB$ in the edge basis, the change-of-basis formulas are as follows:
  - A vector of $La$ with coordinates $alpha$ in kernel basis has coordinates $mu = mu^circle.small + B alpha$ in edge basis;
  - A vector of $La$ with coordinates $mu$ in edge basis has coordinates $alpha = B^+ (mu - mu^circle.small)$ in kernel basis, where $B^+$ is the pseudo-inverse#footnote[The columns of the matrix~$B$ are linearly independent because~$cB$ is a basis, so that the pseudo-inverse~$B^+$ has the simple expression $B^+ = (B^tr B)^(-1) B^tr$, where the $d times d$ matrix $B^tr B$ is invertible because $ker(B^tr B) = ker(B) = {0}$.]
    (or Moore-Penrose inverse) of $B$.
] <def:edge-kernel-basis>

Both bases have advantages. The edge basis, by definition, gives directly the candidate matching rates. The kernel basis allows us to work in lower dimension ($d$ instead of $m$) and to ignore the conservation equation @eq:system, which is implicitly enforced.
In the remainder, we will often use interchangeably
the edge coordinates $mu = (mu_1, mu_2, dots, mu_m)$
and the kernel coordinates $alpha = (alpha_1, alpha_2, dots, alpha_d)$
to describe a given vector in $La$.
Which basis we are actually using will be made clear
by our choice of letters
(either $mu$ or $alpha$).

For graphs that have a low kernel dimension $d$, it is convenient to mix both approaches by representing a generic vector of $La$, i.e., a generic solution to~@eq:system, in the form
$mu^circle.small + alpha_1 b_1 + alpha_2 b_2 + dots + alpha_d b_d$.
The solutions in #cref(<ex:diamond>, <ex:paddle>) displayed in #cref(<fig:diamond>, <fig:kayak>) follow this convention. This representation, along with the possibility to switch between edge basis and kernel basis, will be used extensively in #cref(<sec:polypoly>, <sec:non-unicyclic>).

=== Particular solution. <sec:particular-solution>

We propose two ways of computing a particular solution to~@eq:system.

#paragraph[Maximin solution.]
A solution to the linear optimization problem~@eq:linear from~@subsec:stability-region-form is a particular solution.
Recall that such a solution allows us to determine whether the matching problem $(G, lambda)$ is stabilizable by checking if all its coordinates are positive.

#paragraph[Pseudoinverse.]
Alternatively, a standard approach to simultaneously finding a particular solution $mu^circle.small$ and characterizing $ker(A)$ makes use of the pseudoinverse (or Moore-Penrose inverse) of the matrix~$A$. Since @def:surjective on surjectivity implies that the rows of~$A$ are linearly independent, the pseudoinverse~$A^+$ of~$A$ has the following simple form:
#nonum($ A^+ = A^tr (A A^tr)^(-1), $)
where the $n times n$ matrix $A A^tr$ is invertible because
$ker(A A^tr) = ker(A^tr) = {0}$.
We can then describe
a particular solution $mu^perp$
and the kernel $ker(A)$ as follows:
$ mu^perp &= A^+ lambda, #h(78.4pt)
  & ker(A) &= lr({ (upright("Id")_(m times m) - A^+ A) mu: mu in RR^m }), $ <eq:pseudoinverse>
where $upright("Id")_(m times m)$ denotes
the $m$-dimensional identity matrix.
The vector $mu^perp$
is the _least-squares solution_ to~@eq:system,
and it is orthogonal to~$ker(A)$.
In general, some coordinates of this solution can be negative even if non-negative solutions exist.
For example, if $G$ is the diamond graph~$D$ of @ex:diamond,
then the matching problem $(D, lambda)$
with $lambda = (4,5,2,1)$ is stabilizable ($mu=(7/2,1/2,1,1/2,1/2)$ is a solution to~@eq:system with positive coordinates),
but the solution given by the pseudoinverse is
$mu^perp = (11/4, 5/4, 1, 5/4, -1/4)$.

Equation~@eq:pseudoinverse shows that the pseudoinverse also provides an implicit characterization of $ker(A)$, though this is not very convenient, as it relies on a projection from $RR^m$ to $ker(A)$.
@sec:basis-of-the-kernel-of-the-incidence-matrix offers a more direct characterization by constructing a basis for $ker(A)$ based on the structure of the compatibility graph~$G$.

=== Basis of the kernel of the incidence matrix. <sec:basis-of-the-kernel-of-the-incidence-matrix>

Recall that a vector $mu in RR^m$
belongs to $ker(A)$
if and only if $A mu = 0$, which reads
$sum_(k in E_i) mu_k = 0$
for each $i in V$.
In other words, a vector $mu in RR^m$ belongs to $ker(A)$ if and only if, for each $i in V$, the sum of the coordinates of~$mu$ associated with the edges that are incident to node~$i$ is zero.
Using this observation,
we first give examples of vectors that belong to~$ker(A)$,
and then we give an algorithm
that generates a basis
$cB = (b_1, b_2, dots, b_d)$ of $ker(A)$.

#subfig(
  columns: (2fr, 3fr),
  panel(graph({
    let P = place-nodes(bifan, d: 2, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $1$, side: "above left")
    edge(P, 1, 3, label: $-1$, side: "below left")
    edge(P, 2, 4, label: $-1$, side: "above right")
    edge(P, 3, 4, label: $1$, side: "below right")
    edge(P, 2, 3, label: $0$, side: "right")
  }), [Vector of the kernel space\ of the diamond graph.], lbl: <fig:kernel>),
  panel(graph({
    let P = place-nodes(((2, 1, 90), (3, 1, 30), (4, 3, 0), (5, 4, 0), (6, 5, 54), (7, 6, -18), (8, 7, -90), (9, 5, -54)), d: 2, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $1$, side: "left")
    edge(P, 1, 3, label: $-1$, side: "below right")
    edge(P, 2, 3, label: $-1$, side: "above right")
    edge(P, 3, 4, label: $2$, side: "above")
    edge(P, 4, 5, label: $-2$, side: "above")
    edge(P, 5, 6, label: $1$, side: "left")
    edge(P, 6, 7, label: $-1$, side: "above")
    edge(P, 7, 8, label: $1$, side: "right")
    edge(P, 8, 9, label: $-1$, side: "below")
    edge(P, 9, 5, label: $1$, side: "left")
  }), [Vector of the kernel space\ of the kayak paddle $KP_(3, 5, 2)$.], lbl: <fig:kernel2>),
  caption: [Base vectors of kernel spaces of two toy graphs.],
  label: <fig:kernel-examples>,
)

First observe that an even cycle, if it exists,
is the support of a vector in $ker(A)$:
it suffices to assign alternately the values $+1$ and $-1$
to the edges of this cycle
and the value $0$ to all other edges.
In the diamond graph of @ex:diamond,
if edges are numbered in lexicographical order, then
$y = (1, -1, 0, -1, 1)$ is a vector of the unidimensional kernel ($d = m - n = 1$),
with support the even cycle 1--2--4--3 (see @fig:kernel).
Intuitively, even cycles can be used to move weight between "odd" and "even" edges of the cycle without modifying the value of the product~$A mu$.
Actually, in this example, @fig:diamond shows that the only way to increase the matching rate along edges ${1, 2}$ and ${3, 4}$ is if we reduce the matching rate along edges ${1, 3}$ and ${2, 4}$, and conversely.

Apart from even cycles, other structures of interest are kayak paddles $KP_(ell, r, p)$, made of two odd cycles (of lengths~$ell$ and~$r$) connected by a path (of length~$p$). Such graphs have a unidimensional kernel, and a base vector can be found by assigning properly the values $+1$ and $-1$ along the cycles and the values $+2$ and $-2$ along the path. @fig:kernel2 shows such an assignment for $KP_(3, 5, 2)$.

Surprisingly, for any surjective graph~$G$, one can build a basis of $ker(A)$ using only subgraphs of~$G$ that are even cycles and kayak paddles. @algo:spanning, derived from~@D73, describes such a construction. @app:spanning gives a more detailed description of this algorithm and a proof that it terminates and returns the desired result.

#figure(
  kind: "algorithm",
  supplement: [Algorithm],
  caption: [High-level description of the construction of a basis of the kernel of the incidence matrix~$A$ of a compatibility graph~$G$. See~@app:spanning for a detailed description.],
  algo2e[
    - *Data:* A connected surjective-only compatibility graph~$G = (V, E)$
    - *Result:* A basis $cB$ of the kernel of the incidence matrix~$A$ of $G$
    + $cT <-$ Edges of a spanning tree of~$G$
    + $a <-$ An edge in $E without cT$
      such that $cT union {a}$
      contains an odd cycle
    + $cB <- emptyset$
    + *for* $s in E without (cT union {a})$ *do*
      + Select from $cT union {a, s}$ an even cycle or a kayak paddle made of two odd cycles
      + Weight the selected edges like in @fig:kernel-examples (unselected edges have weight $0$)
      + Add the resulting kernel vector to $cB$
    + *return* $cB$
  ],
) <algo:spanning>

#subfig(
  columns: (1fr, 1fr, 1fr),
  align: top,
  panel(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 2, style: spanner)
    edge(P, 2, 3, style: spanner, label: hide[0], side: "above")
    edge(P, 3, 4, style: spanner)
    edge(P, 4, 5, style: spanner)
    edge(P, 6, 5, style: spanner, label: hide[0], side: "below")
    edge(P, 3, 5, style: extra, label: $a$, side: "left")
    edge(P, 1, 6, style: k1, label: $s_1$, side: "below")
    edge(P, 2, 6, style: k2, label: $s_2$, side: "right")
  }), [Selection of $cal(T)$ and $a$.], lbl: <fig:codomino-a>),
  panel(graph({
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
  }), [Kernel vector~$b_1$ derived from $s_1$ ($cC_6$).], lbl: <fig:codomino-b>),
  panel(graph({
    let P = place-nodes(codomino, d: 1.3)
    nodes(P)
    edge(P, 1, 6, label: $0$, side: "below")
    edge(P, 1, 2, label: $0$, side: "above")
    edge(P, 4, 3, label: $0$, side: "above")
    edge(P, 4, 5, label: $0$, side: "below")
    edge(P, 2, 3, style: k2, label: $-1$, side: "above")
    edge(P, 5, 3, style: k2, label: $1$, side: "left", shift: (.1, 0))
    edge(P, 6, 2, style: k2, label: $1$, side: "right", shift: (-.1, 0))
    edge(P, 6, 5, style: k2, label: $-1$, side: "below")
  }), [Kernel vector~$b_2$ derived from $s_2$ ($cC_4$).], lbl: <fig:codomino-c>),
  caption: [A possible execution of~@algo:spanning for the codomino graph.],
  label: <fig:codomino-kernel-simple>,
)

@fig:codomino-kernel-simple shows a possible run of @algo:spanning for the codomino graph: in~@fig:codomino-a, a spanning tree $cal(T)$ (plain black edges) and
a pivotal (dotted) edge $a$ such that $cal(T) union {a}$ contains an odd cycle
are selected.
Then, for each edge $s_i$ that does not belong to $cal(T) union {a}$,
we build a base vector of the kernel space with support included in $cal(T) union {a, s_i}$, after observing that $cal(T) union {a, s_i}$
contains either an even cycle or a kayak paddle similar to those shown in @fig:kernel-examples (in this specific run, both base vectors are supported by even cycles).
The resulting basis $(b_1, b_2)$ is the one used in #cref(<fig:main-vertex1>, <fig:main-vertex2>) below.
Other examples, including a run of the algorithm on the same graph where a kayak paddle arises, are shown in @app:spanning.

#rem[
  #cref(<eq:Pi>) implies that,
  given an edge~$k in E$,
  all solutions to~@eq:system
  have the same value along edge~$k$
  if and only if
  edge~$k$ does not belong
  to the support of any basis vector.
  According to~@algo:spanning,
  this is equivalent to saying that edge~$k$
  belongs neither to an even cycle
  nor to a kayak paddle.
  In the diamond graph of @ex:diamond for instance,
  the edge ${2,3}$ is the only one
  that does not belong to the even cycle 1--2--4--3,
  and it is indeed the only one with a fixed rate~$beta$.
  In general, if an edge~$k in E$ satisfies this unicity condition,
  then the matching rate along edge~$k$
  in a stable matching model $(G, lambda, Phi)$
  is independent of the policy~$Phi$.
  Note that there is no straightforward relation between
  the number of edges with uniquely defined matching rates
  and the dimensionality~$d$ of the affine space~$La$.
] <rem:kernel-support>

== Polytope of non-negative solutions. <sec:polypoly>

We continue to focus exclusively on matching problems $(G, lambda)$ that are stabilizable.
Let $Lann$ denote the set of solutions to~@eq:system
that have non-negative coordinates, defined as
$ Lann = La inter Rnn^m
  = { mu in RR^m: A mu = lambda, mu >= 0}. $ <eq:Piplus>
The set~$Lann$ is a $d$-dimensional convex polytope in $RR^m$,
as it is the intersection of a $d$-dimensional affine space
with the positive orthant $Rnn^m$,
both of which are convex.
$Lann$ is neither empty
nor degenerated to a dimension lower than~$d$
because the matching problem $(G, lambda)$ is assumed to be stabilizable, which by @prop:stability-region-form means that $La$ contains a vector with positive coordinates (i.e., in the interior of the positive orthant). $Lann$ is bounded because
each $mu in Lann$ satisfies
$0 <= mu_(i, j) <= min{lambda_i, lambda_j}$ for each ${i, j} in E$.

Equation @eq:Piplus describes $Lann$ in the edge basis. As $Lann$ is a subset of $La$, we can also express its elements in the kernel basis introduced in @sec:coordinate-spaces. In the kernel basis, $Lann$ is defined by the vectors whose coordinates belong to
$ tilde(Pi)_(>= 0) = { alpha in RR^d: mu^circle.small + alpha_1 b_1 + alpha_2 b_2 + dots + alpha_d b_d >= 0}. $ <eq:Piplusalpha>
As~@eq:Piplus and~@eq:Piplusalpha basically represent the same polytope up to the change-of-basis formulas of @def:edge-kernel-basis, in the remainder, we will use the same notation $Lann$ to describe both sets; the underlying basis will be made clear by our choice of letters (as before, $mu$ for the edge basis and $alpha$ for the kernel basis).

=== Vertex characterization. <sec:poly-vertex>

The vertices of a convex polytope, also known as its _corners_ or extreme points, are instrumental in optimization, which will be the object of @sec:non-unicyclic. @def:vertex provides the formal definitions of vertices, along with faces and facets.

#dfn(name: [Vertices, faces, and facets; adapted from @Z95])[
  Let~$Upsilon$ denote a convex polytope of dimension $d in NN_(>0)$.
  A _(non-empty) face_ of~$Upsilon$ is
  a non-empty intersection of $Upsilon$ with a hyperplane such that
  $Upsilon$ is included in one of the two halfspaces defined by the hyperplane.
  A _vertex_ of~$Upsilon$ is a face of dimension~0.
  Equivalently, a vector $mu in Upsilon$ is a vertex of~$Upsilon$
  if, and only if, it cannot be written
  as a convex combination
  of points in $Upsilon class("normal", without) {mu }$.
  A _facet_ of~$Upsilon$ is a face of dimension~$d-1$.
] <def:vertex>

@prop:vertex below gives a simple yet powerful characterization of the vertices of $Lann$.

#prop[
  Consider a vector $mu in Lann$.
  Let $E^star = {k in E: mu_k > 0}$
  denote the support of the vector~$mu$ and
  $G^star = (V, E^star)$ its support graph.
  The following statements are equivalent:
  #statements[
    + #item(<cond:vertex-1>)
      The vector~$mu$ is a vertex of $Lann$.
    + #item(<cond:vertex-2>)
      The graph~$G^star$ is injective.
  ]
  In particular, if $mu$ is a vertex, we can distinguish two cases depending on the value of $|E^star|$:
  + If $|E^star|=n$ then $G^star$ is bijective.
  + If $|E^star|<n$ then $G^star$ is injective-only.
  With a slight abuse of language, we say that a vertex $mu in Lann$ is bijective (resp. injective-only) if the support graph $G^star$ of~$mu$ is bijective (resp. injective-only).
] <prop:vertex>

#proof(title: [Proof (borrowed from~@CS22)])[
  See @app:prop-vertex.
]

#subfig(
  columns: (auto, auto),
  column-gutter: 2em,
  figure(graph({
    let P = place-nodes(codomino, d: 2.4)
    nodes(P)
    edge(P, 1, 2, label: $1 - alpha_1$, side: "above", sloped: true)
    edge(P, 1, 6, label: $1 + alpha_1$, side: "below", sloped: true)
    edge(P, 2, 3, label: $1 + alpha_1 - alpha_2$, side: "above")
    edge(P, 2, 6, label: $1 + alpha_2$, side: "above", sloped: true)
    edge(P, 3, 4, label: $1 - alpha_1$, side: "above", sloped: true)
    edge(P, 5, 3, label: $1 + alpha_2$, side: "above", sloped: true)
    edge(P, 4, 5, label: $1 + alpha_1$, side: "below", sloped: true)
    edge(P, 5, 6, label: $1 - alpha_1 - alpha_2$, side: "below")
  }), caption: [Generic element of $Pi$ (i.e., generic solution of~@eq:system).]), <fig:main-vertex-graph1>,
  figure(polytope(
    ((-1, -1), (-1, 0), (0, 1), (1, 0), (1, -1)),
    (
      ((-1, -1), "north", (0, 0), $(-1, -1)$),
      ((0, 1), "west", (0, .1), $(0, 1)$),
      ((-1, 0), "south-east", (.12, .1), $(-1, 0)$),
      ((1, 0), "south-west", (-.12, .1), $(1, 0)$),
      ((1, -1), "north", (0, 0), $(1, -1)$),
    ),
  ), caption: [Polytope~$Lann$.]), <fig:main-vertex-polytope1>,
  caption: [Matching problem $(G, lambda)$, where $G$ is the codomino graph and $lambda=(2, 3, 3, 2, 3, 3) in RR^6$.],
  label: <fig:main-vertex1>,
)

#subfig(
  columns: (auto, auto),
  column-gutter: 2em,
  figure(graph({
    let P = place-nodes(codomino, d: 2.4)
    nodes(P)
    edge(P, 1, 2, label: $2 - alpha_1$, side: "above", sloped: true)
    edge(P, 1, 6, label: $2 + alpha_1$, side: "below", sloped: true)
    edge(P, 2, 3, label: $1 + alpha_1 - alpha_2$, side: "above")
    edge(P, 2, 6, label: $1 + alpha_2$, side: "above", sloped: true)
    edge(P, 3, 4, label: $2 - alpha_1$, side: "above", sloped: true)
    edge(P, 5, 3, label: $alpha_2$, side: "above", sloped: true)
    edge(P, 4, 5, label: $2 + alpha_1$, side: "below", sloped: true)
    edge(P, 5, 6, label: $1 - alpha_1 - alpha_2$, side: "below")
  }), caption: [Generic element of $Pi$ (i.e., generic solution of~@eq:system).]), <fig:main-vertex-graph2>,
  figure(polytope(
    ((-1, 0), (0, 1), (1, 0)),
    (
      ((0, 1), "west", (0, .1), $(0, 1)$),
      ((-1, 0), "south-east", (.12, .1), $(-1, 0)$),
      ((1, 0), "south-west", (-.12, .1), $(1, 0)$),
    ),
    y-min: -.3,
  ), caption: [Polytope $Lann$.]), <fig:main-vertex-polytope2>,
  caption: [Matching problem $(G, lambda)$, where $G$ is the codomino graph and $lambda=(4, 4, 3, 4, 3, 4) in RR^6$.],
  label: <fig:main-vertex2>,
)

#cref(<fig:main-vertex1>, <fig:main-vertex2>) show $Lann$ for the codomino graph. In each figure, the left part displays a generic solution to~@eq:system on the graph, while the right part shows the polytope~$Lann$ and its vertices in the kernel basis.
In @fig:main-vertex1, $Lann$ has five vertices. The vertex $alpha = (0, 1)$ is bijective, as $|E^star|=|E without { {2,3},{5,6} }|=6$. One can verify that the remaining four vertices are injective-only (as at least three edge coordinates are null).
In @fig:main-vertex2, $Lann$ has three vertices, all of which are bijective.

For further details, we encourage the reader to consult @app:facets, which provides additional results on the relationships between vertex properties and the edge positivity inequalities from~#cref(<eq:Piplusalpha>), along with more detailed examples of polytopes and their vertices.

=== Probability of bijectivity. <sec:all-is-bijective>

@sec:non-unicyclic will show that the bijectivity of vertices is central for optimizing the matching rates achieved by a stable policy. It is thus natural to wonder how frequent (or rare) bijective vertices are. @prop:all-is-bijective gives a part of the answer.

#prop[
  Let $G$ be a surjective-only graph, and assume that the arrival rate vector $lambda$ is drawn according to a positive Lebesgue density over $Delta^(n-1)$, the standard simplex of $RR^n$. Then,
  #[
    #show math.equation.where(block: true): set align(center)
    #nonum($ bb(P) lr((#math-text[All vertices of #text(font: fonts.math)[$Lann$] are bijective]|(G, lambda)#math-text[ stabilizable]))= 1#math-text[.] $)
  ]
] <prop:all-is-bijective>

#proof[
  See @app:all-is-bijective.
]

@prop:all-is-bijective suggests that under random arrival rates, the polytope $Lann$ is likely to have only bijective vertices. This result also holds if each coordinate of $lambda$ follows a continuous, independent probability distribution, provided that the distribution's projection on $Delta^(n-1)$ has a positive measure and includes at least one vector $lambda$ for which $(G, lambda)$ is stabilizable. In practice, injective-only vertices may still occur, especially when the coordinates of $lambda$ display certain regularities, such as being proportional to node degrees (as in @fig:main-vertex1).
Moreover, injective-only vertices offer unique theoretical challenges worth exploring.

In a sense, @prop:all-is-bijective resembles the statement _with probability 1, a square matrix is invertible_: while generally true under suitable conditions, this does not imply that non-invertible matrices can be ignored.
