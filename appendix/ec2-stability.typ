#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *

#let colsep = h(1.2cm)

= Supplementary material of #fullref(<sec:stability>). <app:graph>

== Proofs of #fullref(<subsec:graph>). <app:proofs-of-fullrefsubsecgraph>

#proof(title: [Proof of #cref(<def:surjective>)])[
The equivalence of~#nref(<cond:surjective-1>), #nref(<cond:surjective-2>),
and #nref(<cond:surjective-3>) is a well-known result
in linear algebra.
We prove that conditions~#nref(<cond:surjective-3>)
and~#nref(<cond:surjective-4>) are equivalent.
This proof is adapted from @C04[Lemma~2.2.3].

The key argument consists of observing
that a vector $x = (x_1, x_2, dots, x_n) in RR^n$
belongs to the left kernel of the matrix~$A$ if and only if
#nonum($
  sum_(i = 1)^n x_i a_(i, k) = 0,
  quad k in {1, 2, dots, m}.
$)
For each $k in {1, 2, dots, m}$,
the $k$-th equation reads $x_j = - x_i$,
where $i$ and $j$ are the endpoints of edge~$k$.
An induction argument shows that,
for every path $i_1, i_2, dots, i_k$
in the graph~$G$,
we have $x_(i_p) = (-1)^(p-1) x_(i_1)$
for each $p in {1, 2, dots, k}$.

First assume that condition~#nref(<cond:surjective-4>) is satisfied.
Let $x in RR^n$ be a vector of the left kernel of the matrix~$A$.
Since each connected component of~$G$ is non-bipartite,
for each $i in V$,
there exists a path of length say~$ell$
that connects node~$i$ to a cycle
$i_1, i_2, dots, i_p, i_(p+1) = i_1$
consisting of an odd number~$p$ of nodes.
We then obtain $x_i = (-1)^(ell+p+ell) x_i = - x_i$,
which implies that $x_i = 0$.
Therefore, the left kernel of $A$ is trivial,
meaning that condition~#nref(<cond:surjective-3>) is satisfied.

On the contrary,
if condition~#nref(<cond:surjective-4>) is not satisfied,
then there exists a connected component of~$G$
that is bipartite with parts $V_+$ and $V_-$.
We build a non-zero vector in the left kernel of $A$ by choosing
$x_i = 1$ for each $i in V_+$,
$x_i = -1$ for each $i in V_-$,
and $x_i = 0$ for each $i in V without (V_+ union V_-)$.
This implies that condition~#nref(<cond:surjective-3>) is not satisfied.
]

#proof(title: [Proof of #cref(<def:injective>)])[
The equivalence of conditions~#nref(<cond:injective-1>), #nref(<cond:injective-2>),
and #nref(<cond:injective-3>) is a well-known result
in linear algebra.
We now prove that conditions~#nref(<cond:injective-3>)
and~#nref(<cond:injective-4>) are equivalent.

We first assume that the graph~$G$ is connected, and we distinguish the following two cases:
- If~$G$ is non-bipartite, according to @def:surjective, the nullity of $A^tr$ is~0.
  The rank-nullity theorem implies that the rank of $A^tr$ is~$n$, so that the rank of $A$ is also~$n$.
  A second application of the rank-nullity theorem implies that the nullity of $A$ is $m - n$.
  In particular, $ker(A) = {0}$ if and only if $m = n$.
- If $G$ is bipartite, any non-zero vector of the left kernel of $A$ must be parallel (collinear) to the non-zero vector $x$ constructed in the proof of @def:surjective. This parallelism is due to the constraints $x_i=-x_j$ for all edges ${i,j}$. Based on this, the nullity of $A^tr$ is~1,
  and we conclude from another double application of the rank-nullity theorem that the nullity of $A$ is $m - n + 1$. In particular, $ker(A) = {0}$ if and only if $m = n - 1$.
All in all, we obtain that condition~#nref(<cond:injective-3>) is true
if and only if
either the graph~$G$ is non-bipartite
and contains as many edges as nodes,
or the graph~$G$ is bipartite
and contains one less edge than it contains nodes.
This, in turn, is equivalent to condition~#nref(<cond:injective-4>).

