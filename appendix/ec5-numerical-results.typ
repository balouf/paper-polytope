#import "../template.typ": *
#import "../notation.typ": *

= Supplementary material of #fullref(<sec:numerical-results>). <app:numerical-results>

== $k$-filtering policies -- #fullref(<sec:considered-policies>). <app:k-filtering>

We conjecture that $k$-filtering policies, introduced in @sec:considered-policies, yield a sequence of matching-rate vectors that are arbitrarily close to a vertex of the polytope~$Lann$, even if this vertex is injective-only.
This conjecture is supported by numerical results shown in #cref(<sec:numerical-results>, <sec:extensions>).

#conj[
  Consider a vertex~$mu$ of $Lann$ and let $G^star = (V, E^star)$ denote its support graph. For each $k in NN$, consider the following semi-filtering policy, denoted by $Phi_k (mu)$:
  - If the size of the longest queue is less than~$k$, apply the filtering #gls("ml") policy adapted to~$G$ with filter $E^star$;
  - Otherwise, apply the greedy #gls("ml") policy adapted to~$G$.
  $Phi_k (mu)$ is stable for each $k in NN$
  and $lim_(k -> infinity) mu(Phi_k (mu)) = mu$.
] <prop:converging-semigreedy>

_What is proved, and what remains open._ We separate the
claim into a proved part and a single, clearly delimited residual. The stability
of $Phi_k (mu)$ is proved unconditionally (@prop:kfilt-stable). For the
convergence we give a proved reduction (#cref(<lem:kfilt-walk>, <lem:kfilt-flat>, <prop:kfilt-reduction>))
of the statement to one drift estimate (@conj:kfilt-drift), which we do not
prove in general but support by exact computation; this is why
@prop:converging-semigreedy is stated as a conjecture rather than a
proposition. The idea is to take a policy that achieves the target rate~$mu$ but
may be unstable, and stabilize it by reverting to greedy #gls("ml") on~$G$ when
queues grow: if the threshold is large, few matches occur under the greedy
fallback, so the realized rate stays close to~$mu$.

We treat the case where $G^star$ is a tree (a connected injective-only support),
with bipartite parts $V_+, V_-$; the multi-component case is discussed in
@rem:kfilt-multi. It is convenient to analyze the following variant of
$Phi_k (mu)$, driven by the signed part-imbalance
#nonum($ W thick = thick Q_+ - Q_- thick = thick sum_(i in V_+) Q_i - sum_(i in V_-) Q_i . $)
The _$W$-variant_ $Phi_k^W (mu)$ applies the filtering #gls("ml") policy with
filter $E^star$ while $|W| < k$, and the greedy #gls("ml") policy on~$G$ while
$|W| >= k$. It differs from $Phi_k (mu)$ only in the switch trigger (the
imbalance~$W$ rather than the longest queue); the two are numerically
interchangeable (@rem:kfilt-variant), and the imbalance trigger is what
makes the analysis exact.

#prop(name: [Stability])[
For every $k in NN$, both $Phi_k (mu)$ and its $W$-variant $Phi_k^W (mu)$ are
stable.
] <prop:kfilt-stable>
#proof[
For $Phi_k (mu)$, the set ${max_i Q_i < k}$ is finite, and outside it the policy
coincides with greedy #gls("ml") on~$G$, which is stable because $(G, lambda)$ is
stabilizable (maximal stability, @MM16 @MBM21); a finite modification of
the transition kernel preserves positive recurrence
(@B99[Ch.~5]). For $Phi_k^W (mu)$ the region ${|W| < k}$ is infinite, so
we use the quadratic Lyapunov function $V(Q) = 1/2 sum_i Q_i^2$. At any state
$Q$, the drift $cal(L) V(Q)$ equals the #gls("ml")/MaxWeight drift for the graph
active at~$Q$ ($G$ if $|W| >= k$, else $G^star$), which, by the strict
independent-set inequalities of stabilizability
(@prop:stability-region-form#nref(<cond:stability-region-form-2>)), is bounded
above by $-c sum_i Q_i + b$ for constants $c, b > 0$ whenever the relevant independent
sets are strictly slack. In the greedy region this holds for every independent set
of~$G$. In the filtering region the support is an independent set of the
tree~$G^star$; if $sum_i Q_i >= k$ it must meet both parts (a support inside a
single part has $sum_i Q_i = |W| < k$), and every proper sub-part of a colour class is
strictly slack, since the only tight independent sets of a bipartite tree with a
strictly positive conservation solution are $V_+$ and $V_-$ themselves. Hence
$cal(L) V <= -1$ outside a finite set, and positive recurrence follows
(@B99[Ch.~5]).
]

