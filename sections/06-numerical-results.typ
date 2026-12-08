#import "../template.typ": *
#import "../notation.typ": *

== Practical performance. <sec:numerical-results>

Let $(G, lambda)$ be a stabilizable problem, $r in RR^m$ a vector of rewards, and $mu$ a vertex of $Lann$ that optimizes the average reward~$r^tr mu$. Let $E^star subset.neq E$ denote the edges of $G$ that support $mu$. In this section, we use simulations to quantitatively evaluate the performance of various policies in achieving~$mu$.
@sec:considered-policies introduces the policies under consideration, while @sec:methodology outlines the simulation methodology. #cref(<sec:simu-diamond-injective>, <sec:simu-diamond-bijective>) analyze the injective-only and bijective cases, respectively. Finally, @sec:simu-discussion presents a discussion of the results.

=== Considered policies. <sec:considered-policies>

For ease of display, we use $Phi$ to denote all matching policies, distinguishing them by a subscript indicating a specific policy (e.g., $epsilon.alt$ for the $epsilon.alt$-filtering, $beta$ for #gls("egpd")).
More specifically, we consider the following policies:

/ Filtering #gls("ml") policy\:: The #gls("ml") policy restricted to $E^star$, denoted by $mles$, is stable if and only if $mu$ is bijective (see @coro:achievable). In this case, it is optimal (i.e., incurs no regret), and its delay serves as a benchmark for other policies.
  In simulation plots (e.g., #cref(<fig:simu-dia-inj>, <fig:simu-dia-bij>)),
  $mles$ is represented by a vertical dotted line marking its delay.
/ $epsilon.alt$-filtering #gls("ml") policy\:: The $epsilon.alt$-filtering #gls("ml") policy with filter $E^star$, denoted by $mle$ for $epsilon.alt in (0, 1)$, is stable for any $epsilon.alt > 0$ and converges to $mu$ as $O(epsilon.alt)$, with bounded delay in $O(1 \/ epsilon.alt)$ (@prop:converging_to_vertex).
/ $k$-filtering #gls("ml") policy\:: The $k$-filtering #gls("ml") policy with filter $E^star$, denoted by $mlk$ for $k in NN$, applies the filter~$E^star$ depending on the state: it uses $mles$ if the length of the longest queue is less than~$k$; otherwise it applies the #gls("ml") policy without filter.
/ #gls("egpd") policy\:: The #acrfull("egpd") algorithm, introduced by @NS19 and denoted by $egpd$ for $beta in (0, +infinity)$, is a stable policy that does not require explicit knowledge of $lambda$ or $E^star$, but does take the reward vector~$r$ as input. It is based on the #acrfull("vqml") policy: matching decisions are driven by scores that combine the edge rewards with the lengths of virtual queues, the parameter~$beta$ weighting the queue lengths relative to the rewards. The smaller $beta$, the more reward-centric the policy (see @app:comp_to_lit for details).
/ #gls("egpd")+ policy\:: Denoted by $egpdp$ for $beta in (0, +infinity)$, #gls("egpd")+ is a variant of #gls("egpd") with rewards _adapted to $E^star$_. In other words, the #gls("egpd")+ policy is obtained by applying the #gls("egpd") policy with an alternative reward vector that is positive on each edge of~$E^star$ and negative on each edge of $E without E^star$.
/ #gls("crpd") policy\:: The #acrfull("crpd"), introduced by @WXY23, is a variant of #gls("egpd") where rewards are adapted to $E^star$ and the parameter $beta$ decreases over time. The #gls("crpd") policy that uses $beta(t) = 1 \/ t^alpha$ for $alpha > 0$ is denoted $crpd$. If $beta$ goes to $0$, the policy is unstable on injective-only vertices. If it decreases sufficiently fast, $crpd$ behaves like a filtering policy.

@tab:policies_simu summarizes the selected policies and their key features.

#figure(
  {
    let hl = table.hline.with(stroke: .4pt)
    let vl = table.vline.with(stroke: .4pt)
    align(left, block(table(
      columns: (auto, auto, auto, 1fr),
      align: left + horizon,
      stroke: none,
      inset: (x: 6pt, y: 3pt),
      vl(x: 0), vl(x: 1), vl(x: 2), vl(x: 3), vl(x: 4),
      hl(y: 0),
      [Policy], [Base], [Parameter], [Principle],
      hl(y: 1),
      [$mles$], table.cell(rowspan: 3)[ML], [N/A], [No matching outside $E^star$.],
      hl(y: 2, end: 1), hl(y: 2, start: 2),
      [$mle$], [$epsilon.alt$], [$mles$, matches outside $E^star$ allowed for a fraction of items.],
      hl(y: 3, end: 1), hl(y: 3, start: 2),
      [$mlk$], [$k$], [$mles$, matches outside $E^star$ allowed if the queue is large.],
      hl(y: 4),
      [$egpd$], table.cell(rowspan: 3)[VQML], table.cell(rowspan: 2)[$beta$], [Edge scores based on rewards and queue sizes.],
      hl(y: 5, end: 1), hl(y: 5, start: 3),
      [$egpdp$], [$egpd$, with rewards adapted to $E^star$ (positive on $E^star$, negative outside).],
      hl(y: 6, end: 1), hl(y: 6, start: 2),
      [$crpd$], [$alpha$], [$egpd$, with adapted rewards $r' = r - U A$ and vanishing queue size impact.],
      hl(y: 7),
    )))
  },
  caption: [Overview of the matching policies evaluated.],
) <tab:policies_simu>

#rem[
  We propose two new policies for numerical evaluation, $mlk$ and $egpdp$.

  The motivation for $mlk$ is our expectation that it outperforms $mle$ in practical scenarios. While $mle$ consistently allows a small fraction of items to be matched outside $E^star$, $mlk$ relaxes the constraint on allowed edges _only when necessary_, that is, when delay is significantly affected. We provide in @app:k-filtering elements to substantiate the conjecture that $mlk$ offers theoretical guarantees similar to those of $mle$.

  We also introduce $egpdp$, as it is a natural intermediate between $egpd$ and its variant $crpd$. Compared to $egpd$, the policy $crpd$ incorporates two additional features: adapted rewards and a decreasing $beta$ parameter. Of the two intermediate combinations, a decreasing $beta$ without reward adaptation usually makes the system unstable, so we discard it; $egpdp$ implements the other combination, with a simplified reward adaptation.
]

=== Methodology. <sec:methodology>

For measuring the performance criteria presented in @subsec:performance, we used the Python package _Stochastic Matching_ of @SM22. This package enables us to verify the stabilizability of a matching problem $(G, lambda)$, analyze the vertices of $Lann$, and measure the regret and delay of policies through simulations.

For policies with parameters, we selected the following ranges:
- $k in [1, 2^13]$ for $k$-filtering;
- $epsilon.alt in [10^(-3), 1]$ for $epsilon.alt$-filtering;
- $beta in [10^(-3), 10]$ for #gls("egpd") and #gls("egpd")+;
- $alpha in [0, 1]$ for #gls("crpd").

Unless stated otherwise, our evaluation protocol is as follows: after selecting $G$ and $lambda$, we choose a vertex $mu$ of $Lann$.
Next, we choose a reward vector~$r$ that is _adversarial_, in the sense that the edges with maximal reward in~$r$ are not necessarily those that appear in the support~$E^star$ of the target matching-rate vector~$mu$ (while still ensuring that $mu$ is the unique optimum for~$r$).
An example of adversarial reward already appeared in @ex:eps-filtering.
Adversarial rewards will show the advantage of support-aware policies (i.e., policies that take~$E^star$ as input). Indeed, note that only $egpd$ takes the reward vector~$r$ as an input; other policies are directly parametrized by $E^star$. This will show in particular the advantage of~$egpdp$ compared to~$egpd$.
Once parameters are fixed, all policies are evaluated by simulating $T = 10^10$ arrivals and measuring regret and delay.

We focus here on the diamond graph from @fig:illustration, but we conducted experiments on other graphs of various sizes (up to $100$ nodes) with qualitatively similar results. Some of them are available in @app:simu-additional-examples and in the package documentation#footnote[#link("https://balouf.github.io/stochastic_matching/companion/simulations.html#Vertices-of-simple-graphs")].

=== Approaching an injective-only vertex. <sec:simu-diamond-injective>

To begin, we consider degree-proportional arrival rates, i.e., $lambda = (2, 3, 3, 2)$. Our objective is to approach the injective-only vertex $mu = (2, 0, 1, 0, 2)$, which effectively disables edges ${1, 3}$ and ${2, 4}$. We select the adversarial reward vector $r = (1, 2.9, 1, -1, 1)$, assigning the highest reward to edge ${1, 3}$.
The results are presented in @fig:simu-dia-inj, with both axes in logarithmic scale.

#figure(
  include "../figures/diamond-injective.typ",
  caption: [$G$: diamond graph; $lambda = (2, 3, 3, 2)$; $mu = (2, 0, 1, 0, 2)$; $r = (1, 2.9, 1, -1, 1)$.],
) <fig:simu-dia-inj>

