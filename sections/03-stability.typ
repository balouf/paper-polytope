#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *

= Stabilizability and the conservation equation. <sec:stability>

In this section, we establish the connection between stability and the structure of the compatibility graph.
@subsec:conservation
introduces the conservation equation, a system of linear equations satisfied by all matching-rate vectors.
@subsec:graph introduces the related concepts of
surjectivity, injectivity, and bijectivity
that will play a key role throughout the paper.
In @subsec:stabilizability,
we combine these concepts
to formulate new necessary and sufficient conditions
under which a compatibility graph~$G$
or a matching problem~$(G, lambda)$
is _stabilizable_ in the sense of @def:stability.
@subsec:examples illustrates these results
with early examples.

== Conservation equation. <subsec:conservation>

Computing the matching-rate vector achieved by a given stable policy
or characterizing the set of matching-rate vectors that can be achieved by stable policies
is a difficult problem _a priori_.
To circumvent this difficulty, we first establish a necessary condition known as the _conservation equation_.
This equation is satisfied by the matching-rate vectors achieved by all stable policies.
It asserts that, in a stable system, the arrival of items and their departure due to matches balance each other in the long run.
More formally, given a stable matching model~$(G, lambda, Phi)$,
the conservation equation~@eq:system
can be derived by dividing~@eq:Q-unfolded by~$t$
and taking the limit as~$t$ tends to infinity,
and it can be written in two equivalent forms,
either as a system of linear equations~@eq:system-equations
or in matrix form~@eq:system-matrix:
#share-align[
  #subequations(<eq:system>, text: smallcaps[ce])
  #tagged([(#nref(<eq:system>)–1)], <eq:system-equations>)[$ sum_(k in E_i) mu_k &= lambda_i, quad i in V, $]
  #tagged([(#nref(<eq:system>)–2)], <eq:system-matrix>)[$ A mu &= lambda, $]
]
where the $n times m$ matrix
$A = (a_(i, k))_(i in {1, 2, dots, n}, k in {1, 2, dots, m})$
is the _incidence_ matrix of the graph~$G$,
defined by $a_(i, k) = 1$ if edge~$e_k$ is incident to node~$v_i$
and $a_(i, k) = 0$ otherwise.
Using a conservation equation is common in queueing theory, but our contributions in this paper primarily stem from the novel mixed approach that combines graph theory and linear algebra, which we will elaborate on in the following sections.

The conservation equation @eq:system holds significant importance throughout this paper. While our primary focus is to understand the matching-rate vector, we often find it beneficial to temporarily depart from interpreting $lambda$ and $mu$ as vectors of arrival and matching rates in a matching model. Instead, we view the conservation equation as a linear equation with $lambda$ as a free variable and $mu$ as an unknown. This perspective allows us to explore various aspects of the equation and its implications.
In this context,
we will sometimes allow the coordinates of~$lambda$ and~$mu$ to be negative,
even if the vectors of arrival and matching rates
in a matching model have non-negative coordinates.

== Surjectivity, injectivity, and bijectivity. <subsec:graph>

#cref(<def:surjective>, <def:injective>, <def:bijective>, <def:only>) below
introduce the notions of _surjectivity_,
_injectivity_, and _bijectivity_ of a graph.
In a nutshell, a compatibility graph~$G$ is said to be
surjective (resp. injective, bijective)
if the linear map $mu |-> A mu$
defined by its incidence matrix~$A$
is surjective (resp. injective, bijective).
Interestingly, simple equivalent conditions exist
in terms of the graph structure.
As we will see later,
these notions are fundamental to studying
the stability of matching models
and the associated matching-rate vector.
In particular, we will see that
(i) a compatibility graph~$G$ is stabilizable
if and only if $G$ is surjective,
and (ii) the matching rates
in a stabilizable matching problem $(G, lambda)$
are independent of the policy~$Phi$
if and only if $G$ is bijective.
Toy examples are shown in @fig:surjective-injective,
and other illustrative examples are discussed in @subsec:examples.
The equivalence of the conditions given in
#cref(<def:surjective>, <def:injective>, <def:bijective>)
and the implications in @prop:dimensions
are proved in~@app:proofs-of-fullrefsubsecgraph.

#let example(shape, edges, caption) = panel(scale(90%, reflow: true, graph({
  let P = place-nodes(shape, d: 1.3)
  nodes(P)
  for (a, b) in edges { edge(P, a, b) }
})), caption)

