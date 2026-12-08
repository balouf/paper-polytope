#import "../template.typ": *
#import "../notation.typ": *

= Stochastic dynamic matching. <subsec:model>

We consider the following model: items arrive at random times to be matched with other items; each incoming item may be paired with any unmatched item of a compatible class. When a match occurs, the involved items disappear immediately, while unmatched items wait in a queue. In this paper, such a stochastic dynamic matching system is described by a triplet $(G, lambda, Phi)$, where $G$ is the _compatibility graph_, $lambda$ the vector of _arrival rates_, and $Phi$ the _matching policy_.

The remainder of this section formalizes the model in detail.
Our goal here is to state the model precisely so that the paper remains both rigorous and self-contained.
Readers already familiar with queueing theory and matching systems may safely skip ahead to @sec:stability, as the definitions and notation introduced here do not extend beyond the standard framework.

For convenience, notation is summarized in @table:notation.

== Compatibility graph.

Compatibility constraints between items
are described by a graph $G = (V, E)$,
called the _compatibility graph_ of the model,
which is simple
(undirected and without self-loop).
The number of nodes is represented by $n$, while $m$ denotes the number of edges.

We use $V = {v_1, v_2, dots, v_n}$ to denote the set of nodes, where each node corresponds to a class in the matching model. When no confusion can arise, we may refer to a class~$v_i$ simply by its index~$i$.
Following the intuition conveyed in @fig:illustration,
we will use the terms "class~$i$" and "queue~$i$" interchangeably,
and refer for instance
to the number of unmatched class-$i$ items
as the size of queue~$i$;
this is a convenience of terminology,
and this does not preclude the matching policy
from using information not captured by this state representation,
such as the arrival order of items of different classes
(see @subsubsec:policy for more details).

The set of edges is denoted by $E = {e_1, e_2, dots, e_m}$.
These edges represent compatibility constraints
between item classes, in the sense that
a class-$i$ item and a class-$j$ item
can be matched with one another
if and only if their classes are adjacent,
that is, if there is an edge with endpoints~$i$ and~$j$.
When there is no ambiguity,
we may refer to an edge $e_k in E$ with endpoints $i, j in V$
by its index~$k$ or its set ${i, j}$ of endpoints.
In @fig:illustration for instance,
there are four item classes numbered from~$1$ to~$4$.
Classes~$2$ and~$3$ are compatible with all classes,
but classes~$1$ and~$4$ are only compatible
with classes~$2$ and~$3$.
The absence of self-loop means that an item of a given class
cannot be matched with other items of the same class.

Lastly, we let $ind$ denote the family of independent sets of the compatibility graph~$G$,
where an independent set of~$G$ is a non-empty set of nodes that are pairwise non-adjacent.
The family of independent sets in the compatibility graph of @fig:illustration
is $ind = {{1}, {2}, {3}, {4}, {1, 4}}$.

== Arrival process. <sec:arrival>

Class-$i$ items arrive according to an independent Poisson process
with rate $lambda_i > 0$, for each $i in V$.
The vector of arrival rates is denoted by
$lambda = (lambda_1, lambda_2, dots, lambda_n) in RR_(> 0)^n$.
Scaling all coordinates of $lambda$ by the same positive constant
is equivalent to changing the time unit,
so we can renormalize $lambda$ without changing the dynamics.
For example, we will sometimes use the _unit_ normalization,
in which $sum_(i in V) lambda_i = 1$.
We also let $I = (I_t, t in NN)$ denote the sequence
of independent and identically distributed (i.i.d.) item classes,
so that $I_t$ is the class of the $(t+1)$-th item,
equal to $i$ with probability $lambda_i \/ (sum_(j in V) lambda_j)$,
for each $t in NN$.
The couple $(G, lambda)$ is called a _matching problem_ or simply a _problem_.
Occasionally, when we need to specify the sequence of incoming items
and not merely its distribution,
we will also refer to the couple $(G, I)$ as a (matching) problem.

== Policy and matching dynamics. <subsubsec:policy>

Most of the paper focuses on deterministic size-based policies,
that is, policies whereby matching decisions
are deterministic functions of the queue-size vector.
However, as we will briefly explain at the end of this section
(and discuss in more detail in the supplementary material),
our results also apply to a more general definition of a policy.
Throughout the paper, we assume that
the system is initially empty,
meaning that it starts with no unmatched item.

=== Deterministic size-based policies. <sec:deterministic-size-based-policies>