We turn to convergence, i.e. $lim_(k -> infinity) mu(Phi_k^W (mu)) = mu$. Consider
the queue vector~$Q$ in stationary regime under $Phi_k^W (mu)$, and let
$p_w = PP(W = w)$, $w in ZZ$ (the dependence on~$k$ is left implicit).

#lem(name: [The imbalance is an unbiased walk])[
While $|W| < k$, each arrival changes~$W$ by exactly $+1$ (a $V_+$-arrival) or
$-1$ (a $V_-$-arrival), whatever the rest of the state. Its up- and down-rates
are both equal to $lambda(V_+) = lambda(V_-)$.
] <lem:kfilt-walk>
#proof[
While $|W| < k$ the policy is filtering #gls("ml") on the bipartite graph~$G^star$.
An arriving class-$i$ item with $i in V_+$ is either queued, raising $Q_+$ by~$1$,
or matched along an edge of $E^star$, which lowers $Q_-$ by~$1$ (every edge of
$E^star$ joins the two parts); in both cases $W$ increases by~$1$. Symmetrically
a $V_-$-arrival lowers~$W$ by~$1$. The rates are the part arrival rates, which are
equal (see #cref(<eq:image>)).
]

#lem(name: [The interior law of the imbalance is flat])[
$p_w$ is constant for $w in {-(k - 1), dots, k - 1}$.
] <lem:kfilt-flat>
#proof[
Fix $w$ with $-(k - 1) <= w <= k - 2$, so that both $w$ and $w + 1$ lie in $(-k, k)$ and
every state with $W in {w, w + 1}$ is in filtering mode. By @lem:kfilt-walk
the only crossings of the cut ${W <= w} divides {W >= w + 1}$ are single arrivals
changing~$W$ by~$plus.minus 1$, at the common rate $beta : = lambda(V_+) = lambda(V_-)$ in
each direction. In stationary regime the up- and down-flows across the cut are
equal, so $beta p_w = beta p_(w + 1)$. Hence $p_w$ is constant on
${-(k - 1), dots, k - 1}$.
]

#prop(name: [Convergence, given the tail estimate])[
If $PP(|W| >= k) = O(1\/k)$, then
$||mu(Phi_k^W (mu)) - mu||_1 = O(1\/k)$; in particular
$lim_(k -> infinity) mu(Phi_k^W (mu)) = mu$.
] <prop:kfilt-reduction>
#proof[
A match along an edge $e in.not E^star$ can occur only in greedy mode, i.e. when
$|W| >= k$, since filtering #gls("ml") never uses edges outside $E^star$; each
match consumes at most one arrival, so the rate of such matches is at most
$(sum_i lambda_i) thin PP(|W| >= k) = O(1\/k)$. Thus $mu(Phi_k^W (mu))$ agrees
with a vector supported on $E^star$ up to an $O(1\/k)$ error, while the
conservation equation @eq:system holds under any stable policy. Since
$G^star$ is injective-only, the restriction of the incidence matrix to $E^star$
is injective, so the conservation equation has a unique solution supported on
$E^star$, namely~$mu$; therefore $mu(Phi_k^W (mu)) = mu + O(1\/k)$.
]

The following identity localizes the one remaining step.