#subfig(
  columns: (1fr, 1fr),
  align: top,
  example(bifan, ((1, 2), (1, 3), (4, 2), (4, 3)), [Graph that is neither surjective nor injective.\ Both $A^tr$ and $A$ have nullity~1.]),
  example(bifan, ((2, 1), (2, 3), (2, 4), (3, 1), (3, 4)), [Surjective-only graph.\
    The nullity of $A^tr$ is 0 and that of $A$ is 1.]),
  example(yshape, ((3, 1), (3, 2), (3, 4)), [Injective-only graph.\
    The nullity of $A^tr$ is 1 and that of $A$ is 0.]),
  example(yshape, ((3, 1), (3, 2), (3, 4), (1, 2)), [Bijective graph.\
    Both $A^tr$ and $A$ have nullity~0.]),
  caption: [Examples of graphs. The nullity of a matrix is the dimension of its kernel.],
  label: <fig:surjective-injective>,
)

#dfn(name: [Surjective graph])[
  Consider a simple graph $G = (V, E)$
  with $n$ nodes and $m$ edges.
  Let~$A$ denote the $n times m$ incidence matrix of~$G$.
  The graph~$G$ is called _surjective_
  if one of the following equivalent conditions is satisfied:
  #statements[
    + #item(<cond:surjective-1>)
      The function $mu in RR^m |-> A mu in RR^n$ is surjective.
    + #item(<cond:surjective-2>)
      For each $lambda in RR^n$,
      the equation $A mu = lambda$
      of unknown $mu in RR^m$
      has at least one solution.
    + #item(<cond:surjective-3>)
      The left kernel of the matrix~$A$ is trivial.
    + #item(<cond:surjective-4>)
      Each connected component of the graph~$G$ is non-bipartite; in other words, each connected component of~$G$ contains at least one odd cycle.
  ]
] <def:surjective>

#dfn(name: [Injective graph])[
  Consider a simple graph $G = (V, E)$
  with $n$ nodes and $m$ edges.
  Let~$A$ denote the $n times m$ incidence matrix of~$G$.
  The graph~$G$ is called _injective_
  if one of the following equivalent conditions is satisfied:
  #statements[
    + #item(<cond:injective-1>)
      The function $mu in RR^m |-> A mu in RR^n$ is injective.
    + #item(<cond:injective-2>)
      For each $lambda in RR^n$,
      the equation $A mu = lambda$
      of unknown $mu in RR^m$
      has at most one solution.
    + #item(<cond:injective-3>)
      The right kernel of the matrix~$A$ is trivial.
    + #item(<cond:injective-4>)
      Each connected component of the graph~$G$
      contains at most one odd cycle and no even cycle;
      in other words, each connected component of~$G$
      is either a tree or a unicyclic graph with an odd cycle.
  ]
] <def:injective>

#dfn(name: [Bijective graph])[
  Consider a simple graph~$G = (V, E)$
  with $n$~nodes and $m$~edges.
  Let $A$ denote the $n times m$ incidence matrix of~$G$.
  The graph~$G$ is called _bijective_
  if the following equivalent conditions are satisfied:
  #statements[
    + #item(<cond:bijective-1>)
      The function $mu in RR^m |-> A mu in RR^n$ is bijective.
    + #item(<cond:bijective-2>)
      For each $lambda in RR^n$,
      the equation $A mu = lambda$
      of unknown $mu in RR^m$
      has exactly one solution.
    + #item(<cond:bijective-3>)
      The matrix~$A$ is invertible.
    + #item(<cond:bijective-4>)
      Each connected component of the graph~$G$
      contains one cycle and this cycle is odd.
  ]
] <def:bijective>

#dfn(name: [Surjective-only graph, injective-only graph])[
  A simple graph~$G$ is called
  _surjective-only_ (resp. _injective-only_)
  if~$G$ is surjective but not injective
  (resp. injective but not surjective).
] <def:only>
The following proposition
gives necessary conditions for surjectivity and injectivity
in terms of the number of nodes and edges in the graph.

#prop[
  Consider an undirected graph~$G = (V, E)$
  with $n$ nodes and $m$ edges.
  #statements[
    + #item(<cond:dimensions-1>)
      If~$G$ is surjective, then $n <= m$.
    + #item(<cond:dimensions-2>)
      If~$G$ is injective, then $n >= m$.
    + #item(<cond:dimensions-3>)
      If~$G$ is bijective, then $n = m$.
    + #item(<cond:dimensions-4>)
      If $G$ is surjective,
      then $G$ is also injective
      if and only if $n = m$.
    + #item(<cond:dimensions-5>)
      If $G$ is injective,
      then $G$ is also surjective
      if and only if $n = m$.
  ]
] <prop:dimensions>

== Stabilizability of a graph and of a matching problem. <subsec:stabilizability>

Combining the conservation equation with the notions of @subsec:graph yields
necessary and sufficient conditions for stabilizability, first for a compatibility
graph~$G$ and then for a matching problem~$(G, lambda)$.

