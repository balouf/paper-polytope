#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *

= Extensions of our results. <sec:extensions>

This article focuses on the matching rates of stable policies in the context of two-way matching, emphasizing linear optimization. However, our approach extends beyond this setting. In this section, we present two such extensions: @sec:non-linear-optimization addresses the case of non-linear reward functions, and @sec:hypergraphs outlines the adaptation of our work to hypergraphs, enabling the possibility of discarding items and multi-way matching.

== Non-linear optimization. <sec:non-linear-optimization>

@coro:achievable introduced $La_Pol$, the set of matching rates achievable by a stable policy, and compared it to the vertices of $Lann$, which contain the optimal solutions for linear reward optimization.

However, when considering a non-linear reward function $r(mu)$, an optimal solution can lie anywhere within $Lann$. For example, one might want a stable policy to be as close as possible to a target matching-rate vector $mu_0$ and use the reward function $r(mu) = -||mu - mu_0||_1$. Ideally, we would like $La_Pol$ to be as close to $Lann$ as possible. The following proposition demonstrates that this is indeed the case.

#prop[
  Let $La_Pol$ be the set of matching-rate vectors achievable by a stable policy adapted to a given stabilizable matching problem $(G, lambda)$. Then, $La_Pol$ is convex.
  Furthermore, any positive solution to the conservation equation @eq:system can be obtained by a stable policy, that is,
  #nonum($ Lap subset.eq La_Pol subset.eq Lann#math-text[, where ]Lap = {mu in Rp^m : A mu = lambda}#math-text[.] $)
  In the particular case where all vertices of $Lann$ are bijective, we have $La_Pol = Lann$.
] <prop:convexity>

#proof[
  Convexity of~$La_Pol$ is shown in @app:convexity-proof.
  The inclusion $La_Pol subset.eq Lann$ follows from the discussion in @subsec:conservation: any stable policy yields a matching-rate vector that satisfies~@eq:system with non-negative coordinates.
  We now prove that $Lap subset.eq La_Pol$.
  Since $La_Pol$ is convex, so is its closure. By @prop:converging_to_vertex, this closure contains all vertices of~$Lann$, hence their convex hull~$Lann$. A convex set contains the interior#footnote[Here, the notion of _interior_ refers to the canonical $RR^d$ topology of the $d$-dimensional affine space of solutions to the conservation equation.]
  of its closure,
  so $La_Pol$ contains $Lap$, the interior of~$Lann$. In the particular case where all vertices are bijective, they all belong to $Lapol$, leading to the equality $Lapol = Lann$.
]

@prop:convexity is essentially an existence result,
as the policy constructed
to show convexity of~$Lapol$ in @app:convexity-proof
may be both hard to implement
(as it requires computing the mean return time to a particular state
of two Markov chains)
and undesirable in practice
(as the matching rate will have high variance).
An interesting follow-up question
is thus to explore practical methods to
reach an arbitrary vector in~$Lapol$.

== Hypergraphs. <sec:hypergraphs>

A hypergraph $G = (V, E)$ consists of a set of nodes $V$ and a set of hyperedges
$E$, where each hyperedge is a multi-subset (i.e., potentially allowing multiplicities) of $V$ of arbitrary size, starting from one. This contrasts with simple graphs, where each edge is a pair of distinct nodes. Stochastic matching models extend naturally to hypergraphs as follows: when a matching decision is made, items corresponding to the selected hyperedge are removed from the system.