If the graph~$G$ is not connected,
we can rewrite~$A$ as a block matrix
in which each block corresponds to a connected component,
and we can then use the previous argument
to prove the equivalence for each connected component.
]

#proof(title: [Proof of #cref(<def:bijective>)])[
The function $mu in RR^m |-> A mu in RR^n$ is bijective
if and only if it is both surjective and injective.
Hence, the equivalence of
conditions~#nref(<cond:bijective-1>) to~#nref(<cond:bijective-4>)
follows directly from #cref(<def:surjective>, <def:injective>).
]

#proof(title: [Proof of #cref(<prop:dimensions>)])[
These statements (transposed to $A$) are again well-known in linear algebra.
]

== Proof of @prop:stability-region-form in #fullref(<subsec:stability-region-form>). <app:proofs-of-fullrefsubsecstability-region-form>

We first note that condition~#nref(<cond:stability-region-form-2>) alone implies that
every connected component of~$G$ is non-bipartite, i.e. that~$G$ is surjective: a
bipartite component with parts~$P$ and~$Q$, _both non-empty_, would, applying
#nref(<cond:stability-region-form-2>) to the independent sets $cI = P$ and $cI = Q$
(for which $V(cI) = Q$ and $V(cI) = P$, respectively), force both
$sum_(i in P) lambda_i < sum_(i in Q) lambda_i$ and
$sum_(i in Q) lambda_i < sum_(i in P) lambda_i$, a contradiction; and a component
reduced to a single isolated vertex~$v$ (the degenerate case of an empty part) is
excluded directly, since $cI = {v}$ would give
$lambda_v < sum_(i in V({v})) lambda_i = 0$, impossible as $lambda > 0$.
The equivalences below therefore require no standing surjectivity assumption.

