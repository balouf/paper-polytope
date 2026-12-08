#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *

= Stable policy optimization. <sec:non-unicyclic>

In @sec:general, we characterized $Lann$, the polytope of candidate matching-rate vectors that satisfy the conservation equation~@eq:system.
We now build on these results to characterize and optimize the performance _actually_ achieved by stable policies.
This section is organized as follows.
@subsec:performance introduces our two main performance metrics, _delay_ and _regret_.
@sec:vertex-optimality recalls that optimizing linear rewards amounts to reaching a vertex of the polytope. We show that when the vertex is bijective, the optimal solution is trivially achieved by a stable policy; in contrast, if the vertex is injective-only, no stable policy can achieve it.
@sec:existing-policies summarizes what existing policies achieve and situates our contribution with respect to the literature.
@sec:achievability presents $epsilon.alt$-filtering, a parameterized policy that can get arbitrarily close to a vertex, even when it is injective-only, with a guaranteed trade-off in performance.
Finally, @sec:comp_to_lit relates our results to the most recent work on matching policy optimization.

== Performance criteria. <subsec:performance>

Delay and regret are our two main performance indicators. Later in this section, we will show that these indicators can sometimes be antagonistic, meaning that certain matching problems may require trade-offs between them.

#paragraph[Delay.]
In a stable matching model $(G, lambda, Phi)$,
the _delay_ is defined as the long-term average waiting time of the items
(with waiting equal to zero if the item is matched immediately upon arrival).
By Little's law~@L61 @L11, the delay $D(Phi)$ is given by
#[
  #show math.equation.where(block: true): set align(center)
  #nonum($ D(Phi) = (sum_(i in V) bb(E)[Q^infinity_i]) / (sum_(i in V) lambda_i), $)
]
where $Q^infinity = (Q^infinity_1, Q^infinity_2, dots, Q^infinity_n)$ is a random vector
distributed according to the stationary distribution of the Markov chain~$Q = (Q_t, t in NN)$ under policy~$Phi$.

#paragraph[Regret.]
To turn a matching-rate vector into a scalar performance metric, we assume that the _quality_ of a matching-rate vector can be evaluated by some _reward function_ $f: mu in RR^m -> f(mu) in RR$. The _regret_ of a policy $Phi$ is then defined as
#[
  #show math.equation.where(block: true): set align(center)
  #nonum($ R(Phi) = f_sup - f(mu(Phi)), $)
]
where $f_sup = sup_(Psi: (G, lambda, Psi)" stable") f(mu(Psi))$ is the supremum of the rewards achievable by any stable policy.

Unless otherwise stated, we consider _linear_ reward functions of the form
#[
  #show math.equation.where(block: true): set align(center)
  #nonum($ f: mu in RR^m -> r^tr mu, $)
]
where $r = (r_1, dots, r_m) in RR^m$ is a vector of rewards associated with the edges of $G$.

In reward-driven analyses of matching models, a single regret metric is commonly used to quantify total reward loss compared to a policy that knows future arrivals.
In effect, this global regret encompasses both metrics considered in our study: delay, which reflects queue sizes and is related to short-term regret @KAG24[Theorem 3.1 and discussion], and regret as we define it, which coincides with the long-term regret metric in @KAG23[Definition 2.2, Equation (9)].

Delay fundamentally measures the stability of the system. It depends solely on the actual dynamics of the network, irrespective of the reward vector, and is therefore critical in applications such as organ donation, assemble-to-order systems, and online marketplaces, where reducing the waiting time of agents is essential. In contrast, (long-term) regret captures the cumulative shortfall in reward that is due to suboptimal matching decisions. Recognizing this essential difference, which sets up inherent tensions explored in this section, we deliberately keep these metrics separate throughout our analysis.

As a first example, consider the matching problem in @fig:unstable-optimal with associated rewards $(1, 1, 1, 0, 0)$, i.e. matches involving class~4 are not rewarded. In this case, one can verify that $r$ is orthogonal to $ker(A)$, so that all stable policies yield the same reward, equal to~5. On the other hand, if matching class-4 items are abandoned and a #acrfull("ml") policy restricted to the triangle ${1, 2, 3}$ is applied, the resulting matching model has infinite delay (class~4 items never leave the system) but achieves a higher reward of~6.

