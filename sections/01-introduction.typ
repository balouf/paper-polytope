#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *

= Introduction. <sec:intro>

Stochastic dynamic matching problems,
in which items arrive at random instants
to be matched with other items,
have recently attracted much attention
in the stochastic-modeling community.
These challenging control problems
are highly relevant in many applications, including
supply-chain management,
pairwise kidney exchange programs,
and online marketplaces.
In pairwise kidney exchange programs for example,
each item represents a donor-receiver pair,
and two pairs can be matched
if the donor of each pair
is compatible with the receiver of the other pair.
In online marketplaces,
items are typically divided into two categories,
called demand and supply,
and the goal is
to maximize a certain long-term performance criterion
by appropriately matching
demand items with supply items.

In this paper, we consider the following
dynamic matching problem#footnote[Detailed definitions of the concepts discussed here will be given in @subsec:model.].
Items of different classes
arrive according to independent Poisson processes.
Compatibility constraints between items
are described by a simple graph on their classes,
such that two items can be matched
if their classes are neighbors in the graph.
Unmatched items are stored
in the queue of their class,
and a matching policy decides
which matches are performed and when.
All in all, a stochastic matching model
is described by a triplet $(G, lambda, Phi)$,
where $G = (V, E)$ is the compatibility graph,
$lambda = (lambda_1, lambda_2, dots, lambda_n)$
is the vector of per-class arrival rates,
and $Phi$ is the matching policy.
Assuming stability, i.e., existence of a steady-state behavior, the matching-rate vector, denoted by~$mu$, represents the average rates at which each type of match is performed.
In @fig:illustration for instance,
there are four item classes
numbered from~1 to~4;
classes~2 and~3 are compatible with all classes,
while classes~1 and~4 are compatible only with classes~2 and~3.

#let queue-in-node(c, rotation, items) = {
  let (h, w, s) = (1, .4, .7)
  let pt((x, y)) = {
    let (u, v) = (s * (x - h / 2), s * (y - w / 2))
    let a = rotation * 1deg
    (c.at(0) + u * calc.cos(a) - v * calc.sin(a), c.at(1) + u * calc.sin(a) + v * calc.cos(a))
  }
  cetz.draw.line(pt((0, 0)), pt((h, 0)), pt((h, w)), pt((0, w)), stroke: 0.4pt)
  for x in range(1, items + 1) {
    cetz.draw.line(
      pt((h * (1 - (x - 1) / 8), 0)), pt((h * (1 - x / 8), 0)),
      pt((h * (1 - x / 8), w)), pt((h * (1 - (x - 1) / 8), w)),
      close: true, fill: rgb(0, 0, 255), stroke: 0.4pt,
    )
  }
}

#figure(
  graph({
    let P = place-nodes(((2, 1, 30), (3, 2, -30), (4, 2, -90)), d: 3.2, scale: .8)
    let r = .54
    edge(P, 1, 2, label: $mu_(1, 2)$, side: "above", sloped: true)
    edge(P, 1, 4, label: $mu_(1, 3)$, side: "above", sloped: true)
    edge(P, 3, 2, label: $mu_(2, 4)$, side: "above", sloped: true)
    edge(P, 3, 4, label: $mu_(3, 4)$, side: "above", sloped: true)
    edge(P, 2, 4, label: $mu_(2, 3)$, side: "right")
    for (name, c) in P {
      cetz.draw.circle(c, radius: r, fill: class-fill, stroke: 0.4pt)
    }
    queue-in-node(P.at("1"), 0, 2)
    queue-in-node(P.at("2"), -90, 0)
    queue-in-node(P.at("3"), 180, 6)
    queue-in-node(P.at("4"), 90, 4)
    let arrival(c, (ux, uy), label, side) = {
      let at(d) = (c.at(0) + d * ux, c.at(1) + d * uy)
      cetz.draw.line(at(1.2), at(r), stroke: 0.4pt, mark: (end: "straight", length: .12, width: .16, stroke: 0.4pt))
      cetz.draw.content(at((1.2 + r) / 2), label,
        anchor: if side == "right" { "west" } else { "south" }, padding: .1)
    }
    arrival(P.at("2"), (0, 1), $lambda_2$, "right")
    arrival(P.at("4"), (0, -1), $lambda_3$, "right")
    arrival(P.at("1"), (-1, 0), $lambda_1$, "above")
    arrival(P.at("3"), (1, 0), $lambda_4$, "above")
  }),
  caption: [Illustration of a matching model $(G, lambda, Phi)$ on the diamond graph.],
) <fig:illustration>