Equivalence of~#nref(<cond:stability-region-form-1>)
and~#nref(<cond:stability-region-form-2>)
follows from @MM16[Proposition~2 and Theorem~2].
For completeness, we observe that @MM16[Proposition~2] is proved
under the assumption that
the matching policy~$Phi$ is greedy and deterministic
and that the state space $(cS, | #sym.dot |)$ has a particular form,
but we can verify that
the argument remains valid under the assumptions of @subsec:model.
We now prove that~#nref(<cond:stability-region-form-2>)
and~#nref(<cond:stability-region-form-3>)
are equivalent.
Condition~#nref(<cond:stability-region-form-2>)
implies condition~#nref(<cond:stability-region-form-3>) because
(a) according to~@MM16,
under condition~#nref(<cond:stability-region-form-2>),
$(G, lambda, Phi)$ is stable when $Phi$ is the #gls("ml") policy, and
(b) the associated vector~$mu$ of matching rates
satisfies condition~#nref(<cond:stability-region-form-3>)
by ergodicity: $A mu = lambda$ and $mu >= 0$ hold in stationarity, $G$ is
surjective as just noted, and each $mu_k > 0$ because, starting from the empty
state, two consecutive arrivals of the endpoints of edge~$k$ are matched along~$k$
by the greedy #gls("ml") policy, so edge~$k$ carries a positive matching rate.
That condition~#nref(<cond:stability-region-form-3>)
implies condition~#nref(<cond:stability-region-form-2>)
was proved by @C22[Lemma~12].

It remains to prove the equivalence of condition~#nref(<cond:stability-region-form-4>)
with the other conditions. The implication #nref(<cond:stability-region-form-3>) $=>$
#nref(<cond:stability-region-form-4>) is immediate: a strictly positive solution~$mu$
has support graph $G^star = G$, which is surjective by~#nref(<cond:stability-region-form-3>).
Conversely, assume~#nref(<cond:stability-region-form-4>) and let $mu in Rnn^m$ solve
@eq:system with a surjective support graph $G^star = (V, E^star)$, where
$E^star = {k in E : mu_k > 0}$. The restriction of~$mu$ to~$E^star$ is a
strictly positive solution of the conservation equation of the problem
$(G^star, lambda)$; since $G^star$ is surjective, $(G^star, lambda)$ satisfies
#nref(<cond:stability-region-form-3>) and is therefore stabilizable, by the equivalence
#nref(<cond:stability-region-form-3>) $=>$ #nref(<cond:stability-region-form-1>)
already established for the (surjective) graph~$G^star$. Any policy that stabilizes
$(G^star, lambda)$ also defines a policy on $(G, lambda)$ that never activates
edges outside~$E^star$, and hence stabilizes $(G, lambda)$; this gives
#nref(<cond:stability-region-form-1>) and closes the chain of equivalences.
#h(1fr) #Halmos

== Minimal stability region for greedy matching policies (#cref(<subsubsec:surjective-graphs>, <app:greedy-complete>, <app:greedy-diamond>)). <app:minimal>

The following result gives a sufficient stability condition for greedy matching policies. The proof relies on a linear Lyapunov function. This result can be seen as the counterpart of @BGM13[Proposition~5.1] for non-bipartite matching models.

#prop[
  Consider a matching problem~$(G, lambda)$
  with a connected graph~$G$.
  If
  $
    sum_(i in V(cI)) lambda_i
    > 1/2 sum_(i in V) lambda_i,
    quad cI in ind,
  $ <eq:scond>
  then the matching model $(G, lambda, Phi)$ is stable
  for every greedy matching policy $Phi$.
] <prop:stability-region-greedy>

#proof[
Consider a matching problem $(G, lambda)$ that satisfies~@eq:scond
and a greedy matching policy~$Phi$ adapted to the graph~$G$.
Since the Markov chain $(S_t, t in NN)$
associated with the matching model $(G, lambda, Phi)$
depends on the vector~$lambda$ only
up to a positive multiplicative constant,
we can assume without loss of generality
that $sum_(i in V) lambda_i = 1$.
Let $cS$ denote the state space of this Markov chain
and $| #sym.dot |$ the corresponding queue-size function
(as defined in @app:extended-definition).
We consider the Lyapunov function
$F : cS -> RR$ defined by
$F(s) = sum_(i in V) |s|_i$
(that is, $F(s)$ is the number of unmatched items in state~$s$)
for each $s in cS$.
For each $t in NN$ and $s in cS$, we have
#nonum($
  bb(E) lr((F(S_(t+1)) thick | thick S_t = s)) - F(s)
  &= sum_(i in V without V(cI)) lambda_i
  - sum_(i in V(cI)) lambda_i
  = - lr((sum_(i in V(cI)) lambda_i
  - sum_(i in V without V(cI)) lambda_i)),
$)
where $cI = {i in V: |s|_i >= 1}$
is the set of classes of unmatched items in state~$s$.
Importantly, if $F(s) > 0$ (that is, $s != nothing$),
then $cI$ is an independent set of the compatibility graph~$G$
because it is non-empty and the policy~$Phi$ is greedy.
It follows that, for each $s in cS without {nothing}$,
#nonum($
  bb(E) lr((F(S_(t+1)) thick | thick S_t = s)) - F(s)
  &<= - epsilon,
  quad "with"
  epsilon = min_(cI in ind) lr((
  sum_(i in V(cI)) lambda_i - sum_(i in V without V(cI)) lambda_i
  )).
$)
Equation~@eq:scond implies that $epsilon > 0$.
Using the Lyapunov-Foster theorem,
see @B99[Theorem~1.1 in Chapter~5],
we conclude that the matching model
$(G, lambda, Phi)$ is stable.
]

As one would expect,
any matching problem $(G, lambda)$
that satisfies @eq:scond
is stabilizable in the sense of @def:stability.
Indeed, @eq:scond
implies @prop:stability-region-form#nref(<cond:stability-region-form-2>)
because $cI subset.eq V without V(cI)$
for each $cI in ind$.
@cor:max-greedy below shows that, conversely,
whether a stabilizable matching problem
satisfies~@eq:scond
depends on the structure of the graph~$G$:
conditions~#nref(<cond:max-greedy-1>)
and~#nref(<cond:max-greedy-2>)
exhibit compatibility graphs~$G$
such that @eq:scond
is satisfied whenever
the matching problem $(G, lambda)$ is stabilizable,
while conditions~#nref(<cond:max-greedy-3>)
and~#nref(<cond:max-greedy-4>)
exhibit stabilizable compatibility graphs~$G$
for which @eq:scond
is never satisfied.