This example highlights the trade-off between maximizing rewards and ensuring system stability, or more generally, keeping the expected total queue length small. The polytope approach provides a systematic way to identify and analyze such trade-offs. For readers specifically interested in reward maximization without stability guarantees, we refer to @KAG23 @KAG24.
In @sec:case-study-unstable-policy, we further demonstrate that the issue illustrated by @fig:unstable-optimal actually has a simple solution within the hypergraph formalism: the addition of a _discarding_ mono-edge.

#figure(
  graph({
    let P = place-nodes(bifan, d: 2)
    nodes(P)
    cetz.draw.content((P.at("1").at(0) - 1, P.at("1").at(1)), $lambda_1 = 4$)
    cetz.draw.content((P.at("2").at(0), P.at("2").at(1) + node-radius("2") - .1), $lambda_2 = 4$,
      anchor: "south", padding: inner-sep / 1cm)
    cetz.draw.content((P.at("3").at(0), P.at("3").at(1) - node-radius("3") + .1), $lambda_3 = 4$,
      anchor: "north", padding: inner-sep / 1cm)
    cetz.draw.content((P.at("4").at(0) + 1, P.at("4").at(1)), $lambda_4 = 2$)
    edge(P, 1, 2, label: $2 - alpha$, side: "above", sloped: true)
    edge(P, 1, 3, label: $2 + alpha$, side: "above", sloped: true)
    edge(P, 4, 2, label: $1 + alpha$, side: "above", sloped: true)
    edge(P, 4, 3, label: $1 - alpha$, side: "above", sloped: true)
    edge(P, 2, 3, label: $1$, side: "right")
  }),
  caption: [A matching problem where all stable policies have the same reward if $r = (1, 1, 1, 0, 0)$.],
) <fig:unstable-optimal>

== Vertex optimality. <sec:vertex-optimality>

We first recall a classical result from convex optimization;
namely, a linear
optimization problem defined on a convex polytope
always admits a vertex of the polytope as solution.
More specifically, @prop:vertices-optimal states that, for optimizing a linear reward function,
it is sufficient to reach a vertex of $Lann$.
@prop:reward-is-vertex shows that, most of the time, it is also necessary.

#prop[
  Let $(G, lambda)$ be a stabilizable matching problem with a surjective-only compatibility graph~$G$, and let $r = (r_1, dots, r_m) in RR^m$ be a vector of rewards associated with the edges of $G$.
  Consider the problem of finding a solution to~@eq:system with non-negative components that maximizes the reward rate $r^tr mu$, and let
  $F = {mu in Lann : r^tr mu = max_(z in Lann) r^tr z}$.
  Then $F$ is a non-empty face of $Lann$. In particular, there exists a vertex $mu in Lann$ that maximizes the reward (i.e., $mu in F$).
] <prop:vertices-optimal>

#proof[
  This is a standard result from convex optimization. Since $Lann$ is closed and bounded, there is a maximum $r_max$ among the rewards associated with vectors inside~$Lann$. The set~$F$ is the intersection of the hyperplane ${y in RR^m : r^tr y = r_max}$ with $Lann$. Therefore, it is a non-empty face of $Lann$. That any non-empty face contains a vertex follows from the lattice structure of the faces of polytopes.
]

#prop[
  Let $(G, lambda)$ be a stabilizable matching problem with a surjective-only compatibility graph~$G$, and let $r in Delta^(m-1)$ be a vector of rewards drawn according to a positive Lebesgue density over $Delta^(m-1)$, the standard simplex of $RR^m$. Let $F = {mu in Lann : r^tr mu = max_(z in Lann) r^tr z}$ be the set of the optimal matching-rate vectors for $r$. Then, with probability 1, $F = {mu_r}$, where $mu_r$ is a vertex of $Lann$.
] <prop:reward-is-vertex>

#proof[
  As in @prop:vertices-optimal, the non-empty face~$F$ is the intersection of the hyperplane ${y in RR^m : r^tr y = max_(z in Lann) r^tr z}$ with $Lann$. If its dimension is more than $0$, it contains
  a $1$-dimensional face of $Lann$ (an _edge_). Let $b in RR^m without {0}$ be a direction of
  that edge. We have $b^tr r = 0$. The set ${r in Delta^(m-1) : b^tr r = 0}$, if it exists, has a dimension at most $m-2$, so the probability that $b^tr r = 0$ is $0$. As the number of edges of $Lann$ is finite, we conclude that, with probability 1, $F$ does not contain any edge of $Lann$, which means it is reduced to a single vertex.
]