#lem(name: [Drift of the imbalance under greedy #gls("ml")])[
In greedy mode, write $h = bold(1)_(V_+) - bold(1)_(V_-)$ (so $W = chevron.l h, Q chevron.r$),
and let $r_+ (Q)$ and $r_- (Q)$ be the total rates of matches along edges internal
to $V_+$ and to $V_-$, respectively. Then
#nonum($ bb(E)[Delta W divides Q] thick = thick -2 thin r_+ (Q) + 2 thin r_- (Q), $)
and each of $V_+, V_-$ contains an internal $G$-edge, so both rates may be
positive.
] <lem:kfilt-driftid>
#proof[
Every event is one arrival: a queued class-$j$ arrival changes $W$ by $h_j$, and a
matched one, to partner $m(j)$, by $-h_(m(j))$. Summing $lambda_j$ times these and
using $chevron.l h, lambda chevron.r = lambda(V_+) - lambda(V_-) = 0$ to cancel the
queueing terms gives $bb(E)[Delta W divides Q] = -sum_(j " matched") lambda_j
(h_j + h_(m(j)))$. As $m(j)$ is a $G$-neighbour of~$j$, the factor $h_j + h_(m(j))$
is $+2$ on an internal-$V_+$ match, $-2$ on an internal-$V_-$ match, and $0$ on a
cross match, which is the identity. For the last claim, if $V_+$ were independent
in~$G$ then, the support tree being spanning, $V(V_+) = V_-$, so
@prop:stability-region-form#nref(<cond:stability-region-form-2>) would force
$lambda(V_+) < lambda(V_-) = lambda(V_+)$; symmetrically for $V_-$.
]

It remains to establish the tail estimate. This is the one step we do not prove in
general.

#conj(name: [Tail of the imbalance])[
There is $macron(T) < infinity$, independent of~$k$, such that the mean time spent in the
greedy region between an up-crossing of $plus.minus k$ and the return of $|W|$ to $k - 1$ is
at most~$macron(T)$. Equivalently, it suffices that greedy #gls("ml") exert a uniform
inward drift on~$W$ for all large~$|W|$.
] <conj:kfilt-drift>

Granting @conj:kfilt-drift, the tail is $O(1\/k)$: greedy mode is
entered only by up-crossings at $plus.minus(k - 1)$, at rate $beta(p_(k - 1) + p_(-(k - 1)))$,
so by renewal--reward $PP(|W| >= k) <= beta(p_(k - 1) + p_(-(k - 1))) thin macron(T)$;
@lem:kfilt-flat gives $p_(k - 1) = p_(-(k - 1)) = p_0$ and $(2k - 1) p_0 <= 1$, whence
$PP(|W| >= k) <= 2 beta macron(T)\/(2k - 1) = O(1\/k)$. Combined with
@prop:kfilt-reduction, this proves the convergence.

@lem:kfilt-driftid pins down what the residual requires. When $W$ is large
the loaded part is~$V_+$ and $V_-$ is light, so $r_- (Q)$ is small; the imbalance
then drains precisely when greedy #gls("ml") performs internal-$V_+$ matches at a
rate bounded away from~$0$. This is _not_ a pointwise drift condition: $r_- (Q)$
can be positive (@lem:kfilt-driftid guarantees an internal $V_-$-edge), and
the drift even vanishes at states whose $V_+$ mass sits on a single class with no
internal edge. It holds only on average, once the load spreads onto the internal
$V_+$-edge of @lem:kfilt-driftid. @conj:kfilt-drift is thus a
fluid-model statement: that greedy #gls("ml") activates an internal $V_+$-edge in
bounded time from any large-$W$ configuration. The mechanism is that match-the-longest
keeps the loaded part balanced: since the set of non-empty classes is always an
independent set of the active graph, at an up-crossing the light part obeys
$Q(V_-) <= |V_-| dot.op (max_(V_-) Q - min_(V_-) Q)$, so the residual is really a
tightness statement on the within-part spreads (of both parts) at the switching
law, and from a balanced, heavy entry one expects the internal $V_+$-edge to
activate and the excursion to stay short; what remains open is that entries are
balanced with high probability. On the
diamond @conj:kfilt-drift is exact, $PP(|W| >= k) = 1/(2k) + O(2^(-k))$
(truncated stationary chain), so the excursions are geometrically rare; and the
$O(1\/k)$ rate persists in exact computation even when a $V_+$ class has no internal
edge (a pendant-augmented diamond).

#rem(name: [The two triggers coincide numerically])[
The policy $Phi_k (mu)$ used in our simulations switches on the longest queue,
whereas the analysis above uses the imbalance trigger of $Phi_k^W (mu)$. Exact
computation on the diamond gives $||mu(Phi_k) - mu||_1 = Theta(1\/k)$ for both
triggers, with the same accuracy--backlog trade-off. The link is a shape relation
between the longest queue~$L$ and the imbalance ($L approx |W|\/2$ per part), which
one must _conjecture_ to analyze the longest-queue trigger directly, and
which the imbalance trigger removes: this is the advantage of $W$.
] <rem:kfilt-variant>