#coro[
  Consider a matching problem $(G, lambda)$. \
  Under the following two conditions, the stabilizability of the matching model $(G, lambda)$
  implies that~@eq:scond is satisfied, and therefore that the matching model $(G, lambda, Phi)$ is stable under every greedy policy~$Phi$ adapted to~$G$:
  #statements[
    + #item(<cond:max-greedy-1>)
      $G$ is a complete graph with $n >= 3$ nodes.
    + #item(<cond:max-greedy-2>)
      $G$ is the diamond graph of @ex:diamond.
  ]
  Under the following conditions, @eq:scond is never satisfied:
  #statements(start: 3)[
    + #item(<cond:max-greedy-3>)
      The graph~$G$ has diameter greater than or equal to 3.
    + #item(<cond:max-greedy-4>)
      The graph~$G$ contains a leaf (that is, a node with degree 1).
  ]
] <cor:max-greedy>

#proof[
We first need to prove that,
under either condition~#nref(<cond:max-greedy-1>) or condition~#nref(<cond:max-greedy-2>),
the matching model $(G, lambda)$ is stabilizable
if and only if~@eq:scond is satisfied.
We proceed by verifying that, under either of these two conditions,
@prop:stability-region-form#nref(<cond:stability-region-form-2>)
and @eq:scond are equivalent:
#statements[
  + First assume that condition~#nref(<cond:max-greedy-1>) is satisfied.
    The independent sets of a complete graph~$K_n$ are the singletons.
    Using this observation, we can verify that
    @prop:stability-region-form#nref(<cond:stability-region-form-2>)
    and~@eq:scond
    are both equivalent to
    $lambda_i < 1/2 sum_(i in V) lambda_i$ for each $i in V$.
  + Now assume that condition~#nref(<cond:max-greedy-2>) is satisfied,
    that is, $G$ is the diamond graph.
    The conclusion follows by recalling
    that @prop:stability-region-form#nref(<cond:stability-region-form-2>)
    simplifies to~@eq:diamond-stabilizability,
    and then by observing that~@eq:diamond-stabilizability
    and~@eq:scond are equivalent.
]
To prove that~@eq:scond cannot be satisfied
under either condition~#nref(<cond:max-greedy-3>) or~#nref(<cond:max-greedy-4>),
we proceed by contradiction:
#statements(start: 3)[
  + First assume that condition~#nref(<cond:max-greedy-3>) is satisfied,
    and let $i$ and $j$ denote two nodes
    that are at distance~$3$ or more.
    In particular, the sets $V_i$ and $V_j$ are disjoint.
    If~@eq:scond is satisfied, then applying this equation
    to both~${i}$ and ${j}$ and summing the inequalities yields
    $sum_(i' in V_i union V_j) lambda_(i') > sum_(i' in V) lambda_(i')$,
    which is a contradiction since
    $V_i union V_j subset.eq V$.
    Hence, @eq:scond
    cannot be satisfied by both ${i}$ and ${j}$.
  + Now assume that condition~#nref(<cond:max-greedy-4>) is satisfied.
    Let $i$ denote a leaf node of~$G$
    and $j$ the (only) neighbor of~$i$.
    Then again, applying~@eq:scond
    to both~${i}$ and ${j}$ and summing the inequalities yields
    $sum_(i' in V_j union {j}) lambda_(i') > sum_(i' in V) lambda_(i')$,
    which is again a contradiction.
]
]

== Closed form and examples for bijective graphs (@sec:unicyclic). <app:unicyclic>

#proof(title: [Proof of #cref(<prop:unicyclic>)])[
We first prove~@eq:unicyclic-border
for every edge~$k$ that does not belong to the cycle.
As observed in the proposition,
each edge~$k$ that does not belong to the cycle
separates the graph into two parts,
one of which is a tree with node set~$T_k$;
the rooted tree associated with~$k$
is obtained by designating
the corresponding endpoint of edge~$k$ as the root.
We now prove~@eq:unicyclic-border
by induction on the height of this rooted tree.
Equation~@eq:unicyclic-border
is true if the height of this tree is zero.
Indeed, in this case,
the endpoint of edge~$k$ that belongs to the tree,
say node~$i$, has no other incident edge,
so that applying~@eq:system-equations
to node~$i$ yields $mu_k = lambda_i$,
which is consistent with~@eq:unicyclic-border.
Now assume that the assumption is satisfied
for each edge whose associated rooted tree
has height at most $h - 1$ for some $h >= 1$,
and consider an edge~$k$
whose associated rooted tree has height~$h$.
By applying~@eq:system-equations
to the root~$i$ of this associated rooted tree,
we obtain
$
  mu_k
  = lambda_i - sum_(ell in E_i without {k}) mu_ell.