Building on #cref(<prop:vertices-optimal>, <prop:reward-is-vertex>), a natural question is: _Can a given vertex be achieved by a stable policy?_ It is answered by @coro:achievable.

#prop[
  Let $(G, lambda)$ be a stabilizable matching problem with a surjective-only compatibility graph~$G$. Let $La_Pol$ be the set of matching-rate vectors achieved by stable policies adapted to $(G, lambda)$, $mu$ a vertex of the polytope $Lann$ associated to $(G, lambda)$, and $E^star subset E$ the support of $mu$. We distinguish two cases, depending on whether $mu$ is bijective or injective-only (cf. @prop:vertex).
  #statements[
    + If $mu$ is bijective (meaning that $|E^star| = n$), then $mu in La_Pol$. In fact, $mu = mu(mles)$, where $mles$ is the #acrfull("ml") policy adapted to~$G$ with a filter on~$E^star$, i.e. the #gls("ml") policy applied to the subgraph $G^star = (V, E^star)$.
    + If $mu$ is injective-only (meaning that $|E^star| < n$), then $mu in.not La_Pol$: no stable policy can achieve $mu$.
  ]
] <coro:achievable>

#proof[
  Let $G^star = (V, E^star)$ be the subgraph of $G$ associated with $mu$, $p = |E^star|$ be the number of positive coordinates of $mu$, and let $A^star$ denote the $n times p$ incidence matrix of~$G^star$. As $G^star$ is injective (@prop:vertex), the restriction~$tilde(mu)$ of the vector~$mu$
  to its positive coordinates is the only solution
  of the conservation equation $A^star thin tilde(z) = lambda$, of unknown $tilde(z) in RR^p$. We now consider the two cases separately:
  #statements[
    + If $G^star$ is bijective,
      @prop:stability-region-form
      implies that the matching problem $(G^star, lambda)$
      is stabilized by the #gls("ml") policy: $G^star$ is bijective
      and $tilde(mu)$, the unique solution to the conservation equation~$A^star z = lambda$, has positive coordinates. The unicity of $tilde(mu)$ ensures that it is the matching rate achieved by that policy.
      To prove $mu in La_Pol$, we consider the #gls("ml") policy with a filter on $E^star$ on the matching problem $(G, lambda)$, denoted $mles$. $mles$ behaves exactly like the greedy #gls("ml") policy on $(G^star, lambda)$, which is stable with matching rate $tilde(mu)$, as we just saw. Hence, the model $(G, lambda, mles)$ is stable, and its matching rate, which is $tilde(mu)$ on $E^star$ and $0$ elsewhere, coincides with $mu$. This proves that $mu in La_Pol$.
    + If $G^star$ is injective-only, @prop:stability-region-nonempty implies that the matching problem
      $(G^star, lambda)$ is not stabilizable.
      We prove that $mu in.not La_Pol$ by contradiction.
      Suppose that $mu in La_Pol$, and let $Phi$ be a stable policy on $(G, lambda)$ such that $mu(Phi) = mu$.
      We have $mu_k (Phi) = 0$ for each $k in E without E^star$. But the matching rate $mu_k (Phi)$ along an edge~$e_k in E$ with endpoints~$i$ and~$j$ is also given by
      #nonum($ mu_k (Phi)
        &= lambda_i sum_(s, s' in cS) pi(s) Phi(s, i, j, s')
        + lambda_j sum_(s, s' in cS) pi(s) Phi(s, j, i, s'), $)
      where $pi$ is the equilibrium distribution of the Markov chain $(S_t, t in NN)$.
      Since $lambda_i > 0$, $lambda_j > 0$, and the distribution $pi$ is positive on its support~$cS$,
      it follows that the matching rate $mu_k (Phi)$ is zero
      if and only if $Phi(s, i, j, s') = Phi(s, j, i, s') = 0$
      for each $s, s' in cS$, that is, items of classes~$i$ and~$j$ are
      _never_ matched with one another under policy~$Phi$.
      In this case, $Phi$ also defines a stable policy on the matching problem $(G^star, lambda)$, which contradicts our assumption that the matching problem $(G^star, lambda)$ is not stabilizable. Therefore, $mu in.not La_Pol$.
  ]
]