=== Stabilizable compatibility graph. <subsec:stability-region-nonempty>

@prop:stability-region-nonempty characterizes stabilizable graphs. The
equivalence is due to @MM16[Theorem~1]; casting it through the alternative
characterizations of surjectivity of @def:surjective (e.g., a trivial left
kernel) does not seem to have been exploited before in the stochastic-matching
literature, and will be convenient later.

#prop[
  Let~$G$ be a compatibility graph. The following are equivalent:
  #statements[
    + #item(<cond:stability-region-nonempty>)
      the graph~$G$ is stabilizable;
    + #item(<cond:stability-region-nonempty-1>)
      the graph~$G$ is surjective (equivalently, by @def:surjective, each connected component of~$G$ is non-bipartite).
  ]
] <prop:stability-region-nonempty>

In the remainder, we use the words "stabilizable" and "surjective"
interchangeably for a graph and, unless stated otherwise, we assume that the
graph~$G$ is surjective.

=== Stabilizable matching problem: a unifying theorem. <subsec:stability-region-form>

We now turn to the stabilizability of a matching problem~$(G, lambda)$.
As recalled in @subsubsec:stability,
both #gls("ml") and #gls("fcfm") stabilize the model
whenever it is stabilizable~@MM16 @MBM21.
@prop:stability-region-form gathers the equivalent characterizations of stabilizability.
The equivalence
#nref(<cond:stability-region-form-1>)
$<==>$ #nref(<cond:stability-region-form-2>) is due to @MM16,
who already observe that these conditions can be met
only if the compatibility graph~$G$ is non-bipartite (i.e., surjective).
The implication
#nref(<cond:stability-region-form-2>)
$thick ==> thick$ #nref(<cond:stability-region-form-3>)
is due to @C22.
Our main contribution is the implication
#nref(<cond:stability-region-form-3>)
$thick ==> thick$ #nref(<cond:stability-region-form-2>),
concurrently with @BMM21
(also see discussion in @sec:state-of-the-art),
plus the equivalent condition #nref(<cond:stability-region-form-4>),
which is a by-product of #nref(<cond:stability-region-form-3>).

#prop(name: [Unifying theorem: stabilizability])[
  Consider a matching problem $(G, lambda)$ with $lambda in Rp^n$; unlike
  elsewhere in this section, the graph~$G$ is _not_ assumed surjective here. The
  following conditions are equivalent:
  #statements[
    + #item(<cond:stability-region-form-1>)
      The matching problem $(G, lambda)$ is stabilizable.
    + #item(<cond:stability-region-form-2>)
      For each independent set $cI in ind$,
      we have $sum_(i in cI) lambda_i
      < sum_(i in V(cI)) lambda_i$, where $V(cI) = union.big_(i in cI) V_i$ is the neighbor set of~$cI$.
    + #item(<cond:stability-region-form-3>)
      The graph~$G$ is surjective and the conservation equation~@eq:system
      admits a solution $mu in Rp^m$ (with strictly positive components).
    + #item(<cond:stability-region-form-4>)
      The conservation equation~@eq:system admits a
      solution $mu in Rnn^m$ whose support graph
      $G^star = (V, {k in E : mu_k > 0})$ is surjective.
  ]
] <prop:stability-region-form>

#proof[
  Conditions~#nref(<cond:stability-region-form-1>)--#nref(<cond:stability-region-form-4>)
  are proved equivalent in
  @app:proofs-of-fullrefsubsecstability-region-form, using results
  from~@MM16 @C22.
]

Conditions~#nref(<cond:stability-region-form-2>) and~#nref(<cond:stability-region-form-3>)
can be verified in polynomial time
with respect to $n$ and~$m$.
One might expect that the time complexity to verify condition~#nref(<cond:stability-region-form-2>) is exponential in the general case, considering that the number of independent sets grows exponentially fast with the number~$n$ of classes. However, @MM16[Proposition~1] proved that there exists a polynomial algorithm for verifying this condition. Note that this verification process is indirect in that it involves constructing a bipartite double cover of~$G$.
In contrast, condition~#nref(<cond:stability-region-form-3>) offers a more direct, polynomial-time method to verify the stabilizability of a matching problem~$(G, lambda)$.
To present this approach more explicitly, we differentiate between two cases based on whether the graph~$G$, assumed to be surjective, is surjective-only or bijective.

#rem[
  As observed by @C22[Lemma~12],
  if the graph~$G$ is surjective,
  condition~#nref(<cond:stability-region-form-3>) in @prop:stability-region-form
  gives a simple way of generating vectors~$lambda in RR_(>= 0)^n$ such that the problem $(G, lambda)$ is stabilizable: it suffices to take $lambda = A mu$ for some $mu in Rp^m$. For instance, if $mu = (beta, dots, beta)$ for some $beta > 0$, then the coordinates of $lambda$ are proportional to the degree of each node.
] <rem:degree-proportional>