#rem(name: [Several components])[
If $G^star$ has several connected components, each is a tree or a unicyclic graph with an odd cycle (@def:injective). Unicyclic components are stabilizable on their own and need no trigger; each tree component~$r$ has its own imbalance $W^((r)) = Q(V_+^((r))) - Q(V_-^((r)))$, and $Phi_k^W$ switches when $max_r |W^((r))| >= k$. @lem:kfilt-walk carries over to each tree component, @prop:kfilt-stable carries over (filtering #gls("ml") is stable on each unicyclic component),
and @prop:kfilt-reduction is unchanged. However
@lem:kfilt-flat fails: a greedy episode triggered by one component drains
the imbalances of the others, so the per-component laws are peaked at~$0$ rather
than flat, and the $O(1\/k)$ tail then rests on a stronger drift estimate that also
controls these cross-component effects. Exact computation on a two-component
instance (two triangles joined by an edge) confirms both the stability and the
$O(1\/k)$ convergence.
] <rem:kfilt-multi>

== Additional examples. <app:simu-additional-examples>

@sec:numerical-results evaluated the performance of matching policies on the diamond graph. We present here simulations on other graphs. For additional details, please refer to #link("https://balouf.github.io/stochastic_matching/companion/simulations.html#Vertices-of-simple-graphs")

=== Codomino graph.

We first consider the matching problem depicted in @fig:codomino-multiple, with the goal of approaching the injective-only vertex shown in @fig:y3. This vertex disables 5 out of 8 edges: ${1, 2}$, ${2, 6}$, ${3, 4}$, ${3, 5}$, and ${5, 6}$. The results are presented in
@perf-cod-inj.

As observed in @sec:simu-diamond-injective, the best performance is achieved by $egpdp$ and $mlk$, while the performance of $egpd$ significantly deteriorates under adversarial rewards.
#figure(
  include "../figures/codomino-injective.typ",
  caption: [Matching problem from @fig:codomino-multiple. Targeting the injective-only vertex from @fig:y3.],
) <perf-cod-inj>

Still focusing on the codomino graph, we now consider the matching problem from @fig:codomino-simple. Our objective is to approach the bijective vertex illustrated in @fig:ys2, which disables the edges ${2, 3}$ and ${4, 5}$. The results are presented in @perf-cod-bij, with a dotted line representing the delay of $mles$, which is reward-optimal and stable for bijective vertices.

As seen in @sec:simu-diamond-bijective, most policies converge to delays at or below that of $mles$, with the notable exception of $egpd$.
#figure(
  include "../figures/codomino-bijective.typ",
  caption: [Matching problem from @fig:codomino-simple. Targeting the bijective vertex from @fig:ys2.],
) <perf-cod-bij>

=== Larger graph.

To observe the performance of our methods on a larger graph, we generated a simple Erdös-Rényi graph with $n = 100$ nodes and an edge probability of $20\/(n - 1)$, resulting in
$m = 1006$ edges. The edge rewards were drawn uniformly and independently.

We aimed to study both an injective-only vertex and a bijective vertex. On graphs of this size, computing the exhaustive list of vertices is unrealistic, but once the reward and arrival-rate vectors are given, calculating the corresponding optimal vertex is straightforward.

To obtain an injective-only vertex, we used degree-proportional arrival rates, following the discussion in @sec:all-is-bijective. This ensured the problem was stabilizable and, in this case, resulted in an optimal vertex with 97 positive edges (injective-only). For the bijective vertex, we added a noisy perturbation to the degree-proportional arrival rates, yielding a bijective vertex, as hinted by @prop:all-is-bijective.

The performance results for both cases are presented in @perf:large. A key observation is that $crpd$ performs significantly better in this scenario compared to what was observed on smaller graphs with lower-dimensional $Lann$.

#subfig(
  columns: 2,
  figure(include "../figures/er-injective.typ",
    caption: [Injective-only vertex (degree-proportional arrivals).]),
  figure(include "../figures/er-bijective.typ",
    caption: [Bijective vertex (perturbed degree-proportional arrivals).]),
  caption: [Reaching a vertex on a larger graph ($n = 100, m = 1006$).],
  label: <perf:large>,
)