@coro:achievable shows that optimizing linear rewards is straightforward when the vertex is bijective: we simply need to forbid the edges outside the support of the vertex. Thus, no inherent trade-off exists between reward maximization and system stability in this case. Note that a trade-off can still exist between optimizing the reward and minimizing the expected sum of queue lengths, as forbidding a subset of edges limits the flexibility of the policy.
In contrast, for the injective-only case, optimality requires a trade-off with stability. Before presenting a policy that navigates this balance, we summarize in @sec:existing-policies what existing policies already achieve.

== What existing policies achieve. <sec:existing-policies>

Before introducing our policy, we summarize what existing matching policies achieve and delineate the gap that our contribution fills. Recall from @coro:achievable that a bijective vertex can be reached by a stable policy, whereas an injective-only vertex cannot; the relevant questions are therefore _how closely_, and _at what cost in queue length_, each type of vertex can be approached.

#paragraph[Bijective vertices.]
When the optimal vertex~$mu$ is bijective, it can be achieved _exactly_ by a stable policy: it suffices to run the #gls("ml") policy with a filter on the support~$E^star$ of~$mu$ (@coro:achievable(i)), which keeps the expected queue length bounded. This is the match-the-longest-queue optimal policy of @KAG23 in the regime where their #glsf("gpc") holds. Consequently, for a bijective vertex, there is no trade-off between reward maximization and stability, only a milder one between reward and queue length. Since all vertices are bijective with probability one when the arrival rates are generic (@prop:all-is-bijective), this case already covers most instances.

#paragraph[Injective-only vertices.]
When the optimal vertex is injective-only, no stable policy achieves it exactly, and the two existing lines of work behave differently. The #gls("ml")
policy of @KAG23, which underlies their queue-length bound, does _not_ extend to this case: restricted to an injective-only support, it makes the system unstable. The #glsf("egpd") policy of @NS19, in contrast, approaches _any_ vertex (bijective or injective-only) while guaranteeing stability, but it offers no explicit control over the queue lengths (its reward--delay trade-off is observed only empirically).

#paragraph[Our contribution.]
The $epsilon.alt$-filtering policy introduced next closes this gap: it carries the reachability _and_ the explicit queue-length bounds of @KAG23 over to injective-only vertices. For every $epsilon.alt > 0$ it produces a stable system whose matching rate is $O(epsilon.alt)$-close to the target injective-only vertex while its expected queue length stays $O(1 \/ epsilon.alt)$ (@prop:converging_to_vertex); and we prove this trade-off to be fundamental through an $Omega(1 \/ epsilon.alt)$ lower bound on the second moment of the queue lengths (@prop:lower_bound). Like the policies of @KAG23 and @NS19, ours is a plain variant of match-the-longest; its one new ingredient is
to _mark_ an $epsilon.alt$-fraction of arrivals that may use every edge, just enough to restore stability, as explained in @sec:achievability.
A precise, framework-by-framework comparison is deferred to @sec:comp_to_lit and @app:comp_to_lit.

== $epsilon.alt$-filtering policy. <sec:achievability>
Given an injective vertex~$mu$ of~$Lann$, we now construct a sequence of policies, that we call $epsilon.alt$-filtering policies, which converge to the vertex $mu$ as $epsilon.alt arrow.b 0$ while also upper bounding the expected queue lengths. Note that the distance to $mu$ and the expected queue length are directly tied to our main scalar performance metrics, namely regret and delay#footnote[
  Queue length and delay are related by Little's law (see @subsec:performance).
  Consider a stable policy $Phi$ with matching rate $mu(Phi) in Lann$ and regret $R(Phi)$.
  We have $R(Phi) = r^tr (mu - mu(Phi)) = cos(theta) thin ||r||_2 dot.c ||mu - mu(Phi)||_2$, where $theta$ denotes the angle between $r$ and $mu - mu(Phi)$.
  In particular, $R(Phi) lt.eq.slant ||r||_2 dot.c ||mu - mu(Phi)||_2$: if you are close to $mu$, your regret is low.
  Conversely, if $kappa$ denotes the minimum possible cosine between $r$ and $mu - mu'$ for $mu' in Lann without {mu}$ (i.e., $kappa = min_(mu' in Lann without {mu}) (r^tr (mu - mu'))/(||r||_2 dot.c ||mu - mu'||_2)$), we obtain $R(Phi) gt.eq.slant kappa ||r||_2 dot.c ||mu - mu(Phi)||_2$.
  Therefore, $kappa ||r||_2 dot.c ||mu - mu(Phi)||_2 lt.eq.slant R(Phi) lt.eq.slant ||r||_2 dot.c ||mu - mu(Phi)||_2$.
  Note that if $mu$ is the unique optimal solution (as is often the case; see @prop:reward-is-vertex), then $kappa > 0$: if you are far from $mu$, your regret is high.
]. The principle of $epsilon.alt$-filtering policies is as follows: A priori, only matches within the target set $E^star$ are performed. However, when a new item arrives, it is marked with low ($epsilon.alt$) probability as eligible for all matches in $E$. For a match outside $E^star$ to be made, the selected pair must contain at least one such marked item.
Marks allow some matches to be made outside $E^star$, which ensures stability. Their low probability ensures that the resulting matching-rate vector is close to the target vertex $mu$.