#paragraph[Verify stabilizability when $G$ is bijective.]
If the graph~$G$ is bijective, then the matrix~$A$ is invertible, and~@eq:system has a unique solution, namely $A^(-1) lambda$.
@prop:stability-region-form implies that the matching problem $(G, lambda)$ is stabilizable if and only if all coordinates of $A^(-1) lambda$ are positive.
The special case of bijective graphs will be investigated in detail in @sec:unicyclic, where we will provide a more direct expression for $A^(-1) lambda$.

#paragraph[Verify stabilizability when $G$ is surjective-only.]
If the compatibility graph~$G$ is surjective-only, @eq:system has multiple solutions.
To determine if one of these solutions is positive and thus satisfies
@prop:stability-region-form#nref(<cond:stability-region-form-3>),
it suffices to solve a linear optimization problem
that searches for a solution to~@eq:system
whose smallest coordinate is as large as possible:
$
  limits("Maximize")_(z = (z_1, z_2, dots, z_(m+1)) in RR^(m+1))
  quad &
  z_(m+1), #<equate:revoke> \
  "Subject to"
  quad &
  A (z_1, z_2, dots, z_m)^tr = lambda, #<eq:linear> \
  & z_i >= z_(m+1), quad i in {1, 2, dots, m}. #<equate:revoke>
$
Here, the first $m$ coordinates of the vector~$z$ are the coordinates of a vector~$mu in RR^m$
that satisfies~@eq:system,
and the last coordinate of~$z$
is the smallest coordinate of this vector~$mu$.
Indeed, the equality constraint means that $mu$ satisfies~@eq:system,
and the inequality constraint
means that the last coordinate of~$z$
is less than or equal to its other coordinates.
The value to maximize is
the last coordinate of the vector~$z$.
If $z$ is a solution to~@eq:linear, we call the corresponding vector $mu in RR^m$ a _maximin_ solution to~@eq:system.

The optimization problem~@eq:linear
is a textbook linear optimization problem.
It can be solved
with a time complexity that is polynomial
in the number~$n$ of nodes
and the number~$m$ of edges using many methods,
for instance the interior-point method, see @K84.

The linear optimization problem~@eq:linear
has a solution with positive coordinates
if and only if~@eq:system
has a solution with positive coordinates.
According to @prop:stability-region-form,
this is equivalent to saying that
the matching problem $(G, lambda)$ is stabilizable.
Therefore, to verify if
a matching problem $(G, lambda)$ is stabilizable,
it suffices to find a solution to
the linear optimization problem~@eq:linear
and to check if its last coordinate is positive.

#rem[
  Observe that the optimization problem~@eq:linear
  always has solutions with finite coordinates.
  Indeed, the set of vectors
  that satisfy the constraints
  of~@eq:linear
  contains at least one valid solution with real-valued coordinates (this is again a consequence of the surjectivity of~$G$). We just need to consider an arbitrary solution $mu$ of~@eq:system (see @sec:particular-solution for a concrete example using the Moore-Penrose inverse) and to let $z_mu = (mu_1, mu_2, dots, mu_m, min(mu))$, where $min(mu)$ is the smallest coordinate of the vector~$mu$.
  Any solution better than $z_mu$ has all its coordinates lower-bounded by $min(mu)$ and upper-bounded by
  $max(lambda) - min(0, (n-2) min(mu))$. The latter bound is obtained by observing that, if edge~$k$ is incident to node~$i$ and if $(mu'_1, mu'_2, dots, mu'_m, x')$ is a solution to~@eq:linear such that $x' >= min(mu)$, then $mu'_k = lambda_i - sum_(ell in E_i without k) mu'_ell$ by~@eq:system. We then use the inequalities $lambda_i <= max(lambda)$ and $sum_(ell in E_i without k) mu'_ell >= min(0, (n-2) x') >= min(0, (n-2) min(mu))$ (this latter inequality is obtained by distinguishing two cases, depending on whether $min(mu) >= 0$ or $min(mu) < 0$). Therefore, the solutions better than $z_mu$ belong to a compact set of $RR^(m+1)$, which ensures the existence of an optimal solution with finite coordinates.
]

== Early examples. <subsec:examples>

We now provide examples that illustrate the stabilizability results of #cref(<prop:stability-region-nonempty>, <prop:stability-region-form>) as well as our definitions of surjectivity, injectivity, and bijectivity. These examples will also introduce useful notions that will be further explored in #cref(<sec:unicyclic>, <sec:general>, <sec:non-unicyclic>).