Our approach adapts to hypergraphs with limited changes: the spin-off paper by @M26 states and proves the extension to hypergraphs of the stabilizability characterization of @prop:stability-region-form, in the support form of condition~#nref(<cond:stability-region-form-4>). The key elements are:
- The incidence matrix $A$ for hypergraphs is defined analogously to simple graphs but can be any matrix in $NN^(n times m)$, with $a_(i, k)$ indicating how many items of node~$i$ are consumed by match~$k$.
  The connection between properties of $A$ and stability remains, particularly @prop:stability-region-nonempty. However, some graph-specific results, such as the characterization of surjectivity using non-bipartite components (@def:surjective#nref(<cond:surjective-4>))
  or the description of $ker(A)$ in terms of cycles and kayak paddles (@sec:basis-of-the-kernel-of-the-incidence-matrix), do not easily generalize to hypergraphs.
- @prop:stability-region-form remains valid: this is precisely the main result of @M26. It was also independently and concurrently obtained in @NB26. In particular, the stability condition #nref(<cond:stability-region-form-3>) can still be verified by computing $A^(-1) lambda$ for bijective hypergraphs, or solving @eq:linear for surjective-only hypergraphs. The negative examples of @RM21 are all consistent with the characterization, each either failing surjectivity of~$A$ or failing to have a positive solution to the conservation equation~@eq:system.
- Some policies from #cref(<sec:non-unicyclic>, <sec:numerical-results>) that optimize the matching-rate vector, specifically $mles$, $mle$, and $mlk$, rely on the maximal stability property of the #gls("ml") policy in simple graphs. This property does not extend to hypergraphs#footnote[In hypergraphs, stabilizable matching problems exist where no greedy policy is stable.], necessitating alternative maximally stable policies. We choose #gls("vqml"), the rewardless version of #gls("egpd"), whose maximal stability on hypergraphs is proven in @M26, building on the drift analysis of #gls("egpd") in @NS19. Other choices are possible (e.g., the maximally stable online assignment policy of @NB26).

We now illustrate these adaptations through numerical results on example cases. We apply the policies from @tab:policies_simu, adapted to hypergraphs by always using #gls("vqml") instead of #gls("ml") as the base policy, following the simulation methodology described in @sec:methodology. These examples highlight the performance of the proposed policies in the hypergraph context.

=== Original example from @NS19.

@NS19 considered the hypergraph shown in @fig:hypergraph for the numerical evaluation of their policy $egpd$. This hypergraph consists of four nodes, each with a mono-edge (i.e., a $1$-edge),
plus two regular 2-edges and one 3-edge. Each hyperedge here is a plain set, i.e., without multiplicity, so the incidence matrix of this example is binary. It can be verified that this hypergraph is surjective-only, and the solution space to @eq:system has dimension 3.

#figure(
  graph({
    import cetz.draw: *
    let d = .4
    let r = node-radius("1")
    let gap = 2 + 2 * r
    let P = ("1": (0, 0), "2": (gap, 0), "3": (2 * gap, 0), "4": (3 * gap, 0))
    let x(i) = P.at(str(i)).at(0)
    let hedge(name, p, anchor, body) = {
      content(p, body, anchor: anchor, padding: inner-sep / 1cm, name: name)
      on-layer(-1, rect(name + ".south-west", name + ".north-east", radius: 4pt,
        fill: white, stroke: .4pt))
    }
    let join(a, b) = on-layer(-2, line(a, b, stroke: .4pt))
    nodes(P)
    for (i, w) in ((1, $-1$), (2, $-1$), (3, $1$), (4, $2$)) {
      hedge("h" + str(i), (x(i), r + d), "south", $r_({#str(i)}) = #w$)
      join(P.at(str(i)), "h" + str(i))
    }
    hedge("h12", (x(1), -r - d), "north", $r_({1, 2}) = 5$)
    join("h12", P.at("1"))
    join("h12", P.at("2"))
    hedge("h23", (x(2), -r - d), "north", $r_({2, 3}) = 4$)
    join("h23", P.at("3"))
    join("h23", P.at("2"))
    hedge("h234", (x(3), -r - d), "north", $r_({2, 3, 4}) = 7$)
    join("h234", P.at("3"))
    join("h234", P.at("2"))
    join("h234", P.at("4"))
  }),
  caption: [Hypergraph studied in @NS19. The rewards associated with each hyperedge are indicated.],
) <fig:hypergraph>

The authors consider a single reward vector (shown in @fig:hypergraph) and two distinct arrival-rate vectors: $lambda = (1.2, 1.5, 2, 0.8)$ and $lambda = (1.8, 0.8, 1.4, 1)$. Both problems are stabilizable. The first generates a polytope $Lann$ with 8 vertices, while the second generates a polytope with 4 vertices. All vertices are bijective, indicating that the reward can always be optimized using the filtering policy $mles$.
The performance of the considered policies under these conditions is shown in @fig:perf-stol. The key observations are:
- All parameterized policies can minimize the regret when their parameter is aggressive enough.
- As noted in @NS19, the delay experienced by $egpd$ continues to grow as $1 \/ beta$, even after the regret reaches zero.
- $egpdp$ only keeps a bounded delay in the second setting.
- The delay experienced by $mle$ appears bounded but remains higher than that of $mles$. This contrasts with the expected convergence to $mles$, as observed in @sec:simu-diamond-bijective. We attribute this to unforeseen interactions between the expanded graph, on which $mle$ dispatches arrivals unevenly, and the virtual queue reservation mechanism.
- For both $mlk$ and $crpd$, the delay converges to that of $mles$, which is consistent with @sec:simu-diamond-bijective. Adjusting the parameters makes it possible to control the delay/regret trade-off.

#subfig(
  columns: 2,
  figure({ set grid(gutter: 0pt, align: auto); include "../figures/ns19-a.typ" },
    caption: [$lambda = (1.2, 1.5, 2, 0.8)$, $mu = (0, 0, 1.7, 0.5, 1.2, 0, 0.3)$]),
  figure({ set grid(gutter: 0pt, align: auto); include "../figures/ns19-b.typ" },
    caption: [$lambda = (1.8, 0.8, 1.4, 1)$, $mu = (1, 0, 1.4, 1, 0.8, 0, 0)$]), <fig:perf-stolb>,
  caption: [Reaching the vertex corresponding to $r = (-1, -1, 1, 2, 5, 4, 7)$ in @fig:hypergraph.],
  label: <fig:perf-stol>,
)

=== Augmenting stability. <sec:case-study-unstable-policy>

@fig:unstable-optimal in @sec:non-unicyclic presented a toy example
where the optimal stable policy does not achieve the optimal achievable reward.
This demonstrates that imposing stability can limit performance in terms of matching rates, or equivalently that
the optimal matching rate may require discarding a fraction of arrivals and thus lie outside $Lann$. Following @G24, this issue can be addressed by augmenting each under-demanded node with a zero-reward mono-edge, thereby allowing excess items to be discarded.

In the toy example of @fig:unstable-optimal, adding a mono-edge to class 4 creates a third vertex in the polytope, which zeros the edges ${2, 4}$ and ${3, 4}$. This vertex is bijective, making $mles$ both optimal and stable.

#figure(
  include "../figures/abandonment.typ",
  caption: [$G$: diamond augmented with ${4}$; $lambda = (4, 4, 4, 2)$; $mu = (2, 2, 2, 0, 0, 2)$; $r = (-1, 1, 1, 1, 3, 2)$ (adversarial).],
) <fig:perf-abandon>

The performance of the considered policies under this setting is shown in @fig:perf-abandon. The most noteworthy findings are:
- $egpd$ and $mle$ can achieve low regret, but at the cost of high delay.
- All other parameterized policies rapidly converge to $mles$, with negligible regret/delay trade-off. We believe this is because the target vertex (a perfectly balanced triangle plus one discarded node) already yields low delay, so relaxing the constraints on edges ${2, 4}$ and ${3, 4}$ has minimal impact.

The case analyzed above is illustrative, but the role of mono-edges extends beyond this specific example. In general, adding mono-edges to a graph increases the dimensionality of the polytope, so that the original feasible region becomes a face of the enlarged polytope. For instance, augmenting the toy example transforms a segment into a triangle, with one side representing the original feasible set.

Providing one mono-edge per node makes any problem $(G, lambda)$ trivially stabilizable, for example by discarding all incoming items.
This augmentation also remedies instability caused by imbalanced arrival rates (a set of classes receiving more arrivals than its neighborhood can absorb), but it does not change the nature of existing vertices:
those that were injective-only remain injective-only, so the trade-off of @sec:approaching-injective-only-vertices persists.

It is crucial that mono-edges carry non-negative rewards to ensure that $Lann$ contains the optimal solution. If mono-edges have negative rewards, the discrepancy between stability and optimality may persist. For example, in @fig:perf-stolb, the best stable solutions are actually suboptimal due to the discarding of class~1 items with negative reward. In that case, absolute optimality requires the queue for class~1 to grow without bound.

#rem[
  If $G$ is a simple graph augmented with mono-edges, #cref(<def:injective>, <def:bijective>, <def:surjective>, <def:only>) remain entirely valid if we adopt the convention that a mono-edge is an odd cycle. In particular, if each connected component of $G$ contains at least one mono-edge, $G$ is surjective.

  Other definitions and formulas can be likewise adapted. For example, #cref(<eq:crp_gap>), which defines $delta(G, lambda)$, works with the convention that a node with a mono-edge does not belong to any independent set. As an illustration, one can check that the problem studied in @fig:perf-abandon satisfies $delta(G, lambda) = delta(G^star, lambda) = 4$. A graph with mono-edges everywhere yields $delta(G, lambda) = +infinity$ (all incoming items can be processed instantly).
]