Formally, given $0 < epsilon.alt < 1$, we label each incoming arrival by
'$-$' (marked) with probability $epsilon.alt$ and '$+$' (unmarked) otherwise,
independently of everything else.
An item with class~$i$ and label $ell in {+, -}$ is said to have type~$i^ell$. We denote the number of items of type~$i^ell$ at time $t$ by $Q_(t, i^ell)$. Thus, the total number of class-$i$ items at time $t$ is $Q_(t, i) = Q_(t, i^+) + Q_(t, i^-)$. Now, we restrict our attention to policies that do _not_ match type-$i^+$ items to type-$j^+$ items for all ${i, j} in E class("normal", backslash) E^star$. The policies that follow this restriction in the original graph~$G$ can be viewed as policies operating on the augmented graph $G' = (V', E')$, with $V' = lr({i^ell : i in V, space ell in {+, -}})$ and $E' = E^+ union E^(plus.minus) union E^(-)$, where
#nonum($ E^+ &= lr({{i^+, j^+} : {i, j} in E^star}), \
  E^(plus.minus) &= lr({{i^+, j^-} : {i, j} in E}), \
  E^(-) &= lr({{i^-, j^-} : {i, j} in E}). $)
The arrival-rate vector in the augmented graph is given by $lambda_epsilon.alt^prime in Rnn^(2n)$ with $lambda_(epsilon.alt, i^+)^prime = (1 - epsilon.alt) lambda_i$ and $lambda_(epsilon.alt, i^-)^prime = epsilon.alt lambda_i$ for each $i in V$. An $epsilon.alt$-filtering policy adapted to $(G, lambda)$ with filter $E^star$ refers to a policy adapted to $(G', lambda_epsilon.alt^prime)$.
For example, an $epsilon.alt$-filtering #gls("ml") policy adapted to $(G, lambda)$ with filter $E^star$ mimics the #gls("ml") policy adapted to $(G', lambda_epsilon.alt^prime)$. To be more precise, for a given state $q in Rnn^(2n)$, an incoming item of type~$i^ell$ is matched with a type in the set $arg max_(j^(ell') in V' : {i^ell, j^(ell')} in E') q_(j^(ell'))$.

Note that, for any greedy policy adapted to $(G', lambda_epsilon.alt^prime)$, most arrivals are matched using edges in~$E^+$, or equivalently $E^star$, as items are labeled '$+$' with probability $1 - epsilon.alt$. As $G^star$ is the support graph of the vertex~$mu$, we can then show that such a policy ensures that the matching rate on ${i^+, j^+}$ is $O(epsilon.alt)$ close to $mu_(i, j)$ for all ${i, j} in E^star$. Next, to bound the expected queue lengths, we define $delta(G, lambda)$, the #gls("crpg"), as follows:
$ delta(G, lambda) = min_(cI in ind) lr({ sum_(j in V(cI)) lambda_j - sum_(i in cI) lambda_i }). $ <eq:crp_gap>
Note that, by @prop:stability-region-form, the matching problem $(G, lambda)$ is stabilizable if and only if $delta(G, lambda) > 0$. Intuitively, $delta(G, lambda)$ characterizes the minimum slack between the arrival rate of any independent set $cI$ and its neighbors $V(cI)$. The arrival rate of the neighbors acts as a service rate for $cI$, and the #gls("crpg") $delta(G, lambda)$ is reminiscent of the heavy-traffic parameter for a single-server queue. The #gls("crpg") is also related to the #glsf("gpg") @KAG23, which we discuss in @sec:comp_to_lit. Now, we are ready to state the main result of this section that formalizes the trade-off between reward and expected queue lengths.

#thm[
  Let $(G, lambda)$ be a stabilizable matching problem with a surjective-only compatibility graph~$G$, and consider a vertex $mu$ of $Lann$ with support graph $G^star = (V, E^star)$, where $E^star = {k in E : mu_k > 0}$. For each $epsilon.alt > 0$, let $mle$ denote the $epsilon.alt$-filtering #gls("ml") policy adapted to $(G, lambda)$ with filter $E^star$. Then, $(G, lambda, Phi_epsilon.alt)$ is stable and there exist $C_1, C_2 in Rnn$ such that, for all $epsilon.alt in (0, 0.5)$, we have
  #nonum($ norm(mu lr((mle)) - mu)_1 <= C_2 epsilon.alt, quad
    bb(E) lr([sum_(i in V) Q_i]) <= C_1 / (min lr({epsilon.alt min_(i in V) lambda_i + delta(G^star, lambda), delta(G, lambda)})), $)
  where $Q = (Q_1, Q_2, dots, Q_n)$ is the steady-state queue-length vector in $(G, lambda, Phi_epsilon.alt)$.
] <prop:converging_to_vertex>
Now we present a sketch of the proof of @prop:converging_to_vertex that highlights the intuition behind the result.

