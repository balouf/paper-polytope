#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *

== Greedy policies. <subsec:greedy>

Greedy policies are appealing candidates for controlling matching problems, and they have been extensively studied in the literature. Some, such as #gls("ml") and #gls("fcfm"), are simple
to implement and stabilize all stabilizable matching problems. Moreover, greedy policies may be more socially acceptable, particularly in scenarios involving human participants.
However, as we will demonstrate in this section, greedy policies are generally not well-suited for optimizing matching-rate vectors. They can never achieve a vertex, and examples suggest that in most cases, they are unable to even approach one.

In what follows,
consider a stabilizable problem $(G, lambda)$ with a surjective-only graph~$G$, and
let $Lagre$ denote the set of matching-rate vectors achieved by stable _greedy_ policies adapted to the problem $(G, lambda)$. Also let $Lap = {mu in Rp^m : A mu = lambda}$ denote the set of the positive solutions to the conservation equation @eq:system, i.e., those with positive coordinates, which form the interior of $Lann$.

=== Convexity and impossibility result.

We first demonstrate that, unlike stable policies in general, stable _greedy_ policies can never reach the boundary of the convex polytope~$Lann$, irrespective of whether the vertices of $Lann$ are bijective or injective-only.

#prop[
  Let $Lagre$ denote the set of matching-rate vectors achievable by a stable _greedy_ policy for a given stabilizable matching problem $(G, lambda)$, where $G$ is surjective-only. Then, $Lagre$ forms a non-empty convex subset of $Lap$.
] <prop:greedypositive>

#proof[
  The set $La_Gre$ is non-empty because,
  as recalled in @subsubsec:stability,
  the greedy #gls("ml") and #gls("fcfm") policies
  are stable.
  Its convexity is shown in @app:convexity-proof.
  We now prove that $La_Gre subset.eq Lap$.
  Consider a stable greedy policy~$Phi$ and let $mu$ denote the matching-rate vector in the model $(G, lambda, Phi)$. Consider an edge $e_k = {i, j}$. Since the policy $Phi$ is greedy, two items of classes~$i$ and~$j$ are always matched if the following sequence of events occurs: the system is in the empty state~$nothing$, then a class-$i$ item arrives, and then a class-$j$ item arrives. Let $pi(nothing)$ denote the stationary probability that the model $(G, lambda, Phi)$ is in the empty state#footnote[
    As mentioned in @app:extended-definition,
    we assume that there exists
    a unique state $s in cS$ such that $|s| = 0$.
    This state is called the _empty state_ and denoted by $nothing$.
    This assumption guarantees that
    the intuitive notion of system stability
    is captured by the positive recurrence
    of the Markov chain describing the evolution of the system state.
    If the policy is queue-based (so that $cS = cQ$), this empty state is simply the $n$-dimensional zero vector.
  ]~$nothing$. We know that $pi(nothing) > 0$ because the model is stable, and the previous remark implies that $mu_k >= pi(nothing) lambda_i lambda_j \/ (sum_(ell in V) lambda_ell)^2 > 0$. Since this is true for each edge $e_k in E$ and each $mu in La_Gre$, we conclude that $La_Gre subset.eq Lap$.
]
@prop:greedypositive has the following consequence regarding greedy policies and linear optimization.
#coro[
  Let $r_max = max_(mu in Lann) r^tr mu$ be the optimal reward in the linear optimization problem defined by the reward vector~$r$ in @prop:vertices-optimal. One of the following must hold:
  #statements[
    + #item(<item:greedypositive-1>)
      All stable policies (greedy or not) are optimal, i.e., $r^tr mu = r_max$ for each $mu in La_Pol$.
    + #item(<item:greedypositive-2>)
      All stable greedy policies are suboptimal, i.e.,
      $r^tr mu < r_max$ for each $mu in La_Gre$.
  ]
] <coro:greedypositive>

#proof[
  We know from @prop:vertices-optimal that the set of vectors $mu in Lann$ maximizing the reward forms a non-empty face $F$ of $Lann$. If $F = Lann$, then we are in case~#nref(<item:greedypositive-1>), meaning all $mu in La_Pol subset Lann$ are optimal.
  This occurs when the vector~$r$ is orthogonal to $ker(A)$#footnote[An example of this is shown in @fig:unstable-optimal, or when all coordinates of $r$ are equal, making all edges equivalent.].
  Otherwise, by the lattice structure of polytope faces, $F$ is contained in a facet of $Lann$, implying there is at least one edge $k in E$ where the $k$-th coordinate of all vectors in~$F$ is zero. As stable greedy policies produce matching-rate vectors with all positive coordinates by @prop:greedypositive, no greedy policy can be optimal in this case.
]

=== Achievability results.

We now explore the relationship $La_Gre subset.eq Lap$ through several examples. In particular, #cref(<prop:greedy-complete>, <prop:greedy-diamond>) illustrate situations where $La_Gre$ is a strict subset of $Lap$, suggesting that the greedy constraint imposes significant limitations on the set of achievable matching rates. However, this is not universally true, as @prop:greedy-fish provides a (carefully chosen) example where $La_Gre = Lap$.

#prop[
  Let $(K_n, lambda)$ be a stabilizable matching problem, where $K_n$ is the complete graph with $n >= 3$ nodes. All greedy policies adapted to $K_n$ are stable and yield the same matching-rate vector, denoted $mu_Gre$. In particular, we have
  $La_Gre = {mu_Gre} subset.neq La_(>0)$
  whenever $n >= 4$.
] <prop:greedy-complete>

#proof[
  See @app:greedy-complete for proof and discussion.
]

#prop[
  Let $(D, lambda)$ be a stabilizable matching problem, where $D$ is the diamond graph from @fig:diamond. All greedy policies adapted to $D$ are stable. In kernel coordinates, there exist $alpha_- < alpha_+$ such that $La_Gre = [alpha_-, alpha_+] subset.neq Lap$.
] <prop:greedy-diamond>

#proof[
  See @app:greedy-diamond for proof, discussion, and numerical results.
]

#prop[
  Let $(G, lambda)$ be the stabilizable matching problem depicted in @fig:fish (the _Fish_ matching problem). For this problem, we have $La_Gre = (-1 \/ 2, 1 \/ 2) = Lap$.
] <prop:greedy-fish>

#proof[
  See @app:greedy-fish for the proof, which builds a family of stable greedy policies whose matching rates approach each vertex, together with numerical illustration and discussion.
]

#figure(
  graph({
    let P = place-nodes(((2, 1, -90), (3, 1, -30), (4, 3, 30), (5, 4, -30), (6, 3, -30)), d: 2, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $3$, side: "left")
    edge(P, 1, 3, label: $1$, side: "above", sloped: true)
    edge(P, 2, 3, label: $1$, side: "above", sloped: true)
    edge(P, 3, 4, label: $1/2 + alpha$, side: "above", sloped: true)
    edge(P, 4, 5, label: $3/2 - alpha$, side: "above", sloped: true)
    edge(P, 5, 6, label: $3/2 + alpha$, side: "above", sloped: true)
    edge(P, 3, 6, label: $1/2 - alpha$, side: "above", sloped: true)
  }),
  caption: [Generic solution to~@eq:system~in the Fish matching problem ($lambda = (4,4,3,2,3,2)$).],
) <fig:fish>