== Scope and positioning. <sec:motivation>

A central challenge in matching models is to understand their long-run performance and control. A first question is whether the model is _stabilizable_, that is, whether some policy keeps the queue lengths under control over time. The answer determines which tools apply. When the model is stabilizable, one can study and optimize its long-run behavior (the matching rates and delays achieved by stable policies) via the conservation equation, which formalizes the idea that inputs and outputs must balance. Otherwise, long-run matching rates may still exist, but they need not satisfy the conservation equation, and the literature often turns to alternative formulations, such as a finite-time horizon, agents with finite patience, or paired arrivals in bipartite graphs.
Stability, delay, and matching rates are the criteria we use to compare the long-run performance of matching policies, and they are of direct practical relevance in applications such as organ exchange and online marketplaces. Stability may also be imposed as a constraint in its own right, for instance for fairness;
that role is related to, but distinct from, its role in our analysis.

Many studies adopt an optimization viewpoint, where each match of type $k in E$ gets a reward $r_k$, and the objective is to find a policy~$Phi$ that maximizes the long-run reward rate $sum_(k in E) r_k mu_k$.
This paradigm has clear practical appeal: for instance, in organ exchange programs, rewards capture metrics such as quality of life and survival rates after transplant~@B21.
Yet, natural reward-maximizing policies such as greedy priority-based schemes can jeopardize stability, as noted by @MM16[Section~5]. Moreover, there is no guarantee that the ordering of the resulting matching rates is consistent with the edge priorities.

These issues gain further complexity when a network of matching models is considered. For example, the matching rates~$mu$ from a stable first-level model $(G, lambda, Phi)$ can be the (non-Poisson) arrival rates in a second-level model with a compatibility graph $G' = (E, E')$ (the nodes of the second-level model are the edges of $G$). Then, controlling the output matching rates~$mu$ of the first-level model may be critical, if only to ensure stability of the second-level model.

These problems have been studied with perspectives from queueing theory and linear optimization, often on the same models and with the same objectives, such as maximizing reward or minimizing regret against an optimal solution.
Both perspectives benefit from knowing whether the model is stabilizable and which matching rates stable policies can achieve; this matters most in delay-sensitive applications, since stability ensures finite delays.
Consequently, our central object is the polytope of achievable matching rates, as defined by the conservation equation and the non-negativity constraints.
This _polytope perspective_ also organizes the optimization question, as maximizing a reward over stable policies amounts to selecting a vertex of this polytope. Optimization thus appears in our study both as a motivation and as an application of the structural results, rather than as its main goal.

== Contributions.