A (deterministic) size-based _matching policy_ is defined formally as a function $Phi: cQ times V -> V union {bot}$, where $cQ$ is an infinite subset of $NN^n$
that contains the reachable states of the system.
In-depth discussion on $cQ$ will come
in #cref(<sec:greedy-policies>, <sec:nongreedy-policies>).
For each $q in cQ$ and $i in V$,
an incoming class-$i$ item that finds the system in state~$q$
is matched with an item of class~$Phi(q, i)$ if $Phi(q, i) in V$
and is added to the class-$i$ queue if $Phi(q, i) = bot$.
The matching policy is assumed to be _adapted_
to the compatibility graph~$G$ in the sense that
$
  Phi(q, i) in {j in V_i : q_j >= 1} union {bot},
  quad q in cQ,
  quad i in V,
$ <eq:Phi>
where $V_i$ is the neighbor set of node~$i$ in~$G$.
The system dynamics are described by a Markov chain $Q = (Q_t, t in NN)$,
called the _queue-size process_.
For each $t in NN$,
$Q_t = (Q_(t, 1), Q_(t, 2), dots, Q_(t, n))$
is an $n$-dimensional vector
giving the number of unmatched items of each class
right after the arrival of the $t$-th item,
with the assumption that the system is initially empty,
that is, $Q_0 = 0$.
The system dynamics satisfy the recursion
$
  Q_(t+1) = cases(
    Q_t + one_(I_t) & quad #[if $J_t = bot$,],
    Q_t - one_(J_t) & quad #[if $J_t != bot$,],
  )
$ <eq:Q-rec>
where $J_t = Phi(Q_t, I_t)$ for each $t in NN$,
and $one_i$ is the $n$-dimensional vector
with one in coordinate~$i$ and zero elsewhere,
for each $i in V$.
We assume that the policy~$Phi$ is such that
the Markov chain $Q$ has state space~$cQ$ and is irreducible.
By unfolding the recursion~@eq:Q-rec,
we obtain that, for each $t in NN$,
$
  Q_(t, i) &= L_(t, i) - sum_(k in E_i) M_(t, k),
  quad t in NN,
  quad i in V,
$ <eq:Q-unfolded>
where $E_i subset.eq E$ is the set of edges that are incident to node~$i$
in the graph~$G$, for each $i in V$,
$L_(t, i)$ is the number of class-$i$ items among the first~$t$ arrivals,
for each $t in NN$ and $i in V$,
and $M_(t, k)$ is the number of times that classes~$i$ and~$j$ are matched
over the first~$t$ arrivals,
for each $t in NN$ and ${i, j} = e_k in E$:
$
  L_(t, i) &= sum_(s = 0)^(t-1) one_({I_s = i}),
  quad t in NN, quad i in V, #<eq:L> \
  M_(t, k) &= sum_(s = 0)^(t-1) one_({{I_s, J_s} = e_k}),
  quad t in NN, quad k in E, #<eq:M>
$
with the convention that the sums are zero if $t = 0$.
The triplet $(G, lambda, Phi)$ is called a _matching model_, or simply a _model_.
Occasionally, when specifying the sequence of incoming item classes is useful, we will also refer to the triplet $(G, I, Phi)$ as a (matching) model.

=== Greedy policies. <sec:greedy-policies>

A policy~$Phi$ is called _greedy_
if an incoming item is matched whenever possible,
that is, if there is an unmatched item that is compatible.
More formally, the policy~$Phi$ is greedy if
$
  Phi(q, i) != bot
  " for each "
  (q, i) in cQ times V
  " such that "
  {j in V_i : q_j >= 1} != emptyset.
$ <eq:Phi-greedy>
Equivalently, a policy~$Phi$ is greedy
if the set of unmatched item classes under this policy
is an independent set of the compatibility graph, meaning that
the state space~$cQ$ of the queue-size process is equal to
$
  cQ_Gre = {q in NN^n : q_i q_j = 0
  " for each " i, j in V
  " such that " {i, j} in E}.
$ <eq:Q-greedy>
Here are two examples of greedy matching policies that will appear later in the paper:
- *#acrfull("ml")*:
  For each $(q, i) in cQ times V$
  such that $sum_(j in V_i) q_j >= 1$,
  we choose $Phi(q, i) in argmax_(j in V_i) (q_j)$
  (ties are broken arbitrarily).
  This policy was considered by~@MM16 @BMMR20 @JMRS20 @BMM21.
- *#gls("hrf")*:
  This policy selects matches according to rewards defined on edges.
  If $r$ denotes a vector of $RR^m$ (indexed by the edges) with distinct coordinates, we let
  $Phi(q, i) = argmax_(j in V_i : q_j >= 1) r_(i, j)$
  for each $(q, i) in cQ times V$ such that $sum_(j in V_i) q_j >= 1$.
  This definition remains valid if the coordinates of $r$ have ties that do not impact the decision, i.e., if all pairs of edges that are incident to the same node and are not part of a triangle have distinct rewards#footnote[If three classes form a triangle in the compatibility graph, at most one of them can be non-empty under a greedy policy, so at most one edge of the triangle can be in the input of $argmax$.]. Note that the order induced by $r$ fully defines an #gls("hrf") policy.