First, we emphasize that any simulation, regardless of length, provides only a finite-horizon estimate of a policy’s long-term behavior. In particular, it will always yield a finite delay, even for policies proven to be unstable here, like $mles$ and $crpd$ for $alpha > 0$. This explains why $crpd$, when converging to $mles$, appears to achieve zero regret with constant delay. In reality, the delay is unbounded and grows like $sqrt(T)$#footnote[#link("https://balouf.github.io/stochastic_matching/companion/simulations.html#Drift-of-optimal-solution-for-injective-only-vertices")].
Therefore, values observed in the far right portion of the figure must be interpreted with caution, as they reflect finite-horizon effects rather than the true long-term behavior.

With that in mind, one can observe that all policies clearly demonstrate the
($epsilon.alt$, $1 \/ epsilon.alt$)
trade-off between delay and regret, as predicted by @prop:converging_to_vertex.

Specifically, $mlk$ and $egpdp$ exhibit very similar performance, while $mle$ and $crpd$ perform slightly worse. Due to the adversarial reward vector, the performance of $egpd$ degrades by more than one order of magnitude, incurring more than ten times the regret of $mlk$ for the same target delay, or equivalently, requiring a delay ten times longer to achieve the same regret.

=== Approaching a bijective vertex. <sec:simu-diamond-bijective>