=== Bijective graphs. <subsubsec:bijective>

We first consider connected compatibility graphs~$G$
that are both surjective and injective:
the graph contains exactly one cycle, and this cycle is odd.
According to @def:bijective, @eq:system
has a unique solution for each vector $lambda in RR^n$ of arrival rates.
@prop:stability-region-form implies that
the matching problem $(G, lambda)$ is stabilizable
if and only if
the coordinates of this solution are positive,
in which case this solution gives the matching rates
achieved by _all_ stable matching policies.
By @rem:degree-proportional,
one can always exhibit
a vector $lambda in Rp^n$ of arrival rates
such that the matching problem $(G, lambda)$ is stabilizable.

#subfig(
  columns: 1,
  placement: bottom,
  grid(columns: (4fr, 5fr), align: top, panel(graph({
    let P = place-nodes(((2, 1, 0), (3, 1, -60)), d: 3, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $(lambda_1 + lambda_2 - lambda_3)/2$, side: "above")
    edge(P, 1, 3, label: $(lambda_1 + lambda_3 - lambda_2)/2$, side: "left")
    edge(P, 2, 3, label: $(lambda_2 + lambda_3 - lambda_1)/2$, side: "right")
  }), [Matching rates in the triangle graph $cC_3$.], lbl: <fig:triangle>),
  panel(graph({
    let P = place-nodes(yshape, d: 3, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $(lambda_1 + lambda_2 - macron(lambda)_3)/2$, side: "left")
    edge(P, 1, 3, label: $(lambda_1 + macron(lambda)_3 - lambda_2)/2$, side: "above", sloped: true)
    edge(P, 2, 3, label: $(lambda_2 + macron(lambda)_3 - lambda_1)/2$, side: "below", sloped: true)
    edge(P, 3, 4, label: $lambda_4$, side: "above")
  }), [Matching rates in the paw graph.
    $macron(lambda)_3 = lambda_3 - lambda_4$ denotes the residual rate that class~$3$ can provide to classes~$1$ and~$2$.],
    lbl: <fig:pan>)),
  grid(columns: (2.5fr, 4fr), align: top, panel(graph({
    let P = place-nodes(bifan, d: 3, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $2 lambda_1 lambda_2 + alpha$, side: "above", sloped: true)
    edge(P, 1, 3, label: $2 lambda_1 lambda_3 - alpha$, side: "below", sloped: true)
    edge(P, 2, 4, label: $2 lambda_2 lambda_4 - alpha$, side: "above", sloped: true)
    edge(P, 4, 3, label: $2 lambda_3 lambda_4 + alpha$, side: "below", sloped: true)
  }), [Matching rates in the square graph $cC_4$ with the normalization $lambda_1 + lambda_4 = lambda_2 + lambda_3 = 1/2$. This graph is not stabilizable.],
    lbl: <fig:square>),
  panel(graph({
    let P = place-nodes(bifan, d: 3, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $2 lambda_1 macron(lambda)_2 + alpha$, side: "above", sloped: true)
    edge(P, 1, 3, label: $2 lambda_1 macron(lambda)_3 - alpha$, side: "below", sloped: true)
    edge(P, 2, 4, label: $2 macron(lambda)_2 lambda_4 - alpha$, side: "above", sloped: true)
    edge(P, 4, 3, label: $2 macron(lambda)_3 lambda_4 + alpha$, side: "below", sloped: true)
    edge(P, 2, 3, label: $beta$, side: "right")
  }), [Matching rates in the diamond graph with the normalization $lambda_1 + lambda_4 = 1/2$. $2 beta = lambda_2 + lambda_3 - lambda_1 - lambda_4 = lambda_2 + lambda_3 - 1/2$ is the difference between the arrival rates of the inner part ${2, 3}$ and the outer part ${1, 4}$.
    $macron(lambda)_2 = lambda_2 - beta$ and $macron(lambda)_3 = lambda_3 - beta$ represent the residual rates that classes~$2$ and~$3$ can provide to classes~$1$ and~$4$, and they are such that $lambda_1 + lambda_4 = macron(lambda)_2 + macron(lambda)_3 = 1/2$, as in @ex:square.],
    lbl: <fig:diamond>)),
  [#figure(graph({
    let P = place-nodes(((2, 1, 90), (3, 1, 30), (4, 3, 0), (5, 4, 30), (6, 4, -30)), d: 3, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $(lambda_1 + lambda_2 - lambda_3 + alpha)/2$, side: "left")
    edge(P, 1, 3, label: $(lambda_1 + lambda_3 - lambda_2 - alpha)/2$, side: "below", sloped: true)
    edge(P, 2, 3, label: $(lambda_2 + lambda_3 - lambda_1 - alpha)/2$, side: "above", sloped: true)
    edge(P, 3, 4, label: $alpha$, side: "above")
    edge(P, 5, 6, label: $(lambda_5 + lambda_6 - lambda_4 + alpha)/2$, side: "right")
    edge(P, 4, 5, label: $(lambda_4 + lambda_5 - lambda_6 - alpha)/2$, side: "above", sloped: true)
    edge(P, 4, 6, label: $(lambda_4 + lambda_6 - lambda_5 - alpha)/2$, side: "below", sloped: true)
  }), caption: [Matching rates in the kayak paddle $KP_(3, 3, 1)$.]) <fig:kayak>],
  caption: [Examples of @subsec:examples.],
  label: <fig:examples>,
)