#proof(title: [Sketch of the Proof (See @app:converging_to_vertex for the complete proof)])[
  We first consider an arbitrary matching problem $(G, lambda)$.
  Note that the #gls("crpg") $delta(G, lambda)$ is reminiscent of the heavy-traffic parameter for a single-server queue. We make this intuition rigorous by showing that, under the #gls("ml") policy, we have
  $ bb(E) lr([sum_(i in V) Q_i]) = O lr((1 / (delta(G, lambda)))). $ <eq:expected_q_ht>
  The above result holds for any matching problem $(G, lambda)$ operating under the #gls("ml") policy as long as $delta(G, lambda) > 0$ (equivalently, whenever the matching problem $(G, lambda)$ is stabilizable). Now, we use the above result to analyze the $epsilon.alt$-filtering #gls("ml") policy adapted to $(G, lambda)$ with filter $E^star$. Recalling that this is exactly the #gls("ml") policy adapted to $(G', lambda_epsilon.alt^prime)$, we turn our attention to the augmented matching problem $(G', lambda_epsilon.alt^prime)$ and prove the following:

  *Expected queue length bound:*
  We show that $delta(G', lambda_epsilon.alt^prime) = Omega(min{epsilon.alt + delta(G^star, lambda), delta(G, lambda)})$, and so, the expected queue length is $O(1 \/ min{epsilon.alt + delta(G^star, lambda), delta(G, lambda)})$ by @eq:expected_q_ht. The idea is that the edges in $E^+$ contribute $delta(G^star, lambda)$ to the #gls("crpg") because $E^+$ mimics $E^star$. In addition, matching $Theta(epsilon.alt)$ arrivals using the edges in $E^(plus.minus) union E^(-)$ contributes an additional $Omega(epsilon.alt)$ to the #gls("crpg") because $E^(plus.minus) union E^(-)$ mimics $E$. Thus, we have $delta(G', lambda_epsilon.alt^prime) = Omega(min{epsilon.alt + delta(G^star, lambda), delta(G, lambda)})$, which by~@eq:expected_q_ht implies the expected queue length in steady state is at most $O(1 \/ min{epsilon.alt + delta(G^star, lambda), delta(G, lambda)})$. The minimum with $delta(G, lambda)$ is intuitive, as $delta(G, lambda)$ is the #gls("crpg") of the original graph $G$, which is the best-case scenario of using all edges to make matches.

  *Matching rate is* $O(epsilon.alt)$ *close to* $mu$*:* We show that we are $O(epsilon.alt)$ close to the vertex $mu$ by bounding the frequency of "bad" matches, i.e., the matches that do not correspond to the support graph $G^star$. Such edges are of the form $(i^+, j^-)$ or $(i^-, j^-)$. We use the conservation equations given by @eq:system-equations along with the fact that the arrival rate to vertices ${i^- : i in V}$ is $O(epsilon.alt)$ to prove this statement.

  Combining the two steps above completes the proof of the theorem.
]
Now we discuss the implications of the above theorem separately for bijective and injective-only vertices.

=== Approaching a bijective vertex.