Still focusing on the diamond graph, we now set $lambda = (4, 4, 4, 2)$ and examine the vertex $mu = (1, 3, 1, 2, 0)$, which disables edge ${3, 4}$. We select the adversarial reward vector $r = (-1, 1, 1, 1, 2.9)$, assigning the highest reward to edge ${3, 4}$ and a negative reward to the positive edge ${1, 2}$.

Since $mu$ is bijective, we know from @coro:achievable that $mles$ is optimal in terms of regret. However, it is interesting to assess how vertex-approaching policies perform in this case. The results are presented in @fig:simu-dia-bij. The $x$-axis is in logarithmic scale.

#figure(
  include "../figures/diamond-bijective.typ",
  caption: [$G$: diamond graph; $lambda = (4, 4, 4, 2)$; $mu = (1, 3, 1, 2, 0)$; $r = (-1, 1, 1, 1, 2.9)$.],
) <fig:simu-dia-bij>

All policies continue to exhibit a trade-off between regret and delay. Except for $egpd$, they all achieve delays lower than that of $mles$ at the cost of a positive regret.

Specifically, $mle$ and $mlk$ perform very similarly and converge precisely to $mles$, as predicted by their design. $crpd$ and $egpdp$ outperform the others; notably, they achieve zero regret with delays lower than $mles$. We interpret this as resulting from their base policy, #gls("vqml"), which may perform better than $mles$'s base policy #gls("ml") in the model where edge ${3, 4}$ is removed.

As before, $egpd$ performs poorly due to the adversarial reward vector. While its regret can approach zero arbitrarily closely, as predicted by theory, this comes at the cost of a large delay that appears to grow asymptotically like $1 \/ beta$, effectively unbounded.

=== Discussion. <sec:simu-discussion>

The observations made in #cref(<sec:simu-diamond-injective>, <sec:simu-diamond-bijective>) are not specific to the diamond graph.
Other examples studied in @app:simu-additional-examples
show qualitatively similar behavior.
Our main conclusion is that no single policy consistently outperforms all others across all scenarios. Nevertheless, some patterns emerge:
- Pure filtering should be avoided if the vertex is injective-only. For bijective vertices, if minimizing regret is the absolute priority, pure filtering is a natural choice; otherwise, more flexible policies may perform better.
- $epsilon.alt$-filtering #gls("ml") is a robust vertex-approaching method effective on both injective-only and bijective vertices. It offers theoretical guarantees but can often be outperformed numerically by state-dependent policies.
- #gls("egpd") does not require knowledge of the vertex $mu$ corresponding to the arrival rate and reward vectors. However, it performs poorly when the reward vector is misaligned with the support $E^star$ of $mu$.
- #gls("egpd")+ addresses the drawbacks of #gls("egpd") by aligning the rewards with $E^star$. Note that this requires knowledge or estimation of the arrival rate $lambda$.
- Although theoretical guarantees for $k$-filtering #gls("ml") remain conjectural, simulations suggest it strikes a favorable balance between performance and robustness. Alongside #gls("egpd")+, it is our recommended policy when arrival rates are known or can be reliably estimated.
- #gls("crpd") delivers good performance and theoretical guarantees; however, when compared with #gls("egpd")+, the practical benefit of introducing a time-decreasing parameter remains unclear in many scenarios#footnote[Counter-examples exist, cf. #link("https://balouf.github.io/stochastic_matching/companion/simulations.html#Larger-graphs")].