#exa(name: [Triangle])[
  If~$G$ is the triangle graph $cC_3$, and the vector $lambda = (lambda_1, lambda_2, lambda_3)$ is given, the solution to~@eq:system is unique and shown in @fig:triangle. Indeed, a triangle graph contains a unique cycle which is odd, hence it is bijective according to @def:bijective. According to @prop:stability-region-form#nref(<cond:stability-region-form-3>), $(G, lambda)$ is stabilizable if and only if all coordinates of the unique solution of~@eq:system are positive. This condition is equivalent to @prop:stability-region-form#nref(<cond:stability-region-form-2>), which states that $lambda_1 < lambda_2 + lambda_3$, $lambda_2 < lambda_1 + lambda_3$, and $lambda_3 < lambda_1 + lambda_2$. Alternatively, this condition can be expressed as $lambda_1$, $lambda_2$, and $lambda_3$ being the lengths of the sides of a non-degenerate triangle (i.e., they satisfy the triangle inequality). Under these conditions, the model $(G, lambda, Phi)$ is stable if $Phi$ is for instance the (unique) greedy policy adapted to~$G$ (@prop:Kn-greedy-policy shows that a complete graph~$G$ admits a unique greedy policy~$Phi$).
] <ex:triangle>

#exa(name: [Paw graph])[
  If $G$ is a paw graph, the solution to~@eq:system is again unique and shown in @fig:pan. Here, $macron(lambda)_3 = lambda_3 - lambda_4$ is the residual rate of class~$3$ after accounting for the needs of class~$4$. After this subtraction, the matching rates along edges ${1, 2}$, ${1, 3}$, and ${2, 3}$
  are defined as in the triangle graph of @fig:triangle.

  It is important to note that, while the existence of a matching-rate vector with positive coordinates guarantees that a greedy policy like #gls("ml") is stable, there may still exist greedy policies that are unstable. Consider, for instance, the paw graph of @fig:pan and a #glslong("hrf") policy where edges ${1, 3}$ and ${2, 3}$ offer higher rewards than ${3, 4}$.
  Even if the problem is stabilizable, this policy might select edge ${3, 4}$ at a slower rate than class-4 items arrive, causing instability see @MM16[Section~5].
] <ex:paw>

=== Bipartite graph (neither injective nor surjective).

Besides explaining intuitively why bipartite graphs
cannot be stabilized,
the following example will prepare the ground
for @ex:diamond.