=== Non-greedy policies. <sec:nongreedy-policies>

The state space~$cQ$ under non-greedy policies
is a strict superset of the set~$cQ_Gre$ defined in~@eq:Q-greedy.
In @sec:non-unicyclic, non-greedy policies
are obtained by applying the following modifications to greedy policies:
- *Filtering*:
  Given a subset $E^star subset.neq E$ of edges,
  replace $V_i$ (the neighbors of node $i$) with
  $V^star_i = {j in V_i : {i, j} in E^star}$
  in the definition~@eq:Phi of $Phi$.
  Intuitively, we eliminate
  the edges of $E without E^star$
  and follow a (greedy or non-greedy) policy
  on the subgraph $G^star = (V, E^star)$.
- *Semi-filtering*:
  We consider a variant of filtering policies
  in which the restriction of selecting matches from a subset $E^star$
  is not always enforced.
  Examples of semi-filtering policies
  will be given in #cref(<sec:non-unicyclic>, <sec:numerical-results>).

=== Other policies. <sec:extended-definition>

Although our results are stated for deterministic size-based policies because they are notationally convenient,
our results apply to a broader family of policies
that are either random or require a more complex state descriptor, or both.

The extension to random policies is standard.
A random (size-based) policy~$Phi$ can be defined as a function
$Phi: cQ times V times (V union {bot}) -> [0, 1]$
such that, for each $t in NN$,
$J_t$ is sampled according to the distribution $Phi(q, i, dot.op)$
given that $Q_t = q$ and $I_t = i$.
Saying that the policy is adapted to the compatibility graph~$G$
is then equivalent to saying that,
for each $q in cQ$ and $i in V$,
the support of $Phi(q, i, dot.op)$ is
included in ${j in V_i : q_j >= 1} union {bot}$.
The policy is greedy if $Phi(q, i, bot) = 0$
for each $(q, i) in cQ times V$
such that ${j in V_i : q_j >= 1} != emptyset$
or, equivalently, if $cQ = cQ_Gre$.

An even broader set of policies that fit into our framework
is described in @app:extended-definition.
In a nutshell, the extended definition of a policy
starts with a pair $(cS, |dot.op|)$,
where $cS$ is a countably infinite set
and $|dot.op| : cS -> NN^n$
is a function that maps any state $s in cS$
to the corresponding queue-size vector.
The policy is then a function
$Phi: cS times V times (V union {bot}) times cS -> [0, 1]$
such that $Phi(s, i, j, s')$
is the conditional probability that,
given an incoming class-$i$ item finds the system in state~$s$,
the matching decision is~$j$ and the new state is~$s'$.
The policy is assumed to be such that
the Markov chain $S = (S_t, t in NN)$
defined on $cS$ by the evolution of the system state
is irreducible.
The stochastic process $Q = (Q_t = |S_t|, t in NN)$
is called the _queue-size process_.
It no longer satisfies the Markov property in general,
but it does satisfy the evolution equations~@eq:Q-rec and~@eq:Q-unfolded,
with $L_i = (L_(t, i), t in NN)$ and $M_k = (M_(t, k), t in NN)$
defined by~@eq:L and~@eq:M for each $i in V$ and $k in E$.
The state space of the queue-size process
is given by $cQ = {|s|, s in cS}$.
The policy is greedy if $cQ = cQ_Gre$
and non-greedy if $cQ supset.neq cQ_Gre$,
where $cQ_Gre$ is still given by~@eq:Q-greedy.
#acrfull("fcfm") e.g., see @MBM21 @C22
is a classical example of a deterministic policy
that requires an expanded state descriptor
(remembering the arrival order of items of different classes).

This extended policy definition can initially be ignored, with $S_t$ (resp. $cS$) understood as $Q_t$ (resp. $cQ$). All results for extended policies remain valid if restated for deterministic size-based policies, except for the convexity result in @prop:convexity, which specifically relies on extended policies.

== Performance. <subsubsec:stability>

We consider two main performance criteria: on the one hand, stability with the related notion of delay, and on the other hand, matching rates.

#paragraph[Stability.]

We first define the notions of stability and stabilizability, which will be explored further in @sec:stability.

#dfn(name: [Stability and stabilizability])[~
  #statements[
    + A model $(G, lambda, Phi)$ is _stable_ if the Markov chain $(S_t, t in NN)$ is positive recurrent. In this case, we say that the policy $Phi$ _stabilizes_ the problem $(G, lambda)$.
    + A problem $(G, lambda)$ is _stabilizable_ if there exists a policy that stabilizes it.
    + A compatibility graph~$G$ is _stabilizable_ if there exists a vector $lambda in Rp^n$ such that the problem $(G, lambda)$ is stabilizable.
  ]
] <def:stability>