When $mu$ is a bijective vertex, we have $delta(G^star, lambda) > 0$ because $(G^star, lambda)$ is stabilizable (Proposition~#nref(<coro:achievable>)). Thus, we can let $epsilon.alt -> 0$ in @prop:converging_to_vertex to conclude $mu(Phi_0) = mu$ and $bb(E) lr([sum_(i in V) Q_i]) <= C_1/(delta(G^star, lambda)) < infinity$. Thus, we observe no trade-off between stability and approaching a bijective vertex. In fact, the $epsilon.alt$-filtering ML policy converges to the ML policy with filter $E^star$ as $epsilon.alt -> 0$, which is stable by Proposition~#nref(<coro:achievable>). Moreover, @prop:converging_to_vertex implies that the trade-off between the reward and the expected queue lengths still exists. In particular, if $delta(G^star, lambda) < delta(G, lambda)$, then, as $epsilon.alt$ increases, the expected queue length decreases at the expense of moving away from the vertex $mu$. Intuitively, as $epsilon.alt$ increases, it happens more often that we use all edges in the graph to make matches, which helps to reduce the expected queue lengths. At the same time, it happens more often that we use the edges in $E class("normal", backslash) E^star$, resulting in moving away from the vertex $mu$. Note that the expected queue length is always $O(1 \/ delta(G, lambda))$ for any choice of $epsilon.alt > 0$. This upper bound corresponds to the best-case scenario (see @lemma:stability_generic in @app:converging_to_vertex) of using all the edges in $E$ to make matches. In @sec:numerical-results, we analyze this trade-off via simulations and observe a mild trade-off (compared to the injective-only case) between the two objectives, aligning with the result of @prop:converging_to_vertex.

=== Approaching an injective-only vertex. <sec:approaching-injective-only-vertices>

For an injective-only vertex, we have $delta(G^star, lambda) = 0$, and so, @prop:converging_to_vertex implies the following:
$ norm(mu lr((mle)) - mu)_1 <= C_2 epsilon.alt, quad
  bb(E) lr([sum_(i in V) Q_i]) <= C_1 / (min lr({epsilon.alt min_(i in V) lambda_i, delta(G, lambda)})). $ <eq:trade-off>
As $epsilon.alt -> 0$, the expected queue length increases to infinity, substantiating that the matching problem $(G^star, lambda)$ is unstable as shown in Proposition~#nref(<coro:achievable>). Equation~@eq:trade-off establishes the trade-off between approaching an injective-only vertex and ensuring a stable system: it shows an $O(1 \/ epsilon.alt)$ expected queue length bound, while being $epsilon.alt$ close to the injective-only vertex $mu$.

#exa(name: [$epsilon.alt$-filtering on the diamond])[
  Consider the diamond graph of @fig:illustration with degree-proportional arrival rates $lambda = (2, 3, 3, 2)$ and reward vector $r = (1, thin 1.1, thin 1, thin 0.1, thin 1)$, where the edges are
  in lexicographical order (${1,2}, {1,3}, {2,3}, {2,4}, {3,4}$),
  so that edge ${1,3}$ carries the largest reward. Here $Lann$ is the segment $mu = (1+alpha, thin 1-alpha, thin 1, thin 1-alpha, thin 1+alpha)$, $alpha in [-1,1]$, and both of its vertices, $(0,2,1,2,0)$ and $(2,0,1,0,2)$, are injective-only (each has only three positive coordinates). Since $r^tr mu = 4.2 + 0.8 thin alpha$, the reward is maximized at the vertex $mu^star = (2,0,1,0,2)$, supported on the path $E^star = {{1,2}, {2,3}, {3,4}}$. The stable optimum thus _disables_ the highest-reward edge ${1,3}$, whose presence is nevertheless required for stabilizability: reward maximization and stability are in conflict here.

  Because $mu^star$ is injective-only, no stable policy attains it (@coro:achievable), and the #gls("ml") policy filtered to $E^star$ is unstable, since $delta(G^star, lambda) = 0$. This is the degenerate regime in which the general-position condition of @KAG23 fails (its correspondence with $delta$ is detailed in @sec:comp_to_lit). The $epsilon.alt$-filtering #gls("ml") policy, in contrast, is stable for every $epsilon.alt > 0$: since $delta(G, lambda) = 2 > 0$, @prop:converging_to_vertex yields a matching rate within $O(epsilon.alt)$ of $mu^star$ at the price of an $O(1 \/ epsilon.alt)$ expected queue length. We evaluate this trade-off numerically for the same graph in @sec:numerical-results.
] <ex:eps-filtering>