This paper provides a unified framework that determines whether a matching problem is stabilizable and, for stabilizable problems, characterizes the whole set of matching rates achievable under stability; the optimization and control results are then built on top of this characterization.
The foundation of our approach is the conservation equation:
any stable policy must satisfy $A mu = lambda$, where $A$ is the incidence matrix of the compatibility graph $G$.
The properties of the linear mapping $mu |-> A mu$, particularly injectivity and surjectivity, are shown to be fundamentally linked to the behavior of matching models. We also establish precise connections between these linear-algebraic properties and the structure of the underlying graph (#cref(<def:surjective>, <def:injective>, <def:bijective>, <def:only>, <prop:dimensions>)). With some abuse of language, we say that a graph has a property, such as bijectivity, injectivity, or surjectivity, if the associated linear map does; for example, $G$ is said to be bijective if $mu |-> A mu$ is bijective.
Building on these concepts, our main contributions are as follows.

First, we connect stability and the conservation equation: There exists a policy $Phi$ such that the matching model $(G, lambda, Phi)$ is stable if and only if the graph $G$ is surjective (@prop:stability-region-nonempty) and the conservation equation has a solution with positive coordinates (@prop:stability-region-form).
While equivalent results exist, our formulation provides a direct, intuitive method to verify stabilizability, in polynomial time with respect to the number of classes and edges.

Second, we describe the solutions to the conservation equation, that is, the affine set $La$ of vectors $mu in RR^m$ such that $A mu = lambda$ (see~@eq:Pi-def in @subsec:all-solutions). When $G$ is bijective, we provide a closed-form expression of the unique solution (@prop:unicyclic). When $G$ is surjective-only, we give a parametric expression for $La$ (#cref(<prop:affine-space>, <def:edge-kernel-basis>)) and characterize the polytope $Lann$ of non-negative solutions. We show that the vertices of $Lann$, i.e., its extreme points, correspond to injective solutions in the sense that the subgraph restricted to their support is injective (@prop:vertex). Moreover, we show that the vertices are bijective with probability $1$ when the vector $lambda$ is sampled randomly from a reasonable distribution (@prop:all-is-bijective).

Third, we apply these results to the linear optimization of $mu$, which for a stable policy amounts to achieving a vertex of $Lann$ (#cref(<prop:vertices-optimal>, <prop:reward-is-vertex>)).
If the target vertex is bijective, we propose an explicit optimal policy that attains it (@coro:achievable).
In contrast, when the vertex is injective-only, a strong trade-off emerges between regret with respect to the optimal solution and delay (@prop:lower_bound). Motivated by this case, we introduce a sequence of policies that provably achieve arbitrarily small regret, at the cost of increasing delay (@prop:converging_to_vertex).
For a bijective vertex, this recovers in steady state the reward-optimal match-the-longest policy of @KAG23; our new contribution is the injective-only case, where we extend the explicit queue-length guarantees of @KAG23 to vertices that their policy cannot stabilize, complementing the policy of @NS19, which reaches such vertices but offers no queue-length control.

At a high level, all the optimizing policies we consider share a common recipe: start from a simple base policy designed for stability, and then adapt its parameters to be "vertex-aware". While this insight may appear straightforward, it is highly effective in practice, especially for numerical evaluation. Building on this, we developed a modular simulation engine that enables easy integration of existing policies, their modification, and the creation of new heuristics. This flexible framework has been instrumental in validating our theoretical results through extensive simulations, where our policies are systematically compared against state-of-the-art alternatives.

We then apply our framework (@sec:applications): we benchmark our policies against the state of the art, and we show that no _greedy_ policy can reach a vertex of $Lann$ (#cref(<prop:greedypositive>, <coro:greedypositive>)), quantifying on worked examples how far greedy policies fall short of the achievable region (#cref(<prop:greedy-complete>, <prop:greedy-diamond>, <prop:greedy-fish>)).

Finally, we extend the framework in two directions (@sec:extensions). A convexity argument shows that _any_ target rate in the interior of $Lann$, not only reward-optimal vertices, can be achieved by a stable policy (@prop:convexity), which allows non-linear reward functions to be optimized. We also outline the extension of our framework to _hypergraphs_, that is, multi-way matching with the option to discard under-demanded items; in particular, the stabilizability characterization carries over in its support form, as established in a separate paper @M26.

Note that this paper builds upon the original results reported in~@BCM21 as a preprint. The overlapping content reflects the continuity and development of our research, with the current manuscript providing a more comprehensive and peer-reviewed presentation.

== State of the art. <sec:state-of-the-art>

We now review the relevant work
related to (static or dynamic) matching problems.

#paragraph[Non-bipartite or general stochastic matching.]
Our work is part of a broader research effort
on the stochastic matching model
that was briefly discussed earlier
and will be described in detail
in @subsec:model, see
@BMM21 @BMMR20 @CDFB20 @C22 @JMRS20 @MM16 @MBM21.
Among these works, the following are particularly relevant
because they are directly related to our results on stability.
The paper of~@MM16 is the earliest work
on this matching model.
It derives necessary and sufficient
stability conditions that
are instrumental in several of our results,
in particular #cref(<prop:stability-region-nonempty>, <prop:stability-region-form>).
This work also proves that the #gls("ml") policy
is maximally stable (in the sense that it always leads to stability whenever the matching problem $(G, lambda)$ is stabilizable), a result
that is also applied
in @prop:stability-region-form.
@C22 and @MBM21 focus
on the #gls("fcfm") policy.
In particular, @MBM21 prove
that the #gls("fcfm") policy
is maximally stable,
and~@C22 provides
a new sufficient stability condition
we prove to be also necessary
in @prop:stability-region-form.

The recent work of~@BMM21
is perhaps the closest to ours,
so we provide a detailed discussion
to highlight the relation with our paper.
The first statement
of @BMM21[Theorem~1]
coincides with the equivalence of
statements~#nref(<cond:stability-region-form-2>)
and~#nref(<cond:stability-region-form-3>)
in @prop:stability-region-form.
Our proof is significantly shorter
because it relies more heavily
on existing results.
Our observation
in @sec:unicyclic
that the conservation equation has a unique solution
if and only if the graph is bijective
(and not surjective-only)
summarizes @BMM21[Theorem~3].
Some formulas derived in
@BMM21[Section~9]
are special cases of
the formulas derived in @prop:unicyclic.
The non-bipartite matching model in~@BMM21
is slightly more general
because it considers graphs with self-loops,
that is, an edge can have identical endpoints,
and this paper also considers the bipartite model
that will be discussed below.
However, @BMM21 do not adopt the polytope approach
that allows us to derive the necessary _and sufficient_ conditions of #cref(<sec:unicyclic>, <sec:general>, <sec:non-unicyclic>).
Furthermore, although we decided to focus
on non-bipartite matching models to alleviate the discussion,
the general approach we develop in @sec:stability
equally applies to bipartite graphs
and can be used to derive results for bipartite matching models,
such as those studied in @BMM21.

Other variants of the model were studied recently.
In particular, @JMRS20 consider item abandonment, @BMMR20
consider graphs with self-loops, and @GW14, @NS19, @KAG24, @G24, @WXY23, and @RM21
allow matches not limited to two items by replacing the graph with a hypergraph,
which is also called multi-way matching in the literature.
The generalization of our work to multi-way matching will be discussed in @sec:hypergraphs.

#paragraph[Reward maximization.]
A series of papers on multi-way~@NS19 @WXY23 @KAG24 @G24 and two-way matching~@KAG23 focus on maximizing edge-weighted rewards, and are closely related to our optimization results in @sec:non-unicyclic. These works differ in how "greedy" their policies are: the longest-queue policies of @KAG23 @KAG24 are _truly greedy_, performing a match whenever a feasible one is available, whereas the policies of @G24 and @WXY23 are _greedily scheduled_, planning matches greedily while possibly leaving some feasible matches unperformed at a given instant. We postpone a detailed, framework-by-framework comparison to @sec:comp_to_lit, once our own results are in place.

#paragraph[Bipartite stochastic matching.]
Our _optimization_ results concern stabilizable graphs, which are necessarily non-bipartite in the model we consider;
the stabilizability characterization of @sec:stability, by contrast,
applies to all graphs and in fact identifies bipartite graphs as a prototypical non-stabilizable case.
There is also an extensive literature devoted specifically to the bipartite case.
A major complication there is that, with unrestricted arrivals,
the model is non-stabilizable, in the sense that the underlying Markov chain
is at best null-recurrent, or transient, but never positive recurrent.
Such non-stabilizable models are often studied instead over a finite time horizon.
To the best of our knowledge,
the first example in the literature
of a stochastic matching model with an infinite time horizon,
which predated the model we consider,
is the bipartite matching model
introduced in~@CKW09,
and later studied
by~@ABMW17 @AW12 @BGM13 @BM16 @CBD19 @CD21.
In this model, the compatibility graph is bipartite,
with two parts that correspond to supply and demand,
respectively.
Stabilizability is enforced by making a synchronization assumption:
time is slotted and, during each time slot,
one demand item _and_ one supply item arrive.
@AW12 and @BGM13 obtained results on stability
and @AW12 focused on matching rates;
these results are similar to those described above
regarding the literature on non-bipartite matching.
Another work in the literature has obtained
a stabilizable matching model by
allowing reneging or abandonment~@ADW21.
The polytope and conservation-equation tools we develop
are not specific to non-bipartite graphs
and apply to these bipartite models as well.

#paragraph[Static and fractional matching.]
The static matching problem,
in which the nodes of the graph
represent items (rather than classes),
has been extensively studied
in mathematics, computer science, and economics,
see~@LP09.
Although the questions raised
in static and dynamic matching are often different,
the conservation equation that we obtain
is reminiscent of several results on static matching.
For example,
finding a maximum-cardinality matching
in the graph~$G$
(that is, a maximum-cardinality set
of edges without common endpoints)
is equivalent to finding integers
$mu_k in {0, 1}$ for each edge~$k in E$
that maximize $sum_(k in E) mu_k$
while satisfying the conservation equation
with $lambda_i = 1$ for each $i in V$.
The relaxation of this integer linear program
leads to the so-called fractional matching problem,
which has been studied
in the literature, see @LP09[Section~7.2].
Therefore, the fractional matching polytope
defined by @LP09[Section~7.5]
is a special case of the convex polytope
that we consider in @sec:polypoly,
and our characterization of this convex polytope
is a natural generalization
of existing characterizations of the fractional polytope#footnote[The fractional matching polytope is actually defined using non-strict inequalities rather than equalities. However, one can verify that these two convex polytopes have the same non-zero vertices.].

== Companion package.

This paper is supported by the Python package _Stochastic Matching_ by @SM22, which provides an open-source implementation of all the concepts and results developed here, together with additional tools for experimentation. The package is freely available on #link("https://github.com/balouf/stochastic_matching")[GitHub] and #link("https://pypi.org/project/stochastic-matching/")[PyPI], and can be readily installed on any recent Python distribution#footnote[For instance, `pip install stochastic-matching` or `uv add stochastic-matching`.].

The package is designed to remain flexible for extensions. Its main features include:
- Support for both simple graphs and hypergraphs, created either manually or through a built-in graph library, making it possible to test theoretical results on arbitrary structures;
- Automated categorization of graphs $G$ (e.g., surjective, injective) and verification of the stabilizability of any instance $(G, lambda)$;
- Computation of the solution space $Pi$ and of the vertices of $Lann$, including the reward-optimal vertex;
- Visualization tools that produce graph-based representations of $Pi$, vertices, and policy matching rates;
- A scalable simulation framework for evaluating the long-term performance of arbitrary policies (up to $10^10$ time steps), together with a curated library of policy implementations that includes the approaches proposed in this paper and state-of-the-art baselines.

The package builds upon #link("https://scipy.org/")[SciPy] for linear algebra and optimization routines, #link("https://visjs.github.io/vis-network/docs/network/")[VisJS Network] for graph visualization, and #link("https://numba.readthedocs.io/en/stable/index.html")[Numba] for efficient simulation.

While the package is designed as a standalone tool that can serve a broader community working on stochastic matching and related problems, a #link("https://balouf.github.io/stochastic_matching/companion/index.html")[dedicated section of its documentation] accompanies this article by reproducing all the results presented here and presenting additional examples#footnote[#link("https://balouf.github.io/stochastic_matching/companion/index.html")]. We believe that this package constitutes a valuable contribution on its own, as it provides a foundation for future experimental and theoretical work.

== Outline.

The remainder of the paper is organized as follows.
*@subsec:model*
gives a formal definition of the model.
*@sec:stability*
introduces the conservation equation
and defines the notions of
surjectivity, injectivity, and bijectivity for a graph.
We use these definitions to formulate new necessary and sufficient stability conditions; in particular, we show that stability requires the compatibility graph to be surjective (that is, either bijective or surjective-only). It also treats the bijective case (*@sec:unicyclic*), for which we write the unique solution of the conservation equation in closed form.
*@sec:general* characterizes the solution set
of the conservation equation for surjective-only graphs.
*@sec:non-unicyclic* focuses on the linear optimization of the matching rates (that is, optimizing a linear combination of the matching rates) under a stable policy.
*@sec:applications* presents two applications: it evaluates the numerical performance of the policies through simulations, and it examines the limitations of greedy policies for rate optimization.
Lastly, in *@sec:extensions*, we consider two extensions of our framework: non-linear optimization and hypergraph matching.