#exa(name: [Square graph])[
  @fig:square shows a square graph $cC_4$.
  This graph is not surjective because it is bipartite with parts ${1, 4}$ (called the outer part) and ${2, 3}$ (inner part). Therefore, according to @prop:stability-region-nonempty, this graph is not stabilizable. Yet, given a vector $lambda = (lambda_1, lambda_2, lambda_3, lambda_4)$ of arrival rates, @eq:system may still have a solution with positive coordinates.
  This does not contradict @prop:stability-region-form,
  as @cond:stability-region-form-3
  also requires the graph~$G$ to be surjective.
  Assuming unit normalization, the conservation equation @eq:system-matrix has a solution if and only if
  $ lambda_1 + lambda_4 = lambda_2 + lambda_3 = 1/2 thin "." $ <eq:square>
  If~@eq:square is satisfied, the solutions to~@eq:system can be described with a parameter $alpha$ as shown in @fig:square:
  starting from the particular solution
  $mu =$ $(2 lambda_1 lambda_2,$ $2 lambda_1 lambda_3,$ $2 lambda_2 lambda_4,$ $2 lambda_3 lambda_4)$,
  all solutions can be generated by alternately adding and subtracting $alpha$ along the (even) cycle 1--2--4--3.
  The positive solutions correspond to values of $alpha$ such that $-2 min(lambda_1 lambda_2, lambda_3 lambda_4) < alpha < 2 min(lambda_1 lambda_3, lambda_2 lambda_4)$.

  To understand why the matching problem $(cC_4, lambda)$
  is not stabilizable even when @eq:system
  has a solution with positive coordinates,
  let us focus on the system dynamics.
  We can use~@eq:Q-unfolded to show that
  the difference in total queue size
  between the outer part ${1, 4}$
  and the inner part ${2, 3}$
  satisfies
  $Q_(t, 1) + Q_(t, 4) - (Q_(t, 2) + Q_(t, 3))
  = L_(t, 1) + L_(t, 4) - (L_(t, 2) + L_(t, 3))$
  for each $t in NN$.
  Therefore,
  the stochastic process $(Q_(t, 1) + Q_(t, 4) - (Q_(t, 2) + Q_(t, 3)), t in NN)$,
  which happens to be a Markov chain in this example,
  is a random walk on the integer number line
  ${dots, -2, -1, 0, 1, 2, dots}$,
  with transition probability proportional to
  $lambda_1 + lambda_4$ in the increasing direction
  and to $lambda_2 + lambda_3$ in the decreasing direction.
  If @eq:square is not satisfied,
  this random walk is transient,
  and the difference between the queue sizes of the two parts grows linearly with time.
  On the other hand, if @eq:square is satisfied, then the random walk does not have this bias, but the model is still unstable because the corresponding Markov chain is null recurrent#footnote[Some existing studies of matching in bipartite graphs solve this issue by coupling arrivals in the two components, see @AW12 @BGM13 @CKW09, or by assuming that items have a finite patience time, as in @JMRS20.].
] <ex:square>

=== Surjective-only graphs. <subsubsec:surjective-graphs>

We finally consider a compatibility graph~$G$ that is surjective but not injective.
In other words, the graph~$G$ is stabilizable
and~@eq:system
has an infinite number of solutions.
The achievability of these solutions by a stable matching policy will be discussed in @sec:non-unicyclic.

#exa(name: [Diamond (double-fan) graph])[
  @fig:diamond shows the diamond graph~$D$, that is, a square graph with an additional edge between nodes~$2$ and~$3$. Compared to @ex:square, this additional edge makes the graph non-bipartite, and therefore surjective, so that the graph is stabilizable according to @prop:stability-region-nonempty. For ease of computation, we assume that the vector $lambda = (lambda_1, lambda_2, lambda_3, lambda_4)$ of arrival rates is normalized so that $lambda_1 + lambda_4 = 1/2$.
  Under this assumption, and with $beta = 1/2 (lambda_2 + lambda_3 - lambda_1 - lambda_4)
  = 1/2 (lambda_2 + lambda_3) - 1/4$,
  $macron(lambda)_2 = lambda_2 - beta$, and $macron(lambda)_3 = lambda_3 - beta$,
  the general solution to~@eq:system can be described with a parameter $alpha$ as shown in @fig:diamond.
  After subtracting~$beta$ from $lambda_2$ and $lambda_3$, the solutions to~@eq:system for all edges
  but~${2, 3}$ are exactly the same as in the square graph of @ex:square.

  According to @prop:stability-region-form#nref(<cond:stability-region-form-2>), the matching problem $(D, lambda)$ is stabilizable if and only if
  $
    lambda_2 &< lambda_1 + lambda_3 + lambda_4,
    #h(45pt) &
    lambda_3 &< lambda_1 + lambda_2 + lambda_4,
    #h(45pt) &
    lambda_1 + lambda_4 &< lambda_2 + lambda_3,
  $ <eq:diamond-stabilizability>
  that is,
  $macron(lambda)_3 > 0$,
  $macron(lambda)_2 > 0$,
  and $beta > 0$.
  If these inequalities are satisfied, the positive solutions correspond to values of $alpha$ such that $-2 min(lambda_1 macron(lambda)_2, macron(lambda)_3 lambda_4) < alpha < 2 min(lambda_1 macron(lambda)_3, macron(lambda)_2 lambda_4)$.
  Intuitively, compared to the square graph, stabilizable matching problems $(D, lambda)$ have a positive difference of $2 beta$ between the arrival rates of the inner part ${2, 3}$ and the outer part ${1, 4}$. This difference is absorbed by the central edge ${2, 3}$, which has matching rate $beta$.
  Like @ex:triangle and unlike @ex:paw, the matching model $(D, lambda, Phi)$ is stable for every greedy policy~$Phi$ provided that~@eq:diamond-stabilizability is satisfied (as shown in @cor:max-greedy in~@app:minimal).
] <ex:diamond>