We now show that this trade-off is fundamental:
no sequence of matching policies can converge to an injective-only vertex of $Lann$ while maintaining finite queue lengths.

#thm[
  Consider an injective-only vertex $mu$ of $Lann$.
  For each policy $Phi$ adapted to $G$
  and such that the matching model $(G, lambda, Phi)$ is stable,
  if $norm(mu(Phi) - mu)_1 <= epsilon.alt$,
  then $bb(E) lr([norm(Q)_2^2]) >= Omega lr((1 \/ epsilon.alt))$.
] <prop:lower_bound>

#proof[
  See @app:lower_bound.
]

Two remarks on how this lower bound relates to the upper bound of @prop:converging_to_vertex. First, the bounds are stated for _different_ moments and norms: @prop:lower_bound lower-bounds the second moment $bb(E)[norm(Q)_2^2]$, whereas @prop:converging_to_vertex upper-bounds the first moment $bb(E)[sum_i Q_i]$; the two therefore do not match directly. Since $bb(E)[norm(Q)_2^2] >= bb(E)[norm(Q)_1]^2 \/ n$ by Cauchy--Schwarz, the second-moment bound does not by itself imply an $Omega(1 \/ epsilon.alt)$ lower bound on the first moment, and we do not know whether the $Omega(1 \/ epsilon.alt)$ order is tight for either moment; we conjecture that a matching $Omega(1 \/ epsilon.alt)$ lower bound holds already for the first moment. A recent preprint @M26[Corollary~5.5] proposes a proof of this conjecture. If confirmed, this result would show, together with @prop:converging_to_vertex, that $epsilon.alt$-filtering achieves the optimal order $Theta(1 \/ epsilon.alt)$ for the first moment; by the inequality above, it would also give an $Omega(1 \/ epsilon.alt^2)$ lower bound on the second moment. Second, regardless of this gap, @prop:lower_bound establishes that the trade-off between approaching an injective-only vertex and keeping the queues small is fundamental, and it recalls that no such trade-off arises for bijective vertices.

#rem[
  @app:lower_bound actually proves
  a more general version of @prop:lower_bound
  where we consider matching policies that can form
  at most~$cal(M)$ pairs of items at each time step,
  for some $cal(M) in NN_(> 0)$.
]

== Connections to the literature. <sec:comp_to_lit>

Reward maximization in stochastic matching has recently received considerable attention @NS19 @WXY23 @G24 @KAG23 @KAG24. We take a different angle: we use stability, through the conservation equation~@eq:system, to characterize the achievable matching rates globally, as a polytope, and then optimize over it. With the notable exception of @NS19, this line of work and ours (which builds on @BCM21) developed largely in parallel and independently, over a similar period; several findings therefore overlap, and where they do we attribute them to the earliest source. We outline the correspondence here and defer the detailed, framework-by-framework comparison to @app:comp_to_lit.

The reward-maximization literature centers on the #glsf("spp"), a linear program whose optimal solution, under the #glsf("gpc") of @KAG23, is a unique non-degenerate vertex, precisely a _bijective_ vertex in our terms. In this regime the two frameworks coincide: the filtered #gls("ml") policy of @coro:achievable is the
#gls("ml")
optimal policy of @KAG23, and their #glsf("gpg")~$tilde(epsilon.alt)$ (a robustness margin of the optimal solution) is closely related to the #glsf("crpg")~$delta(G, lambda)$ of~@eq:crp_gap, which itself already appears in @KAG23[Section~5.1]; the precise relation $delta(G, lambda) >= delta(G^star, lambda) >= tilde(epsilon.alt)$ is established in @app:comp_to_lit. Our results depart from this literature exactly when the #gls("gpc") fails, that is, when the optimal vertex is injective-only: then $tilde(epsilon.alt) = 0$, the policy of @KAG23 is no longer stable, and one must resort to $epsilon.alt$-filtering or to the #glsf("egpd") policy of @NS19, whose rewardless, stability-only variant we call #gls("vqml") and reuse for hypergraphs in @sec:hypergraphs. @G24 and @WXY23 extend the primal--dual approach to multi-way matching and to a dual form of the #gls("gpc")\; we relate them to our polytope in @app:comp_to_lit. A numerical comparison of all these policies is reported in @sec:numerical-results.