$ <eq:tree>
The induction hypothesis guarantees
that~@eq:unicyclic-border
is satisfied for every $ell in E_i without {k}$
(as the height of the associated rooted tree is at most $h - 1$).
After injecting this observation to~@eq:tree,
the result for edge~$k$ follows by observing that
$d_(j, k) = d_(j, ell) + 1$
for each $ell in E_i without {k}$
and $j in T_ell$,
and that
$T_k = {i} union (union.big_(ell in E_i without {k}) T_ell)$
(all sets being disjoint).

We now prove~@eq:unicyclic-cycle
for each edge~$k$ that belongs to the cycle.
Since the graph~$G$ is unicyclic,
deleting edge~$k$ from~$G$
yields a (connected) tree,
and therefore a bipartite graph.
We let $V_+$ denote the set of nodes in the part
that contains both endpoints of edge~$k$
(that both endpoints belong to the same part
follows from the fact that the cycle is odd)
and $V_-$ the set of nodes in the other part.
We obtain
#nonum($
  sum_(i in V_+) lambda_i
  - sum_(i in V_-) lambda_i
  &= sum_(i in V_+)
  sum_(ell in E_i) mu_ell
  - sum_(i in V_-)
  sum_(ell in E_i) mu_ell
  = 2 mu_k.
$)
The first equality
follows from~@eq:system-equations.
The second equality holds because
each edge~$ell in E without {k}$
has one endpoint in~$V_+$ and another in~$V_-$,
so that $mu_ell$ appears
once in the first nested sum and once in the second;
on the contrary,
since both endpoints of edge~$k$ belong to $V_+$,
$mu_k$ appears twice in the first nested sum
and zero times in the second.
Equation~@eq:unicyclic-cycle follows
by observing that $d_(i, k)$ is even
if and only if $i in V_+$.
]

We illustrate @prop:unicyclic on two examples.

#subfig(
  placement: auto,
  columns: (1fr, 2fr),
  panel(
    graph({
      let P = place-nodes(((2, 1, 0), (3, 2, -72), (4, 3, -144), (5, 1, -108)), d: 2, scale: .8)
      nodes(P)
      edge(P, 1, 2, label: $(lambda_1+lambda_2-lambda_5-lambda_3+lambda_4)/2$, side: "above", shift: (0, .1))
      edge(P, 2, 3)
      edge(P, 3, 4)
      edge(P, 4, 5)
      edge(P, 5, 1)
    }),
    [Matching rates in the pentagon graph $cC_5$. Only rate $mu_(1, 2)$ is shown for ease of display. The other rates are deduced by permutation.],
    lbl: <fig:odd-cycle>,
  ),
  panel(
    scale(80%, reflow: true, graph({
      let P = ("1": (0, 0))
      for (i, s, a, d) in (
        (2, 1, 90, 2), (3, 1, 30, 2), (4, 3, 0, 2), (5, 4, 90, 1.2),
        (6, 4, -90, 1.2), (7, 4, 0, 2), (8, 7, 30, 2), (9, 7, -30, 2),
      ) {
        let (x, y) = P.at(str(s))
        P.insert(str(i), (x + d * calc.cos(a * 1deg), y + d * calc.sin(a * 1deg)))
      }
      nodes(P)
      edge(P, 1, 2, label: $(lambda_1+lambda_2-macron(lambda)_3)/2$, side: "left")
      edge(P, 2, 3, label: $(lambda_2+macron(lambda)_3-lambda_1)/2$, side: "above", sloped: true)
      edge(P, 1, 3, label: $(lambda_1+macron(lambda)_3-lambda_2)/2$, side: "below", sloped: true)
      edge(P, 3, 4, label: $macron(lambda)_4$, side: "above")
      edge(P, 4, 5, label: $lambda_5$, side: "left")
      edge(P, 4, 6, label: $lambda_6$, side: "left")
      edge(P, 4, 7, label: $macron(lambda)_7$, side: "above")
      edge(P, 7, 8, label: $lambda_8$, side: "above", sloped: true)
      edge(P, 7, 9, label: $lambda_9$, side: "below", sloped: true)
    })),
    [Matching rates in a "lying puppet" graph
      with $n = 9$ nodes and $m = 9$ edges.
      The differences $macron(lambda)_7=lambda_7-lambda_8-lambda_9$, $macron(lambda)_4=lambda_4-lambda_5-lambda_6-macron(lambda)_7$, and $macron(lambda)_3=lambda_3-macron(lambda)_4$ are the residual rates that classes $7$, $4$, and $3$ provide to their neighbors of lower index.],
    lbl: <fig:puppet>,
  ),
  caption: [Matching rates in bijective graphs.],
)