#exa(name: [Kayak paddle graph])[
  @fig:kayak shows a kayak paddle $KP_(3, 3, 1)$, consisting of two triangles linked by an edge.
  According to @prop:stability-region-form, the matching problem $(G, lambda)$ is stabilizable if and only if there exists $alpha > 0$ such that $(lambda_1, lambda_2, lambda_3 - alpha)$ and $(lambda_4 - alpha, lambda_5, lambda_6)$ are the arrival rate vectors of two stabilizable triangle graphs $cC_3$.
  The solutions to~@eq:system can be described by varying $alpha$ as shown in @fig:kayak. Assuming the matching problem $(G, lambda)$ is stabilizable, the solutions to~@eq:system with positive coordinates correspond to the values of $alpha$ such that
  #[
    #show math.equation.where(block: true): set align(center)
    #nonum($ max(0, lambda_3 - lambda_1 - lambda_2, lambda_4 - lambda_5 - lambda_6) < alpha < min(lambda_3 - |lambda_2 - lambda_1|, lambda_4 - |lambda_5 - lambda_6|)"." $)
  ]
  Intuitively, solutions with positive coordinates have a positive matching rate $alpha$ along edge ${3, 4}$. After subtracting this rate from $lambda_3$ and $lambda_4$, the subgraphs restricted to nodes $1$, $2$, and $3$ and to nodes $4$, $5$, and $6$, respectively, behave like the triangle of @fig:triangle.
  Like @ex:paw and unlike #cref(<ex:triangle>, <ex:diamond>), the fact that $(G, lambda)$ is stabilizable does not guarantee the stability of all greedy policies.
] <ex:paddle>

== Closed-form solution for bijective graphs. <sec:unicyclic>

Among stabilizable (surjective) graphs, the bijective ones ($n = m$: each connected
component is unicyclic with an odd cycle) are special. By @def:bijective, the
conservation equation~@eq:system then has the unique solution
$mu = A^(-1) lambda$, which is the matching-rate vector of _every_ stable policy,
and $(G, lambda)$ is stabilizable if and only if this solution is positive.
Surjective-only graphs ($n < m$), for which~@eq:system has infinitely many
solutions, are studied in #cref(<sec:general>, <sec:non-unicyclic>).

@prop:unicyclic gives a closed form for $mu = A^(-1) lambda$ that avoids the
matrix inversion and exposes the monotonicity of the matching rates in the arrival
rates; we take $G$ connected without loss of generality. A similar formula appears as @KAG23[Theorem~4.1] in the (stability-free)
reward-maximization setting; the two derivations are independent and roughly
contemporaneous (the first preprints of @KAG23 and of our own @BCM21
both date to 2021). @prop:unicyclic treats only the bijective case, whereas the formula of @KAG23 also covers the tree components that the optimal basis of their static-planning problem may contain, the surplus of one node per tree being absorbed by a slack variable; the restriction to the bijective case simplifies both the statement and the proof.

#prop[
  Consider a problem $(G, lambda)$
  with a compatibility graph~$G = (V, E)$
  that is connected and bijective,
  and consider an edge~$k in E$.
  Let $mu$ be the unique solution of~@eq:system.
  #statements[
    + #item(<cond:unicyclic-1>)
      If edge~$k$ does not belong
      to the (unique odd) cycle of the graph~$G$,
      then edge~$k$ separates the graph~$G$
      into two parts, namely a tree and a unicyclic graph.
      If $T_k subset V$ denotes
      the set of nodes that belong to the tree
      (including one endpoint of edge~$k$),
      then the matching rate along edge~$k$ is given by
      $
        mu_k
        = sum_(i in T_k)
        (-1)^(d_(i, k)) lambda_i,
      $ <eq:unicyclic-border>
      where $d_(i, k)$ is the distance between node~$i$ and edge~$k$,
      defined as the distance between node~$i$ and the closest endpoint of edge~$k$.
    + #item(<cond:unicyclic-2>)
      If edge~$k$ belongs to the (unique odd) cycle of the graph~$G$,
      then the matching rate along edge~$k$ is
      $
        mu_k
        = 1/2 lr((
          sum_(i in V)
          (-1)^(d_(i, k)) lambda_i
        )).
      $ <eq:unicyclic-cycle>
  ]
] <prop:unicyclic>

#proof[
  See @app:unicyclic.
]

One can check that #cref(<ex:triangle>, <ex:paw>) in @subsubsec:bijective follow the pattern predicted by @prop:unicyclic. @app:unicyclic provides two additional examples that illustrate the proposition. In general, we
remark that the influence of the arrival rate of a node on the matching rate along
an edge only depends on the parity of the distance between the edge and the node; the
actual distance does not. In particular, even in a very large bijective graph, a node
far away from an edge has the same (although possibly reversed) impact on this edge's
matching rate as an endpoint of the edge.