The #gls("ml") greedy policy, discussed in @sec:greedy-policies, has the property of stabilizing all stabilizable matching problems @MM16.
The #acrfull("fcfm") greedy policy has the same property (see @MBM21 for details).
When the matching problem $(G, lambda)$ is clear from the context, we will simply call a policy (adapted to $G$) _stable_ if the corresponding model $(G, lambda, Phi)$ is stable.

Stability is a central property in our framework. In addition to ensuring finite delays
(a desirable feature for dynamic matching applications such as organ donation, assemble-to-order systems, and online marketplaces),
it supports a rigorous theoretical analysis: under stability, the long-run matching rates defined below exist by the ergodic theorem, and they satisfy the conservation equation (see @sec:stability).

#paragraph[Matching rates.]
Consider a stable matching model~$(G, lambda, Phi)$. We define the _matching rate_ $mu_k$ along an edge $e_k in E$, with endpoints~$i$ and~$j$, as the long-run average number of matches between a class-$i$ item and a class-$j$ item per unit of time, given by:
$
  lr((sum_(i in V) lambda_i))
  times 1/t M_(t, k)
  attach(stretch(->), t: "almost surely", b: t -> +infinity)
  mu_k,
  quad k in E.
$ <eq:lambda>
This quantity is uniquely defined according to the ergodic theorem, see @norris[Theorem~1.10.2]. Note that $M_(t, k) \/ t$ represents the average number of matches _per arrival_ (out of the first $t$ arrivals), and the factor $lr((sum_(i in V) lambda_i))$ converts this into the average number of matches per _unit of time_.
The vector of matching rates associated with the model $(G, lambda, Phi)$ is denoted by $mu = (mu_1, dots, mu_m) in Rnn^m$. When necessary, we write $mu(Phi)$ or $mu(G, lambda, Phi)$ to indicate the dependence explicitly.
#cref(<sec:stability>, <sec:general>) will investigate the structural constraints that a vector of matching rates must satisfy.

#{
  let head(body) = table.cell(colspan: 2, align: center, body)
  [#figure(
    table(
      columns: (auto, 1fr),
      align: left,
      stroke: 0.4pt,
      head[General notation],
      [$NN, Np, RR, Rnn, Rp$], [Sets of non-negative integers, positive integers, real numbers, non-negative real numbers, positive real numbers.],
      [$>=$, $<=$, $>$, $<$], [Coordinate-wise comparison in $RR^n$.],
      [$|cA|$], [Cardinality of the set $cA$.],
      head[Graph notation],
      [$G = (V, E)$], [Simple graph $G$ with $|V| = n$ vertices and $|E| = m$ edges.],
      [$v_i$], [Vertex indexed by $i$ (denoted by~$i$ if there is no ambiguity).],
      [$e_k$, $k$, or ${i, j}$], [Edge indexed by $k$, with endpoint vertices~$i$ and~$j$.],
      [$V_i$, $V(cI)$], [Neighbor set of a node~$i$ and of node set~$cI$.],
      [$E_i$], [Set of edges incident to node~$i$.],
      [$bb(I)$], [Family of independent sets of the graph~$G$.],
      head[Matching notation],
      [$lambda = (lambda_i)_(1 <= i <= n)$], [Vector of arrival rates of the item classes.],
      [$Phi$], [A matching policy.],
      [$mu = (mu_k)_(1 <= k <= m)
        = (mu_(i, j))_({i, j} in E)$], [Vector of matching rates along the edges.],
      head[Linear-algebra notation],
      [$A = (a_(i, k))_(i in V, k in E)$], [Incidence matrix of the graph~$G$.],
      [$A^tr = (a_(k, i))_(k in E, i in V)$], [Transpose of the matrix~$A$.],
      [$ker(A) = {y in RR^m : A y = 0}$], [Right kernel of the matrix~$A$.
        Its dimension is called the nullity of~$A$.],
      [$ker(A^tr) = {x in RR^n : A^tr x = 0}$], [Left kernel of the matrix~$A$.
        Its dimension is the nullity of $A^tr$.],
      [$d = m - n$], [Dimension of the right kernel of the matrix~$A$ if $G$ is surjective.],
    ),
    caption: [Table of key notation.],
  ) <table:notation>]
}