#exa(name: [Cycle graph with 5 nodes])[
  A cycle graph is the simplest bijective graph that we can consider,
  as it contains an odd cycle and no other edges.
  In the cycle graph of @fig:odd-cycle,
  a direct application of @prop:unicyclic#nref(<cond:unicyclic-2>) yields
  $mu_(1,2) = 1/2 (lambda_1 + lambda_2 - lambda_3 + lambda_4 - lambda_5)$,
  as we have $d_(1, {1, 2}) = d_(2, {1, 2}) = 0$, $d_(3, {1, 2}) = d_(5, {1, 2}) = 1$, and $d_(4, {1, 2}) = 3$; regarding node~3 for instance, the endpoint of edge~${1, 2}$ that is closest to node~3 is node~2, hence $d_(3, {1, 2})$ is equal to the distance between nodes~2 and~3, which is 1.
  Matching rates along other edges follow by symmetry.
  From the point of view of edge ${1, 2}$,
  we can partition nodes into two sets,
  namely ${1, 2, 4}$ and ${3, 5}$.
  The former (resp. latter) set contains nodes
  at an even (resp. odd) distance of edge~${1, 2}$,
  and increasing the arrival rate of these nodes
  increases (resp. decreases) the matching rate along edge~${1, 2}$.
] <ex:unicyclic-1>

#exa(name: [Lying puppet])[
  We now consider the graph of @fig:puppet.
  Edges ${1, 2}$, ${1, 3}$, and ${2, 3}$ belong to the cycle,
  and the other edges do not.
  According to @prop:unicyclic, we have
  #nonum($
    mu_(1, 2)
    &= (lambda_1 + lambda_2 - macron(lambda)_3)/2, #colsep
    &
    mu_(1, 3)
    &= (lambda_1 - lambda_2 + macron(lambda)_3)/2, #colsep
    &
    mu_(2, 3)
    &= (- lambda_1 + lambda_2 + macron(lambda)_3)/2,
  $)
  where $macron(lambda)_3 = lambda_3 - mu_(3, 4)$,
  and
  #nonum($
    mu_(4, 5)
    &= lambda_5, #colsep
    &
    mu_(4, 6)
    &= lambda_6, #colsep
    &
    mu_(7, 8)
    &= lambda_8,
    \
    mu_(7, 9)
    &= lambda_9, #colsep
    &
    mu_(4, 7)
    &= lambda_7 - mu_(7, 8) - mu_(7, 9), #colsep
    &
    mu_(3, 4)
    &= lambda_4 - mu_(4, 5) - mu_(4, 6) - mu_(4, 7).
  $)
  This second set of equations can be obtained
  either by a direct application of~@eq:unicyclic-border
  or by applying~@eq:system-equations recursively
  from the leaves.
  Indeed, applying~@eq:system-equations
  to nodes $5$, $6$, $8$, and $9$ gives directly
  the values of $mu_(4,5)$, $mu_(4,6)$,
  $mu_(7,8)$, and $mu_(7,9)$,
  then applying~@eq:system-equations
  to node~$7$ gives the value of $mu_(4,7)$,
  and finally applying~@eq:system-equations
  to node~$4$ gives the value of $mu_(3,4)$.
  The values of $mu_(1,2)$, $mu_(1,3)$, and $mu_(2,3)$
  are similar to~@ex:paw,
  where the arrival rate~$lambda_3$ is again replaced
  with the effective arrival rate~$macron(lambda)_3$
  from the point of view of classes~1 and~2.
] <ex:unicyclic-2>
