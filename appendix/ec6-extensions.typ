#import "../template.typ": *
#import "../notation.typ": *
#import "../graphs.typ": *

#let aligned-eq(lbl, body) = {
  [#math.equation(block: true, body.body)<equate:revoke>]
  [#metadata((kind: "eq-parent", text: none))#lbl]
}

#let angled(x) = $chevron.l #x chevron.r$

#let fish-policy(e13, e23, e34, e56) = graph({
  let s = .8
  let P = place-nodes(((2, 1, -90), (3, 2, 30), (4, 3, 30), (5, 4, -30), (6, 3, -30)), d: 2, scale: s)
  nodes(P)
  for (a, b, rank) in ((1, 2, none), (1, 3, e13), (2, 3, e23), (3, 4, e34), (4, 5, none), (5, 6, e56), (3, 6, none)) {
    edge(P, a, b)
    if rank != none {
      let (pa, pb) = (P.at(str(a)), P.at(str(b)))
      cetz.draw.content(((pa.at(0) + pb.at(0)) / 2, (pa.at(1) + pb.at(1)) / 2),
        box(fill: white, inset: 0.04cm, rank))
    }
  }
  spacer((P.at("1").at(0) - 2 * s, P.at("1").at(1)))
  spacer((P.at("5").at(0) + 2 * s, P.at("5").at(1)))
})

= Supplementary material of #fullref(<subsec:greedy>) and #fullref(<sec:extensions>). <app:extensions>

== Convexity proofs for $Lapol$ and $Lagre$ (#cref(<prop:convexity>, <prop:greedypositive>)). <app:convexity-proof>

We consider the extended definition of matching policies, as discussed in @app:extended-definition.
Consider a stabilizable matching problem $(G, lambda)$ and let $La_Pol$ (resp. $La_Gre$) denote the set of vectors of matching rates achievable by stable policies (resp. by stable greedy policies) adapted to the compatibility graph~$G$.

*Convexity of* $La_Pol$*.*
Consider two (extended) policies~$Phi_1$ and~$Phi_2$
that stabilize the matching problem~$(G, lambda)$.
The state-space, queue-size function, and empty state of $Phi_1$ (resp. $Phi_2$)
are denoted by~$cS_1$, $| dot.op |_1$, and $nothing_1$
(resp. $cS_2$, $| dot.op |_2$, and $nothing_2$).
Given $0 < beta < 1$,
our goal is to build a matching policy~$Phi_beta$
that also stabilizes the matching problem~$(G, lambda)$ and
satisfies $mu(Phi_beta) = beta mu(Phi_1) + (1 - beta) mu(Phi_2)$.

Intuitively, the policy~$Phi_beta$ will
consistently follow the decisions of either $Phi_1$ or $Phi_2$
as long as the system is non-empty,
and switch between these two policies
each time the system becomes empty (therefore, at renewal times).
The probability of selecting each policy after visiting the empty state will be set to achieve the desired matching-rate vector in the long run.
More formally, the policy~$Phi_beta$ will have the following characteristics:
- State space
  $cS_beta = (cS_1 times {nothing_2}) union ({nothing_1} times cS_2)$.
- Queue-size function $| dot.op |_beta$ defined by
  $|(s_1, s_2)|_beta = |s_1|_1 + |s_2|_2$
  for each $(s_1, s_2) in cS_beta$.
- Empty state: $nothing_beta = (nothing_1, nothing_2)$.
For some $0 < gamma_beta < 1$ that will be specified later,
the matching policy~$Phi_beta$ is defined as follows:
#nonum($
  Phi_beta ((nothing_1, nothing_2), i, j, (s_1, nothing_2))
  &= gamma_beta Phi_1 (nothing_1, i, j, s_1), quad
  && s_1 in cS_1, quad i in V, quad j in V union {bot}, \
  Phi_beta ((nothing_1, nothing_2), i, j, (nothing_1, s_2))
  &= (1 - gamma_beta) Phi_2 (nothing_2, i, j, s_2), quad
  && s_2 in cS_2, quad i in V, quad j in V union {bot}, \
  Phi_beta ((s_1, nothing_2), i, j, (s'_1, nothing_2))
  &= Phi_1 (s_1, i, j, s'_1), quad
  && s_1 in cS_1 without {nothing_1}, quad s'_1 in cS_1, \
  Phi_beta ((nothing_1, s_2), i, j, (nothing_1, s'_2))
  &= Phi_2 (s_2, i, j, s'_2), quad
  && s_2 in cS_2 without {nothing_2}, quad s'_2 in cS_2.
$)
The first two equations say that, when the system is empty,
we next apply $Phi_1$ with probability $gamma_beta$ and $Phi_2$ with probability $1 - gamma_beta$.
The third (resp. fourth) equation says that,
once we start applying policy~$Phi_1$ (resp. $Phi_2$),
we keep applying this policy until we re-visit the empty state.

The stability of the policies~$Phi_1$ and $Phi_2$
implies that of the policy~$Phi_beta$.
According to the elementary renewal theorem for renewal reward processes,
the vector giving the long-run average matching rates under the policy~$Phi_beta$ is given by
#nonum($
  mu(Phi_beta)
  &= frac(
    gamma_beta T_1 mu(Phi_1) + (1 - gamma_beta) T_2 mu(Phi_2),
    gamma_beta T_1 + (1 - gamma_beta) T_2), \
  &= frac(gamma_beta T_1, gamma_beta T_1 + (1 - gamma_beta) T_2) mu(Phi_1)
  + frac((1 - gamma_beta) T_2, gamma_beta T_1 + (1 - gamma_beta) T_2) mu(Phi_2),
$)
where $T_1$ (resp. $T_2$) denotes the mean number of matches
between two successive visits to the empty state~$nothing_1$ (resp. $nothing_2$)
in the matching model $(G, lambda, Phi_1)$ (resp. $(G, lambda, Phi_2)$).
We let the reader verify that the following value of $gamma_beta$
yields $mu(Phi_beta) = beta mu(Phi_1) + (1 - beta) mu(Phi_2)$:
#nonum($
  gamma_beta = frac(beta T_2, (1 - beta) T_1 + beta T_2).
$)

*Convexity of* $La_Gre$*.*
It suffices to observe that, if the policies $Phi_1$ and $Phi_2$ are greedy, so is the policy $Phi_beta$.

== Supplementary material of #fullref(<subsec:greedy>). <app:greedy>

=== Proof of @prop:greedy-complete (complete graphs) and discussion. <app:greedy-complete>

Consider a matching problem $(K_n, lambda)$, where $K_n$ is the complete graph with $n >= 3$ nodes.
According to @prop:stability-region-form,
this matching problem is stabilizable if and only if
$lambda_i < 1/2 sum_(j in V) lambda_j$ for each $i in V$.
We prove @prop:greedy-complete by first demonstrating that all greedy policies are "equivalent", in the sense that they always (deterministically) make the same matching decisions.
The fact that we can formally define many greedy policies in this context
is merely an artifact of our extended definition of a matching policy
in @app:extended-definition (see in particular @sec:equivalent_policies).

Notice that the only independent sets of a complete graph are the singletons, hence by~@eq:Q-greedy the state space of the queue-size process under greedy policies is
$
  cQ_Gre (K_n) = {0} union
  lr(( union.big_(i in V) { ell one_i : ell in Np } )),
$ <eq:Qgre-Kn>
where $one_i$ is the $n$-dimensional vector
with one in coordinate~$i$ and zero elsewhere,
for each $i in V$.
This observation implies that greediness leaves no freedom in the matching decisions: all unmatched items belong to the same class, and an incoming item must be matched with one of them if its class differs.
This is formalized in @prop:Kn-greedy-policy.

#prop[
  Consider the complete graph $K_n$ with $n >= 3$ nodes.
  #statements[
    + #item(<prop:Kn-greedy-policy-1>)
      There is a unique size-based greedy policy
      that is adapted to the compatibility graph~$K_n$.
      This policy, called the #emph[natural] greedy policy
      and denoted by $Phi_Gre (K_n)$,
      is the deterministic size-based policy
      defined on~$cQ_Gre (K_n) times V$ by
      $
        Phi_Gre (K_n) (q, i) = cases(
          & j quad &&#math-text[if ]q_j >= 1#math-text[ with ]j != i#math-text[,],
          & bot quad &&#math-text[otherwise.],
        )
      $ <eq:Kn-greedy-Phi>
    + #item(<prop:Kn-greedy-policy-2>)
      Consider a greedy policy~$Phi$ adapted to the graph~$K_n$,
      and let $(cS, | dot.op |)$ denote its state space.
      The policy~$Phi$ makes the same decisions as
      the natural greedy policy $Phi_Gre$
      in the sense that
      #nonum($
        sum_(s' in cS)
        Phi(s, i, Phi_Gre (K_n) (|s|, i), s')
        = 1,
        quad s in cS,
        quad i in V.
      $)
      In other words, all greedy policies are equivalent in the sense that they can all be reduced to $Phi_Gre (K_n)$ (see "Equivalent policies" in @app:extended-definition).
    + #item(<prop:Kn-greedy-policy-3>)
      For each greedy policy~$Phi$ adapted to the graph~$K_n$
      and each sequence~$I = (I_t, t in NN)$ of item classes,
      we have $(Q_Gre)_t = Q_t$ for each $t in NN$,
      where $Q_Gre$ and $Q$ are the queue-size processes
      of the models $(K_n, I, Phi_Gre (K_n))$ and $(K_n, I, Phi)$,
      respectively.
  ]
] <prop:Kn-greedy-policy>

#proof[
  We prove each statement one by one.

  *@prop:Kn-greedy-policy#nref(<prop:Kn-greedy-policy-1>).*
  Consider a (possibly random) size-based greedy policy
  $Phi: cQ_Gre (K_n) times V times (V union {bot}) -> [0, 1]$,
  as defined in @sec:extended-definition,
  where $cQ_Gre (K_n)$ is given in~@eq:Qgre-Kn.
  Given $(q, i) in cQ_Gre (K_n) times V$,
  the definition of $cQ_Gre (K_n)$ implies that
  ${j in V_i: q_j >= 1}$
  is either a singleton or the empty set.
  In the former case, letting~$j$ denote the unique element of the singleton,
  we have $Phi(q, i, bot) = 1$ if $i = j$,
  while the greediness of~$Phi$ implies that
  $Phi(q, i, j) = 1$ if $i != j$.
  In the latter case, we have directly $Phi(q, i, bot) = 1$.
  In all cases, the matching decision is deterministic
  and makes the same decisions as in~@eq:Kn-greedy-Phi.

  *@prop:Kn-greedy-policy#nref(<prop:Kn-greedy-policy-2>).*
  The same argument can be repeated for an arbitrary
  greedy policy~$Phi$ with state space $(cS, | dot.op |)$.
  Given $(s, i) in cS times V$,
  we know that $|s| in cQ_Gre (K_n)$,
  so that ${j in V_i: |s|_j >= 1}$
  is either a singleton or the empty set.
  In the former case, letting $j$ denote the unique element of the singleton,
  we have $sum_(s' in cS) Phi(s, i, bot, s') = 1$ if $i = j$,
  while the greediness of~$Phi$ implies that
  $sum_(s' in cS) Phi(s, i, j, s') = 1$ if $i != j$.
  In the latter case, we have directly $sum_(s' in cS) Phi(s, i, bot, s') = 1$.
  In all cases, we have $sum_(s' in cS) Phi(s, i, Phi_Gre (|s|, i), s') = 1$.

  *@prop:Kn-greedy-policy#nref(<prop:Kn-greedy-policy-3>).*
  This statement follows directly from
  @prop:Kn-greedy-policy#nref(<prop:Kn-greedy-policy-2>)
  and from the fact that,
  under any matching policy,
  the dynamics of the queue-size process
  is fully specified by the sequence of incoming item classes
  and the matching decisions via~@eq:Q-rec.
]

@prop:Kn-greedy-rate below, which encompasses @prop:greedy-complete, builds on this equivalence to
conclude that the set $La_Gre$ collapses to a single point
and directly express the unique vector of matching rates achieved by (stable) greedy policies.
In contrast, the polytope $Lann$ exhibits a dimension $d = m - n = frac(n(n-3), 2)$, where $n=|V|$ is the number of classes and $m = |E| = binom(n, 2) = frac(n(n-1), 2)$ is the number of possible matches.
In particular, for $n >= 4$, the dimension $d = m - n$
of $Lann$ is at least 2.
Therefore, limiting ourselves to greedy policies dramatically narrows the range of achievable solutions on complete graphs larger than a triangle.

#prop[
  Consider a stabilizable matching problem $(K_n, lambda)$,
  where $K_n$ is the complete graph with $n >= 3$ nodes,
  and let~$Phi$ denote a greedy policy adapted to~$K_n$.
  Then:
  #statements[
    + #item(<prop:Kn-greedy-rate-1>)
      The model $(K_n, lambda, Phi)$ is stable.
    + #item(<prop:Kn-greedy-rate-2>)
      The matching-rate vector $mu_Gre$ in this model satisfies
      $
        (mu_Gre)_k
        =lambda_i p_j+lambda_j p_i,
        quad e_k = {i, j} in E,
      $ <eq:kn-greedy-rate>
      where, for each $i in V$, $p_i$ is the stationary probability
      that queue~$i$ is non-empty, given~by
      $
        p_i = frac(lambda_i, (sum_(j != i) lambda_j) - lambda_i) p_nothing,
      $ <eq:kn-greedy-probability>
      and $p_nothing$ is the stationary probability
      that the system is empty, given by
      $
        p_nothing
        &= lr(( 1 + sum_(i in V) frac(lambda_i, (sum_(j != i) lambda_j) - lambda_i) ))^(-1).
      $ <eq:kn-greedy-empty>
  ]
  In particular, we have $La_Gre = {mu_Gre} subset.neq La_(>0)$
  whenever $n >= 4$.
] <prop:Kn-greedy-rate>

#proof[
  We prove each statement one by one.

  *@prop:Kn-greedy-rate#nref(<prop:Kn-greedy-rate-1>).*
  @prop:Kn-greedy-rate#nref(<prop:Kn-greedy-rate-1>)
  is a consequence of @cor:max-greedy#nref(<cond:max-greedy-1>) (@app:minimal).

  *@prop:Kn-greedy-rate#nref(<prop:Kn-greedy-rate-2>).*
  We can focus without loss of generality
  on the #gls("fcfm") policy,
  as @prop:Kn-greedy-policy#nref(<prop:Kn-greedy-policy-3>)
  implies that all greedy matching policies
  yield the same vector of matching rates.
  Equation~@eq:kn-greedy-rate
  follows by observing that,
  for each edge $e_k = {i, j} in E$,
  a match between classes~$i$ and~$j$ happens if:
  - a class-$i$ item arrives while queue~$j$ is non-empty,
    which happens at rate $lambda_i p_j$;
  - a class-$j$ item arrives while queue~$i$ is non-empty,
    which happens at rate $lambda_j p_i$.
  Equations~@eq:kn-greedy-probability
  and~@eq:kn-greedy-empty
  follow from @C22[Proposition~5].
  Indeed, for each $i in V$, applying @C22[Equation~(10)]
  to the independent set~${i}$ yields~@eq:kn-greedy-probability,
  and the value of $p_nothing$ given in~@eq:kn-greedy-empty
  follows from the normalizing equation.
  This result may also be obtained more directly
  by observing that, for each $i in V$,
  the restriction of the transition diagram
  of the Markov chain $(K_n, lambda, Phi_Gre)$
  to the states where all queues but queue~$i$ are empty
  is similar to a (discrete-time) birth-and-death process
  with birth probability $lambda_i$
  and death probability $sum_(j != i) lambda_j$.
]

@fig:k4greedy illustrates this result on a complete graph $K_4$ in which all arrival rates are equal to~3. The particular solution $mu^compose$ and the basis ${b_1, b_2}$ of $ker(A)$ that we use are shown on @fig:k4greedy-a. In the corresponding kernel basis, the polytope $Lann$ is defined by the inequalities $alpha_1 <= 1$, $alpha_2 <= 1$, and $alpha_1+alpha_2 >= -1$, that is, it is the triangle with vertices $(-2, 1)$, $(1, -2)$, and $(1, 1)$. Yet, @prop:Kn-greedy-rate shows that only the solution $alpha = (0, 0)$ can be achieved by a greedy policy.

#subfig(
  columns: 2,
  figure(graph({
    let P = place-nodes(((2, 1, 90), (3, 2, 0), (4, 3, -90)), d: 2.5)
    nodes(P)
    edge(P, 1, 2, label: $1-alpha_1$, side: "above", sloped: true)
    edge(P, 3, 4, label: $1-alpha_1$, side: "above", sloped: true)
    edge(P, 2, 3, label: $1+alpha_1+alpha_2$, side: "above")
    edge(P, 1, 4, label: $1+alpha_1+alpha_2$, side: "below")
    edge(P, 2, 4, label: $1-alpha_2$, side: "above", sloped: true, pos: .25)
    edge(P, 1, 3, label: $1-alpha_2$, side: "above", sloped: true, pos: .25)
  }), caption: [Generic solution to~@eq:system.]), <fig:k4greedy-a>,
  figure(graph({
    import cetz.draw: *
    let s = .8
    spacer((-3, 0), scale: s)
    spacer((3, 0), scale: s)
    spacer((-4, 0), scale: s)
    spacer((4, 0), scale: s)
    line(sc((-2, 0), s), sc((1.5, 0), s), mark: (end: "straight", size: .09), stroke: 0.4pt)
    content(sc((1.5, 0), s), $alpha_1$, anchor: "west", padding: inner-sep)
    line(sc((0, -2), s), sc((0, 1.3), s), mark: (end: "straight", size: .09), stroke: 0.4pt)
    content(sc((0, 1.3), s), $alpha_2$, anchor: "south", padding: inner-sep)
    let (v1, v2, v3, v4) = ((-2, 1), (1, -2), (1, 1), (0, 0)).map(p => sc(p, s))
    line(v1, v2, v3, close: true, stroke: (paint: tikz-blue, thickness: 1.2pt),
      fill: tikz-blue.transparentize(80%))
    content(v1, text(fill: tikz-orange, $(-2, 1)$), anchor: "east", padding: inner-sep)
    content(v3, text(fill: tikz-orange, $(1, 1)$), anchor: "west", padding: inner-sep)
    content(v2, text(fill: tikz-orange, $(1, -2)$), anchor: "west", padding: inner-sep)
    content(v4, text(fill: tikz-red, $(0, 0)$), anchor: "south-east", padding: inner-sep)
    for v in (v1, v2, v3) { vertex-dot(v, fill: tikz-orange) }
    vertex-dot(v4, fill: tikz-red)
  }), caption: [The polytope~$Lann$ in kernel basis. The set~$La_Gre$ is reduced to the
    origin vector~$alpha = (0, 0)$.]),
  caption: [Matching problem $(K_4, lambda)$ with $lambda=(3, 3, 3, 3)$.],
  label: <fig:k4greedy>,
)

=== Proof of @prop:greedy-diamond (diamond graph), discussion, and numerical results. <app:greedy-diamond>

Consider the diamond (double fan) graph
introduced in @ex:diamond,
for which we will show that the set~$La_Gre$
of matching-rate vectors achieved by stable greedy policies
is a strict subset of the set~$La_(>0)$
of positive solutions to~@eq:system.
More specifically,
we consider the diamond matching problem~$(D, lambda)$ defined as follows:
#aligned-eq(<eq:diamond>)[$
  D &= (V, E)
  "with" V = {1, 2, 3, 4}
  "and" E = {{1,2}, {1,3}, {2,3}, {2,4}, {3,4}}, \
  lambda &=
  (lambda_1, macron(lambda)_2 + beta, macron(lambda)_3 + beta, lambda_4) \
  & class("relation", #hide($=$))
  "with"
  lambda_1 > 0, macron(lambda)_2 > 0, macron(lambda)_3 > 0, lambda_4 > 0, beta > 0,
  lambda_1 + lambda_4 = macron(lambda)_2 + macron(lambda)_3 = inline(1/2), \
  cB &= { (1, -1, 0, -1, 1) }, \
  mu^compose &= (2 lambda_1 macron(lambda)_2, 2 lambda_1 macron(lambda)_3, beta,
  2 macron(lambda)_2 lambda_4, 2 macron(lambda)_3 lambda_4), \
  mu &= (2 lambda_1 macron(lambda)_2 + alpha, 2 lambda_1 macron(lambda)_3 - alpha, beta,
  2 macron(lambda)_2 lambda_4 - alpha, 2 macron(lambda)_3 lambda_4 + alpha),
  quad alpha in RR.
$]
Parameterizing $lambda$ by $beta$ ($= mu_(2, 3)$
for each $mu in La$)
is a notational convenience that
does not lead to any loss of generality:
as already observed in @ex:diamond,
the stabilizability condition~#nref(<cond:stability-region-form-2>) writes
$macron(lambda)_2 > 0$, $macron(lambda)_3 > 0$, and $beta > 0$.
We leave it to the reader to verify
that our choices for $cB$ and $mu^compose$ are correct.
Equation~@eq:diamond implies in particular that
the sets $Lann$ and $Lap$ are real intervals, and so are $La_Pol$ and $La_Gre$ by convexity.

As in @app:greedy-complete, we first provide an equivalence result that will be useful to describe~$La_Gre$ in details.

#paragraph[Equivalence of greedy policies.]
As in @app:greedy-complete, we first identify a common behavior shared by all greedy policies and then we exploit this behavior to characterize the matching rates achievable by stable greedy policies.

Since ${1, 4}$ is the only independent set of the diamond graph~$D$
that is not a singleton, the possible queue states under any greedy policy can be partitioned as follows: either all queues are empty,
or exactly one class has a non-empty queue,
or (only) classes 1 and 4 have non-empty queues.
In other words,
the state space of the queue-size process under greedy policies adapted to the graph~$D$ is
$
  cQ_Gre (D) &=
  {0} union
  lr(( union.big_(i in V) { ell one_i, ell in NN_(> 0) } )) union
  lr({ ell_1 one_1 + ell_4 one_4 : ell_1, ell_4 in Np }).
$ <eq:Qgre-D>
Therefore, greediness entirely determines the decisions made by greedy policies,
except if an item of class~2 or~3 enters
while there are unmatched items of classes~1 and~4.
Using the fact that classes~2 and~3 are both compatible with classes~1 and~4,
we prove formally in @prop:D-greedy-policy
that all greedy policies adapted to the diamond graph
make the same matching decisions as
the natural greedy policy adapted to the complete graph~$K_3$
obtained by "merging" classes~1 and~4 in the diamond graph.

#prop[
  Given the diamond graph~$D$,
  we introduce the following notation:
  - Queue-size projection:
    For each $q = (q_1, q_2, q_3, q_4) in cQ_Gre (D)$,
    we let $angled(q) = (q_1 + q_4, q_2, q_3)$.
  - Class projection: We let
    $angled(i) = i$ for each $i in {1, 2, 3, bot}$
    and $angled(4) = 1$.
  Every greedy policy~$Phi$ adapted
  to the diamond graph~$D$ satisfies the following properties:
  #statements[
    + #item(<prop:D-greedy-policy-1>)
      If $Phi$ is a deterministic size-based policy, then
      #nonum($
        angled(Phi(q, i))
        = Phi_Gre (K_3) (angled(q), angled(i)),
        quad (q, i) in cQ_Gre (D) times V.
      $)
      where $Phi_Gre (K_3)$ is the natural greedy policy~@eq:Kn-greedy-Phi
      adapted to the complete graph $K_3$.
    + #item(<prop:D-greedy-policy-2>)
      In general, if $Phi$ is a policy with state space $(cS, | dot.op |)$, then
      #nonum($
        sum_(s' in cS#hide($chevron.l$))
        thick
        sum_(j in V union {bot}: \
          angled(j)
          = Phi_Gre (K_3) (angled(| s |), angled(i)))
        Phi(s, i, j, s')
        = 1,
        quad s in cS,
        quad i in V.
      $)
    + #item(<prop:D-greedy-policy-3>)
      For each sequence $I$ of item classes,
      we have $angled(Q_t) = (Q_Gre)_t$ for each $t in NN$,
      where $Q$ and $Q_Gre$ are the queue-size processes of the models $(D, I, Phi)$
      and $(K_3, angled(I), Phi_Gre)$, respectively,
      with $angled(I) = (angled(I_t), t in NN)$.
  ]
] <prop:D-greedy-policy>

Loosely speaking, the main take-away of
@prop:D-greedy-policy#nref(<prop:D-greedy-policy-3>) is that,
in the matching model $(D, I, Phi)$,
the process
$((Q_(t, 1) + Q_(t, 4), Q_(t, 2), Q_(t, 3)), t in NN)$
does not depend on the specific greedy policy~$Phi$ that is applied,
and it is in fact equal to the queue size process
built by applying the natural greedy policy~$Phi_Gre (K_3)$
in the complete graph~$K_3$
obtained by merging classes~1 and 4 in the diamond graph~$D$.

#proof(title: [Proof of @prop:D-greedy-policy])[
  We prove each statement one by one.

  *@prop:D-greedy-policy#nref(<prop:D-greedy-policy-1>).*
  We leave it to the reader to verify that
  $cQ_Gre (K_3)$ is the image of $cQ_Gre (D)$
  by the application $q = (q_1, q_2, q_3, q_4)
  |-> angled(q) = (q_1 + q_4, q_2, q_3)$.
  This means in particular that $q_1 + q_4$, $q_2$, and $q_3$
  cannot be positive simultaneously if $q in cQ_Gre (D)$.
  Since the diamond graph~$D$ has only four nodes,
  we can then conclude by enumerating all relevant cases,
  depending on the support of~$angled(q) = (q_1 + q_4, q_2, q_3)$.
  For example, if $q_1 + q_4 >= 1$ and $q_2 = q_3 = 0$,
  then we have immediately
  $Phi(q, i) = bot$ if $i in {1, 4}$,
  and the greediness of the policy~$Phi$ implies that
  $Phi(q, i) in {1, 4}$ if $i in {2, 3}$;
  in other words,
  we have $angled(Phi(q, i)) = bot$ if $angled(i) = 1$
  and $angled(Phi(q, i)) = 1$ if $angled(i) in {2, 3}$.
  Similarly, if $q_1 + q_4 = q_3 = 0$ and $q_2 >= 1$,
  then $Phi(q, i) = bot$ if $i = 2$
  and $Phi(q, i) = 2$ if $i in {1, 3, 4}$,
  that is,
  $angled(Phi(q, i)) = bot$ if $angled(i) = 2$
  and $angled(Phi(q, i)) = 2$ if $angled(i) in {1, 3}$.
  In all cases, we can verify that
  $angled(Phi(q, i))$ is equal to
  $Phi_Gre (K_3) (angled(q), angled(i))$.

  Alternatively, by taking a step back,
  we can prove @prop:D-greedy-policy#nref(<prop:D-greedy-policy-1>)
  more directly by observing that,
  for each $(q, i) in cQ_Gre (D) times V$,
  (i)~the support of $angled(q)$
  is a singleton ${j}$ whenever $q != 0$,
  and (ii)~whether~$j in V_i$
  depends on~$i$ only via~$angled(i)$.

  *@prop:D-greedy-policy#nref(<prop:D-greedy-policy-2>).*
  The same argument can be repeated
  for an arbitrary greedy policy~$Phi$
  with state space $(cS, |dot.op|)$.
  As in the proof of @prop:Kn-greedy-policy#nref(<prop:Kn-greedy-policy-2>),
  the key argument consists of observing that
  we still have $q = |s| in cQ_Gre (D)$
  for each $(s, i) in cS times V$,
  so that $q_1 + q_4$, $q_2$, and $q_3$
  cannot be positive simultaneously.

  *@prop:D-greedy-policy#nref(<prop:D-greedy-policy-3>).*
  The conclusion follows in much the same way as in the proof of
  @prop:Kn-greedy-policy#nref(<prop:Kn-greedy-policy-3>), by injecting statements~#nref(<prop:D-greedy-policy-1>) and~#nref(<prop:D-greedy-policy-2>) from @prop:D-greedy-policy into~@eq:Q-rec.
]

#paragraph[Matching rates under stable greedy policies.]
#cref(<prop:D-greedy-edge>, <prop:D-greedy-kernel>), which encompass @prop:greedy-diamond,
use the equivalence result of @prop:D-greedy-policy
to characterize the matching-rate vector
under stable greedy policies.
@prop:D-greedy-edge bounds the coordinates of the matching-rate vectors achievable by a stable greedy policy, while @prop:D-greedy-kernel details the bounds $alpha_+$ and $alpha_-$ of $La_Gre$.
These propositions illustrate the complementarity
of edge and kernel coordinates:
the results of @prop:D-greedy-edge
are easier to state using edge coordinates,
while those of @prop:D-greedy-kernel
are easier to state using kernel coordinates.
The lower bound~@eq:diamond-greedy-ineq-2
is obtained by following a similar approach
as in @prop:Kn-greedy-rate#nref(<prop:Kn-greedy-rate-2>).

#prop(name: [Edge coordinates])[
  Consider the matching model~$(D, lambda, Phi)$,
  where $(D, lambda)$ is the diamond problem~@eq:diamond
  and $Phi$ is a greedy policy adapted to the graph~$D$.
  #statements[
    + #item(<prop:D-greedy-edge-1>)
      This matching model is stable.
    + #item(<prop:D-greedy-edge-2>)
      The matching-rate vector $mu = mu(D, lambda, Phi)$ satisfies
      $mu_(2,3) = beta = 1/2 (lambda_2 + lambda_3 - lambda_1 - lambda_4)$, and
      $
        mu_(1, 2) &>= lambda_1 p_2 + lambda_2 p_1, & quad
        mu_(1, 3) &>= lambda_1 p_3 + lambda_3 p_1, #<equate:revoke> \
        mu_(2, 4) &>= lambda_2 p_4 + lambda_4 p_2, & quad
        mu_(3, 4) &>= lambda_3 p_4 + lambda_4 p_3, #<eq:diamond-greedy-ineq-2>
      $
      where $p_i$ is the stationary probability that
      the system contains unmatched items that belong exclusively to class~$i$,
      for each $i in V$.
    + #item(<prop:D-greedy-edge-3>)
      Let $p_(1, 4)$ denote the stationary probability that
      the system contains unmatched items that belong to class~1 or~4 (or both).
      We have
      $
        p_2 &= frac(lambda_2, lambda_1 + lambda_3 + lambda_4 - lambda_2) p_nothing,
        & quad
        p_3 &= frac(lambda_3, lambda_1 + lambda_2 + lambda_4 - lambda_3) p_nothing, #<equate:revoke> \
        p_(1, 4) &= frac(lambda_1 + lambda_4, lambda_2 + lambda_3 - lambda_1 - lambda_4) p_nothing, #<eq:diamond-greedy-eq>
      $
      where $p_nothing$ is the stationary probability
      that the system is empty,
      whose value follows from the normalization equation
      $p_nothing + p_(1, 4) + p_2 + p_3 = 1$.
      We also have
      $
        p_1 > frac(lambda_1, lambda_2 + lambda_3 + lambda_4) p_nothing,
        wide
        p_4 > frac(lambda_4, lambda_1 + lambda_2 + lambda_3) p_nothing.
      $ <eq:diamond-greedy-ineq-1>
  ]
] <prop:D-greedy-edge>

#proof(title: [Proof of @prop:D-greedy-edge])[
  We prove each statement one after another.

  *@prop:D-greedy-edge#nref(<prop:D-greedy-edge-1>).*
  This is a consequence of @cor:max-greedy#nref(<cond:max-greedy-2>) (@app:minimal).

  *@prop:D-greedy-edge#nref(<prop:D-greedy-edge-2>).*
  The equation
  $mu_(2,3) = beta = 1/2 (lambda_2 + lambda_3 - lambda_1 - lambda_4)$
  is a direct consequence of~@eq:system.
  The inequalities~@eq:diamond-greedy-ineq-2
  for $mu_(1,2)$, $mu_(1,3)$,
  $mu_(2,4)$, and $mu_(3,4)$
  follow by observing that,
  for each edge ${i, j} in {{1,2}, {1,3}, {2,4}, {3,4}}$,
  a match between classes~$i$ and~$j$
  happens at least in one of the following cases:
  - a class-$i$ item arrives
    while the system contains unmatched items
    that all belong to class~$j$,
  - a class-$j$ item arrives
    while the system contains unmatched items
    that all belong to class~$i$.
  These events occur at rates
  $lambda_i p_j$ and $lambda_j p_i$,
  respectively.
  Equations~@eq:diamond-greedy-ineq-2 are not equalities in general because the above list is not exhaustive. For example, depending on the greedy policy, a match between classes~$1$ and~$2$ may happen if a class-$2$ item arrives while the system contains unmatched items of class~$1$ and unmatched items of class~$4$.

  *@prop:D-greedy-edge#nref(<prop:D-greedy-edge-3>).*
  The expressions for $p_nothing$, $p_2$, $p_3$, and $p_(1,4)$
  follow directly by combining
  @prop:D-greedy-policy#nref(<prop:D-greedy-policy-3>)
  with #cref(<eq:kn-greedy-probability>, <eq:kn-greedy-empty>)
  in @prop:Kn-greedy-rate.
  We now derive the lower bound~@eq:diamond-greedy-ineq-1 for~$p_1$.
  The one for $p_4$ follows by symmetry.

  First assume that the greedy policy~$Phi$ is
  deterministic and size-based,
  so that it satisfies
  @prop:D-greedy-policy#nref(<prop:D-greedy-policy-1>).
  For each $q in cQ_Gre (D)$,
  let $pi_q$ denote the probability that the Markov chain $(D, lambda, Phi)$
  is in state~$q$ in stationary regime.
  The probability that we want to lower-bound is
  $
    p_1 = sum_(ell = 1)^(+infinity) pi_(ell one_1).
  $ <eq:pi>
  Now let $ell in NN_(> 0)$ and
  consider the balance equation for state $ell one_1$, given by
  $
    (lambda_1 + lambda_2 + lambda_3+ lambda_4) pi_(ell one_1)
    &= lambda_1 pi_((ell - 1) one_1)
    + (lambda_2 + lambda_3) pi_((ell + 1) one_1)
    + C,
  $ <eq:pi-1>
  where $C$ is a non-negative real
  that depends on the model parameters, the integer~$ell$, and the policy~$Phi$,
  and that accounts for the flow to state $ell one_1$ from
  state $ell one_1 + one_4$, if any.
  It follows that
  $(lambda_1 + lambda_2 + lambda_3 + lambda_4) pi_(ell one_1)
  > lambda_1 pi_((ell - 1) one_1)$.
  An inductive argument allows us to conclude that
  $
    pi_(ell one_1)
    &> lr(( frac(lambda_1, lambda_1 + lambda_2 + lambda_3 + lambda_4) ))^ell
    p_nothing,
    quad ell in NN_(> 0).
  $ <eq:pi-2>
  Injecting this inequality into~@eq:pi allows us to conclude:
  $
    p_1
    &> sum_(ell = 1)^(+infinity)
    lr(( frac(lambda_1, lambda_1 + lambda_2 + lambda_3 + lambda_4) ))^ell p_nothing
    = frac(lambda_1, lambda_2 + lambda_3 + lambda_4) p_nothing.
  $ <eq:pi-3>
  If $Phi$ is an extended policy with state space $(cS, | dot.op |)$,
  we can still write~@eq:pi#[--]@eq:pi-3
  and reach the same conclusion.
  The only difference is that $pi$ can no longer be defined
  as the stationary distribution of a Markov chain:
  instead, we define $pi_q = sum_(s in cS: |s| = q) pi.alt_s$
  for each $q in cQ_Gre (D)$,
  where $pi.alt_s$ is the probability that the Markov chain $(D, lambda, Phi)$
  is in state~$s$ in stationary regime, for each $s in cS$.
]

#prop(name: [Kernel coordinates])[
  Consider the diamond matching problem $(D, lambda)$ of~@eq:diamond.
  #statements[
    + #item(<prop:D-greedy-kernel-1>)
      The intervals $La_(>=0)$, $La_(>0)$, and $La_Gre$
      are defined as follows in the kernel basis:
      #nonum($
        La_(>=0) &= [ -2 min(lambda_1 macron(lambda)_2, macron(lambda)_3 lambda_4),
        2 min(lambda_1 macron(lambda)_3, macron(lambda)_2 lambda_4) ], \
        La_(>0) &= ( -2 min(lambda_1 macron(lambda)_2, macron(lambda)_3 lambda_4),
        2 min(lambda_1 macron(lambda)_3, macron(lambda)_2 lambda_4) ), \
        La_Gre &= [alpha_-, alpha_+],
      $)
      with $-2 min(lambda_1 macron(lambda)_2, macron(lambda)_3 lambda_4) < alpha_-
      <= alpha_+ < 2 min(lambda_1 macron(lambda)_3, macron(lambda)_2 lambda_4)$.
      Hence, $La_Gre subset.neq La_(>0) subset.neq La_(>=0)$.
    + #item(<prop:D-greedy-kernel-2>)
      The coordinates $alpha_+$ and $alpha_-$ satisfy the following properties:
      + #subitem(<prop:D-greedy-kernel-2-1>)
        $alpha_+ = alpha(Phi_+)$,
        where $Phi_+$ is the #acrfull("hrf") policy adapted to the graph~$D$
        whereby edges ${1, 2}$ and ${3, 4}$ have the highest reward.
      + #subitem(<prop:D-greedy-kernel-2-2>)
        $alpha_- = alpha(Phi_-)$,
        where $Phi_-$ is the #gls("hrf") policy adapted to the graph~$D$
        whereby edges ${1, 3}$ and ${2, 4}$ have the highest reward.
      + #subitem(<prop:D-greedy-kernel-2-3>)
        If $beta -> +infinity$ while $lambda_1$, $macron(lambda)_2$, $macron(lambda)_3$, and $lambda_4$ remain fixed,
        we have $alpha_+ -> 0$ and $alpha_- -> 0$.
  ]
] <prop:D-greedy-kernel>

#proof(title: [Proof of @prop:D-greedy-kernel])[
  We prove each statement one after another.

  *@prop:D-greedy-kernel#nref(<prop:D-greedy-kernel-1>)--#nref(<prop:D-greedy-kernel-2-1>)--#nref(<prop:D-greedy-kernel-2-2>).*
  The diamond graph~$D$ has $n = 4$ nodes and $m = 5$ edges.
  Therefore, according to #cref(<prop:affine-space>, <prop:greedypositive>),
  the sets~$Lann$, $Lap$, and $La_Gre$
  have dimension $d = m - n = 1$, meaning that they are intervals in~$RR$.
  The equations for the intervals $La_(>=0)$ and $La_(> 0)$
  follow directly from the change-of-basis equation
  $mu = (2 lambda_1 macron(lambda)_2 + alpha, 2 lambda_1 macron(lambda)_3 - alpha, beta,
  2 macron(lambda)_2 lambda_4 - alpha, 2 macron(lambda)_3 lambda_4 + alpha)$
  from~@eq:diamond.
  That $La_Gre$ is also an interval
  is a consequence of its convexity (@prop:greedypositive).
  The (non-strict) inequality
  $-2 min(lambda_1 macron(lambda)_2, macron(lambda)_3 lambda_4) <= alpha_-
  <= alpha_+ <= 2 min(lambda_1 macron(lambda)_3, macron(lambda)_2 lambda_4)$
  is a consequence of @prop:greedypositive,
  which states that $La_Gre subset.eq La_(>0)$.
  The first and third inequalities are also strict because
  $alpha_+$ and $alpha_-$ belong to $La_Gre$ (see below),
  while $2 min(lambda_1 macron(lambda)_3, macron(lambda)_2 lambda_4)$
  and $-2 min(lambda_1 macron(lambda)_2, macron(lambda)_3 lambda_4)$
  do not belong to $La_(>0)$.
  That $La_Gre$ is a closed interval
  of the form $La_Gre = [alpha_-, alpha_+]$
  and that $alpha_+$ and $alpha_-$
  are as given in
  @prop:D-greedy-kernel#nref(<prop:D-greedy-kernel-2-1>)--#nref(<prop:D-greedy-kernel-2-2>)
  are consequences of @lem:greedy-diamond below,
  which will be proved by a coupling argument
  later in this appendix#footnote[@lem:greedy-diamond focuses on @prop:D-greedy-kernel#nref(<prop:D-greedy-kernel-2-1>). The case @prop:D-greedy-kernel#nref(<prop:D-greedy-kernel-2-2>) is trivially deduced by switching the class labels $2$ and $3$.].

  #lem[
    Consider the #gls("hrf") policy~$Phi_+$
    adapted to the diamond graph~$D$
    whereby edges ${1, 2}$ and ${3, 4}$
    have the highest reward.
    For each greedy policy~$Phi$
    adapted to the compatibility graph~$D$,
    we have
    #aligned-eq(<eq:greedy-diamond>)[$
      mu_(1, 2)(Phi)
      &<= mu_(1, 2)(Phi_+),
      quad &
      mu_(3, 4)(Phi)
      &<= mu_(3, 4)(Phi_+),
      \
      mu_(1, 3)(Phi)
      &>= mu_(1, 3)(Phi_+),
      quad &
      mu_(2, 4)(Phi)
      &>= mu_(2, 4)(Phi_+),
    $]
    Equivalently, in kernel coordinates, we have
    $alpha(Phi) <= alpha(Phi_+)$.
  ] <lem:greedy-diamond>

  *@prop:D-greedy-kernel#nref(<prop:D-greedy-kernel-2-3>).*
  Most of the quantities we consider in this proof
  are functions of~$beta$,
  but this dependency is left implicit to simplify notation.
  In particular, we let $mu$ denote
  (the edge coordinates of) the matching-rate vector
  in the matching model $(D, lambda, Phi_+)$,
  where $lambda = (lambda_1, macron(lambda)_2 + beta, macron(lambda)_3 + beta, lambda_4)$,
  with $lambda_1 + lambda_4 = macron(lambda)_2 + macron(lambda)_3 = 1/2$,
  and $Phi_+$ is the greedy #gls("hrf") policy
  defined in @lem:greedy-diamond.
  By combining @eq:diamond-greedy-ineq-2
  with the conservation equation
  $mu_(1,2) + mu_(1,3) = lambda_1$,
  we obtain the following lower and upper bounds for $mu_(1,2)$:
  $
    lambda_1 p_2 + lambda_2 p_1
    <= mu_(1,2)
    <= lambda_1 - (lambda_1 p_3 + lambda_3 p_1).
  $ <eq:diamond-greedy-limit-proba-3>
  In addition, injecting the definition~@eq:diamond of~$lambda$
  into @eq:diamond-greedy-eq
  and @eq:diamond-greedy-ineq-1
  shows that, in the model $(D, lambda, Phi_+)$, we have
  #aligned-eq(<eq:diamond-greedy-limit-proba-1>)[$
    p_2 &= p_nothing frac(macron(lambda)_2 + beta, 2 macron(lambda)_3), quad &
    p_3 &= p_nothing frac(macron(lambda)_3 + beta, 2 macron(lambda)_2), quad &
    p_(1,4) &= p_nothing frac(1, 4 beta), \
    p_1 &> p_nothing frac(lambda_1, frac(1, 2) + lambda_4 + 2 beta), quad &
    p_4 &> p_nothing frac(lambda_4, frac(1, 2) + lambda_1 + 2 beta),
  $]
  with, by the normalization equation
  $p_nothing + p_2 + p_3 + p_(1, 4) = 1$,
  $
    p_nothing &= lr((
    1 + frac(1, 4 beta)
    + frac(macron(lambda)_2 + beta, 2 macron(lambda)_3)
    + frac(macron(lambda)_3 + beta, 2 macron(lambda)_2)
    ))^(-1).
  $ <eq:diamond-greedy-limit-proba-2>
  Taking the limit of~@eq:diamond-greedy-limit-proba-1
  and~@eq:diamond-greedy-limit-proba-2
  as $beta -> +infinity$,
  we conclude that both the lower-bound and the upper-bound
  in~@eq:diamond-greedy-limit-proba-3
  tend to $2 lambda_1 macron(lambda)_2$ as $beta -> +infinity$.
  Then combining~@eq:diamond-greedy-limit-proba-3
  with the squeeze theorem allows us to conclude that
  $mu_(1,2)$ also tends to $2 lambda_1 macron(lambda)_2$ as $beta -> +infinity$.
  By symmetry, we obtain directly
  $mu_(1,3) --> 2 lambda_1 macron(lambda)_3$,
  $mu_(2,4) --> 2 macron(lambda)_2 lambda_4$,
  and $mu_(3,4) --> 2 macron(lambda)_3 lambda_4$
  as $beta -> +infinity$.
  According to the change-of-basis equation
  $mu = (2 lambda_1 macron(lambda)_2 + alpha, 2 lambda_1 macron(lambda)_3 - alpha, beta,
  2 macron(lambda)_2 lambda_4 - alpha, 2 macron(lambda)_3 lambda_4 + alpha)$
  from~@eq:diamond,
  this means that $alpha_+ --> 0$ as $beta -> +infinity$.
]

#proof(title: [Proof of @lem:greedy-diamond])[
  Consider a greedy policy~$Phi$
  adapted to the graph~$D$.
  We will prove the inequality relations
  in~@eq:greedy-diamond
  using a coupling argument.
  More specifically, we will compare
  the matching models $(D, I, Phi)$ and $(D, I, Phi_+)$,
  where $I = (I_t, t in NN)$ is a sequence of i.i.d. classes,
  such that $I_t = i$ with probability $lambda_i \/ (lambda_1 + lambda_2 + lambda_4 + lambda_3)$
  for each $t in NN$ and $i in V$.

  Considering the model $(D, I, Phi)$, we let
  $Q_t$ denote the vector of queue sizes at time~$t$,
  $L_(t, i)$ the number of class-$i$ items among the first~$t$ arrivals,
  and $M_(t, {i, j})$ (or $M_(t, i, j)$ for short) the number of times
  that classes~$i$ and~$j$ are matched over the first~$t$ arrivals,
  for each $t in NN$ and $i, j in V$,
  as defined in @eq:Q-rec#[--]@eq:M.
  We introduce similar notation for the model $(D, I, Phi_+)$,
  the only difference being that all quantities have superscript~$+$.
  Since both models have the same sequence of incoming items,
  we have $L_(t, i) = L^+_(t, i)$ for each $t in NN$ and $i in V$.
  As usual, we also assume that $Q_0 = Q^+_0 = 0$.
  Neither $(Q_t, t in NN)$ nor $(Q^+_t, t in NN)$
  need to be Markov chains for our argument to hold.

  Our end goal is to prove that
  the following inequalities are satisfied
  at each time $t in NN$:
  #subequations(<eq:coupling-recursion>)
  #tagged([(#nref(<eq:coupling-recursion>)--1,2)], <eq:coupling-recursion-12>)[$
    M_(t, 1, 2) &<= M^+_(t, 1, 2),
  $]
  #tagged([(#nref(<eq:coupling-recursion>)--3,4)], <eq:coupling-recursion-43>)[$
    M_(t, 3, 4) &<= M^+_(t, 3, 4),
  $]
  #tagged([(#nref(<eq:coupling-recursion>)--1,3)], <eq:coupling-recursion-13>)[$
    M_(t, 1, 3) &>= M^+_(t, 1, 3),
  $]
  #tagged([(#nref(<eq:coupling-recursion>)--2,4)], <eq:coupling-recursion-24>)[$
    M_(t, 2, 4) &>= M^+_(t, 2, 4).
  $]
  Injecting these inequalities into
  the definition~@eq:lambda of the matching rates
  yields the inequalities~@eq:greedy-diamond.
  We will prove @eq:coupling-recursion
  by induction over time $t in NN$.
  The following equations will be instrumental
  to prove the induction step:
  $
    & Q_(t, 1) + Q_(t, 4) = Q^+_(t, 1) + Q^+_(t, 4), quad
    Q_(t, 2) = Q^+_(t, 2), quad
    Q_(t, 3) = Q^+_(t, 3), #<eq:coupling-1> \
    & L_(t, 1) = Q_(t, 1) + M_(t, 1, 2) + M_(t, 1, 3)
    = Q^+_(t, 1) + M^+_(t, 1, 2) + M^+_(t, 1, 3), #<eq:coupling-2> \
    & L_(t, 4) = Q_(t, 4) + M_(t, 2, 4) + M_(t, 3, 4)
    = Q^+_(t, 4) + M^+_(t, 2, 4) + M^+_(t, 3, 4). #<eq:coupling-4>
  $
  Equation~@eq:coupling-1
  follows from @prop:D-greedy-policy#nref(<prop:D-greedy-policy-3>), while
  @eq:coupling-2 and~@eq:coupling-4
  follow from our assumption that the arrivals in both models are coupled.
  Furthermore, given the definition of~$cQ_Gre (D)$ in~@eq:Qgre-D,
  we know that
  only one integer among $Q_(t, 1) + Q_(t, 4)$, $Q_(t, 2)$, and $Q_(t, 3)$
  can be positive,
  for each $t in NN$.

  We now proceed to the induction step.
  Let $t in NN$.
  We now prove that,
  assuming that the inequalities~@eq:coupling-recursion
  are satisfied at time~$t$,
  these inequalities are also satisfied at time $t + 1$.
  We distinguish several cases depending on the value of~$I_t$:
  / Case $I_t = 1$\:: We have directly $M_(t+1, i, j) = M_(t, i, j)$
    and $M^+_(t+1, i, j) = M^+_(t, i, j)$
    for $(i, j) in {(2, 4), (3, 4)}$,
    hence the induction assumption implies
    that~@eq:coupling-recursion-24
    and~@eq:coupling-recursion-43
    hold at time~$t+1$.
    Since the policy~$Phi$ is greedy,
    we only have three mutually-exclusive cases:
    / Case $Q_(t, 2) >= 1$\:: The class-1 item is matched
      with a class-2 item already present, and we obtain
      $M_(t+1, 1, 2) = M_(t, 1, 2) + 1$
      and $M_(t+1, 1, 3) = M_(t, 1, 3)$.
    / Case $Q_(t, 3) >= 1$\:: The class-1 item is matched
      with a class-3 item already present, and we obtain
      $M_(t+1, 1, 2) = M_(t, 1, 2)$
      and $M_(t+1, 1, 3) = M_(t, 1, 3) + 1$.
    / Case $Q_(t, 2) = Q_(t, 3) = 0$\:: The class-1 item is left unmatched,
      and we obtain $M_(t+1, 1, 2) = M_(t, 1, 2)$
      and $M_(t+1, 1, 3) = M_(t, 1, 3)$.
    Since the policy~$Phi_+$ is also greedy,
    we can repeat the same argument
    for the quantities associated with $Phi_+$.
    Combining this observation with~@eq:coupling-1 yields
    $M_(t+1, 1, 2) - M^+_(t+1, 1, 2) = M_(t, 1, 2) - M^+_(t, 1, 2)$
    and $M_(t+1, 1, 3) - M^+_(t+1,1, 3) = M_(t, 1, 3) - M^+_(t, 1, 3)$.
    Hence, the induction assumption implies directly that
    @eq:coupling-recursion-12 and @eq:coupling-recursion-13
    are satisfied at time $t+1$.
  / Case $I_t = 2$\:: We have directly $M_(t+1, i, j) = M_(t, i, j)$
    and $M^+_(t+1, i, j) = M^+_(t, i, j)$
    for $(i, j) in {(1, 3), (3, 4)}$,
    hence the induction assumption implies
    that~@eq:coupling-recursion-13
    and~@eq:coupling-recursion-43
    hold at time~$t+1$.
    Proving that~@eq:coupling-recursion-12 and~@eq:coupling-recursion-24
    also hold at time~$t+1$ is more intricate,
    and we will distinguish three mutually-exclusive cases
    depending on the values of $Q_(t, 1)$, $Q_(t, 4)$,
    $Q^+_(t, 1)$, and $Q^+_(t, 4)$:
    / Case $Q^+_(t, 1) + Q^+_(t, 4) = 0$\:: Under both policies,
      the class-2 item is either matched
      with a class-3 item or added to the queue.
      In particular, we obtain
      $M_(t+1, i, j) = M_(t, i, j)$
      and $M^+_(t+1, i, j) = M^+_(t, i, j)$
      for $(i, j) in {(1, 2), (2, 4)}$,
      so that~@eq:coupling-recursion-12
      and~@eq:coupling-recursion-24
      are again satisfied at time~$t+1$
      thanks to the induction assumption.
    / Case $Q^+_(t, 1) + Q^+_(t, 4) >= 1$\:: We again subdivide this case into three mutually-exclusive cases:
      / Case $Q^+_(t, 1) >= 1$ and $Q^+_(t, 4) >= 1$\:: We have $M^+_(t+1, 1, 2) = M^+_(t, 1, 2) + 1$
        and $M^+_(t+1, 2, 4) = M^+_(t, 2, 4)$
        by definition of the policy~$Phi_+$,
        while for the policy~$Phi$ we only know that
        $M_(t+1, 1, 2) in {M_(t, 1, 2), M_(t, 1, 2) + 1 }$
        and $M_(t+1, 2, 4) in {M_(t, 2, 4), M_(t, 2, 4) + 1 }$.
        We can verify
        that~@eq:coupling-recursion-12
        and~@eq:coupling-recursion-24
        hold at time~$t + 1$
        thanks to the induction assumption.
      / Case $Q^+_(t, 1) = 0$ and $Q^+_(t, 4) >= 1$\:: By greediness, the policy~$Phi_+$
        matches the incoming class-2 item with a class-4 item,
        and we obtain $M^+_(t+1, 1, 2) = M^+_(t, 1, 2)$
        and $M^+_(t+1, 2, 4) = M^+_(t, 2, 4) + 1$.
        If the policy~$Phi$ makes the same decision,
        then we also have $M_(t+1, 1, 2) = M_(t, 1, 2)$
        and $M_(t+1, 2, 4) = M_(t, 2, 4) + 1$,
        hence~@eq:coupling-recursion-12
        and~@eq:coupling-recursion-24
        hold at time~$t + 1$
        thanks to the induction assumption.
        Otherwise, the policy~$Phi$ matches the class-2 item
        with a class-1 item,
        meaning that $M_(t+1, 1, 2) = M_(t, 1, 2) + 1$
        and $M_(t+1, 2, 4) = M_(t, 2, 4)$.
        Importantly, this is only possible if $Q_(t, 1) >= 1$.
        We now prove~@eq:coupling-recursion-12
        and~@eq:coupling-recursion-24 as follows:
        - Proving~@eq:coupling-recursion-12
          boils down to proving
          $M^+_(t, 1, 2) >= M_(t, 1, 2) + 1$.
          We have successively:
          #nonum($
            M^+_(t, 1, 2) - M_(t, 1, 2)
            = (Q_(t, 1) - Q^+_(t, 1))
            + (M_(t, 1, 3) - M^+_(t, 1, 3))
            >= 1 + 0 = 1,
          $)
          where the equality follows from~@eq:coupling-2
          and the inequality follows from the induction assumption
          and the fact that
          $Q_(t, 1) >= 1$ and $Q^+_(t, 1) = 0$.
        - Proving~@eq:coupling-recursion-24
          boils down to proving
          $M^+_(t, 2, 4) + 1 <= M_(t, 2, 4)$.
          We have successively
          #nonum($
            M_(t, 2, 4)
            - M^+_(t, 2, 4)
            &= (Q^+_(t, 4) - Q_(t, 4)) + (M^+_(t, 3, 4) - M_(t, 3, 4))
            >= 1 + 0 = 1,
          $)
          where the equality follows from~@eq:coupling-4
          and the inequality follows from the induction assumption
          and the observation that
          $Q^+_(t, 4) - Q_(t, 4) = Q_(t, 1) - Q^+_(t, 1) >= 1$.
        Intuitively, the only way that an incoming class-2 item
        is matched at time~$t$
        with a class-1 item under the policy~$Phi$
        and with a class-4 item under the policy~$Phi_+$
        is if, in the past,
        the policy~$Phi_+$ had made one more match along edge~${1,2}$
        and one less match along edge~${2,4}$
        compared to the policy~$Phi$.
      / Case $Q^+_(t, 1) >= 1$ and $Q^+_(t, 4) = 0$\:: This case is symmetrical to the previous case.
  / Case $I_t = 3$\:: This case is symmetrical to the case $I_t = 2$.
  / Case $I_t = 4$\:: This case is symmetrical to the case $I_t = 1$.
]

@prop:D-greedy-kernel can be interpreted as follows.
Intuitively, the kernel coordinate~$alpha$
given in~@eq:diamond
(also shown in @fig:diamond)
acts like a slider that determines how much
edges ${1, 2}$ and ${3, 4}$ are (dis)favored
compared to edges ${1, 3}$ and ${2, 4}$
on the long run.
Remarkably, @prop:D-greedy-kernel shows
that the greedy policy that favors
edges ${1, 2}$ and ${3, 4}$
(resp. ${1, 3}$ and ${2, 4}$)
the most _in the long run_
is also the policy that favors
these edges the most _in the short run_.
This result is proved by a coupling argument.
In addition, @prop:D-greedy-kernel
uses the lower bound~@eq:diamond-greedy-ineq-2
in @prop:D-greedy-edge to prove that,
in the limit as~$beta -> +infinity$,
all greedy policies yield the same matching-rate vector.

Taken together,
#cref(<prop:D-greedy-kernel-1>, <prop:D-greedy-kernel-2-3>)
in @prop:D-greedy-kernel show that,
as $beta -> +infinity$,
the interval~$La_Gre$ becomes reduced to a single point $alpha = 0$,
meaning that all greedy policies
yield the same vector of matching rates,
with edge coordinates
$mu = (2 lambda_1 macron(lambda)_2, 2 lambda_1 macron(lambda)_3, beta,
2 macron(lambda)_2 lambda_4, 2 macron(lambda)_3 lambda_4)$.
The rationale behind this result is the following.
In the regime where $beta = mu_(2,3) -> +infinity$,
we see in~@eq:diamond that
the arrival rates of classes~2 and~3 become large
compared to those of classes~1 and~4.
As a result, items of classes~1 and~4 are matched (almost) always immediately,
and unmatched items belong to either class~2 or class~3 (but not both at the same time).
In the proof of @prop:D-greedy-kernel#nref(<prop:D-greedy-kernel-2-3>),
this intuition is formalized by taking the limit
of~@eq:diamond-greedy-eq as $beta -> +infinity$, which yields
$p_nothing --> 0$,
$p_2 --> 2 macron(lambda)_2$,
$p_3 --> 2 macron(lambda)_3$, and
$p_(1,4) --> 0$.
In this regime, the greediness of the policy
allows no degree of flexibility
in choosing the class of the item
to which an incoming item is matched,
so the matching rates are unique.

#rem[
  Some quantities in @prop:D-greedy-kernel are functions of
  the matching rate~$beta = mu_(2, 3)$,
  but this dependency is kept implicit to simplify notation.
  In particular, the intervals
  $Lann$ and $Lap$ do #emph[not] depend on~$beta$,
  but the interval~$La_Gre$
  and the coordinates~$alpha_+$ and~$alpha_-$ do.
]

#paragraph[Numerical results.]
To illustrate @prop:D-greedy-kernel,
@fig:diamond-curve shows a symmetric example
with $lambda_1 = macron(lambda)_2 = macron(lambda)_3 = lambda_4 = 1/4$.
The figure compares $Lann$ and $La_Gre$
with the bounds~@eq:diamond-greedy-ineq-2#[--]@eq:diamond-greedy-ineq-1
(converted in the kernel coordinates) and the limit $alpha = 0$.
Each point forming the shape of $Pi_Gre = [alpha_-, alpha_+]$
is obtained by running
a simulation consisting of $10^10$ steps
(as specified in @sec:numerical-results).
As announced by @prop:D-greedy-kernel,
$La_Gre$ becomes reduced to a single point $alpha = 0$
when $beta -> +infinity$.
We also notice that the bounds~@eq:diamond-greedy-ineq-2#[--]@eq:diamond-greedy-ineq-1
are not tight when $beta$ is small
(in the sense that the difference between $alpha_+$ and the upper-bound is no longer negligible compared to the difference between $alpha_+$ and the boundary $2 min(lambda_1 macron(lambda)_3, macron(lambda)_2 lambda_4)$ of $Pi_(>=0)$),
while at the same time
$alpha_+$ and $alpha_-$ become arbitrarily close to the borders of $Lann$
when $beta$ tends to zero
(which does not contradict the fact
that $La_Gre$ is a strict subset of~$Lann$ as long as $beta > 0$).
The gap between $La_Gre$
and the bounds~@eq:diamond-greedy-ineq-2#[--]@eq:diamond-greedy-ineq-1
comes from the fact that,
to obtain the lower bounds for~$p_1$ and~$p_4$ in~@eq:diamond-greedy-ineq-1,
we neglected the case where there are both class-1 and class-4 unmatched items,
and this case is not negligible when $beta$ is small.

#figure(
  include "../figures/diamond_10.typ",
  kind: image,
  caption: [Evolution of $La_Gre$ as a function of $beta$ in the diamond problem~@eq:diamond with $lambda_1 = macron(lambda)_2 = macron(lambda)_3 = lambda_4 = 1/4$. For each $beta$, $La_Gre$ is estimated by simulating the model $(D, lambda, Phi_+)$ and leveraging the symmetry of the problem. $Lann$ and other bounds are displayed for comparison. All results are expressed in kernel coordinates.],
) <fig:diamond-curve>

=== Proof of @prop:greedy-fish (fish matching problem) and discussion. <app:greedy-fish>

We consider a matching problem, which we call the Fish problem,
for which $La_Gre = Lap$.
The Fish matching problem is defined as follows:
#aligned-eq(<eq:fish>)[$
  V &= {1, 2, 3, 4, 5, 6}, \
  E &= { {1,2}, {1,3}, {2,3}, {3,4}, {3, 6}, {4,5}, {5,6} }, \
  lambda &= (4, 4, 3, 2, 3, 2), \
  cB &= { (0, 0, 0, 1, -1, -1, 1) }, \
  mu^compose &= inline((3, 1, 1, 1/2, 1/2, 3/2, 3/2)), \
  mu &= inline((3, 1, 1, 1/2 + alpha, 1/2 - alpha, 3/2 - alpha, 3/2 + alpha)),
  quad alpha in RR.
$]
The general solution~$mu$ given in~@eq:fish
is shown in @fig:fish.
We can verify by a direct inspection that
this matching problem is stabilizable and that
$Lann = [-1/2, 1/2]$ in kernel coordinates.
The kernel coordinate $alpha$ acts like a slider
that is positive (resp. negative)
if matches along edges ${3, 4}$ and ${5, 6}$
are more (resp. less) frequent than
matches along edges ${3, 6}$ and ${4, 5}$.

#repeated(<fig:fish>, caption: [Generic solution to~@eq:system~in the Fish matching problem of~@eq:fish with $lambda=(4,4,3,2,3,2)$.])[
  #graph({
    let P = place-nodes(((2, 1, -90), (3, 1, -30), (4, 3, 30), (5, 4, -30), (6, 3, -30)), d: 2, scale: .8)
    nodes(P)
    edge(P, 1, 2, label: $3$, side: "left")
    edge(P, 1, 3, label: $1$, side: "above", sloped: true)
    edge(P, 2, 3, label: $1$, side: "above", sloped: true)
    edge(P, 3, 4, label: $1/2 + alpha$, side: "above", sloped: true)
    edge(P, 4, 5, label: $3/2 - alpha$, side: "above", sloped: true)
    edge(P, 5, 6, label: $3/2 + alpha$, side: "above", sloped: true)
    edge(P, 3, 6, label: $1/2 - alpha$, side: "above", sloped: true)
  })
] <fig:fish-app>

To prove @prop:greedy-fish, we build two families of stable greedy policies,
denoted by $(Phi^+_k)_(k in NN)$ and $(Phi^-_k)_(k in NN)$,
such that $lim_(k -> +infinity) alpha(Phi^+_k) = 1/2$
and $lim_(k -> +infinity) alpha(Phi^-_k) = -1/2$.
The conclusion then follows from the convexity of the set $La_Gre$
(@prop:greedypositive).
We focus on the family $(Phi^+_k)_(k in NN)$,
as the family $(Phi^-_k)_(k in NN)$ is symmetrical
(in the sense that it suffices to exchange classes~4 and~6).

The family $(Phi^+_k)_(k in NN)$ is defined as follows.
Let $Phi^+_infinity$ denote the #gls("hrf") policy
where edges have the following decreasing reward order:
${1, 3}$, ${2, 3}$, ${3, 4}$, ${5, 6}$,
followed by all other edges in an arbitrary order.
#subfig(
  columns: (1fr,),
  figure(fish-policy($1^"st"$, $2^"nd"$, $3^"rd"$, $4^"th"$),
    caption: [Policy~$Phi^+_infinity$,
    followed by policy~$Phi^+_k$ when the total queue length $sum_i Q_i$
    is at most~$k-1$]),
  figure(fish-policy($3^"rd"$, $2^"nd"$, $1^"st"$, $4^"th"$),
    caption: [Policy~$Phi^+_0$,
    followed by policy~$Phi^+_k$ when the total queue length $sum_i Q_i$
    is at least~$k$]),
  caption: [#Gls("hrf") (greedy) policies considered in the Fish matching problem of~@eq:fish.],
  label: <fig:fish-policies>,
)
Let $Phi^+_0$ denote the #gls("hrf") policy
where edges have the following decreasing reward order:
${3, 4}$, ${2, 3}$, ${1, 3}$, ${5, 6}$,
followed by all other edges in an arbitrary order.
The important point is that both policies prioritize edges ${3, 4}$ and ${5, 6}$ over edges ${3, 6}$ and ${4, 5}$ (with the hope that this leads to a high~$alpha$),
but that $Phi^+_infinity$ gives higher priority to the "tail" of the fish, while $Phi^+_0$ gives higher priority to the "trunk".
Now, for each $k in NN$, $Phi^+_k$ is the deterministic size-based policy that follows $Phi^+_infinity$ when the total queue length is at most $k - 1$
and $Phi^+_0$ when it is at least~$k$
(that is, $Phi^+_k (q, i) = Phi^+_infinity (q, i)$ if $sum_i q_i <= k - 1$
and $Phi^+_k (q, i) = Phi^+_0 (q, i)$ if $sum_i q_i >= k$).

The rationale behind this definition is as follows.
According to~@eq:fish,
$alpha$ is maximal (i.e., equal to $1/2$) when
$mu_(3, 4)$ is equal to~1 and $mu_(3, 6)$ is equal to~0.
If we allow #emph[non-]greedy policies,
$alpha = 1/2$ can be achieved by merely applying
the edge-filtering variant of #gls("ml")
(or any maximally-stable policy)
on the bijective subgraph of~$G$
obtained by eliminating edge~${3, 6}$,
that is, by _never_ performing a match between classes~3 and~6.
As we will see,
the family $(Phi^+_k)_(k in NN)$ of (stable greedy) policies
emulates this (non-greedy) edge-filtering policy
by favoring edge~${3, 4}$ over edge~${3, 6}$
while making the probability that $q_4=0$ arbitrarily small as~$k$ increases.
Roughly speaking, mixing the policies $Phi^+_infinity$ and $Phi^+_0$ lets us control the total queue length: $Phi^+_infinity$ is not stable and lets the system fill up, while $Phi^+_0$ is stable and drains it.
All in all, $Phi^+_k$ keeps the total queue length around~$k$; and in the build-up mode the total grows only through~$q_4$ (the other queues stay tight), so a large total means a large~$q_4$,
so that the probability that~$q_4 = 0$ is low when~$k$ is large.
In the limit,
$q_4$ is always positive, so that
the class-3 items that are not matched with classes~1 or~2
are drained by class~4 (while class~6 is matched only with class~5),
so that $mu_(3, 4)(Phi^+_k)$ tends to~1
and $mu_(3, 6)(Phi^+_k)$ tends to~0 as $k -> infinity$.

_Outline of the proof._
We prove @prop:greedy-fish for the family $(Phi^+_k)$ in four steps.
_(i)~Reduction_ (@prop:fish-reduction): since edge ${3,6}$ is the
least preferred of class~3 under both modes, a match on ${3,6}$ can occur only
when $Q_4=0$, so $alpha(Phi^+_k) >= 1/2-5 thin P(Q_(k,4)=0)$; it therefore
suffices that $Phi^+_k$ be stable and that $P(Q_(k,4)=0)->0$.
_(ii)~Stability_ (@prop:fish-stability): the sum threshold makes
$Phi^+_k$ agree with the base policy $Phi^+_0$ outside the _finite_ set
${N<k}$, where $N=sum_i Q_i$; it is therefore enough to stabilize $Phi^+_0$,
which we do by dominating the queues, one group at a time, by $k$-independent
queues that do not see the threshold.
_(iii)~Idle periods_: when $Q_4=0$ the threshold plays no role, so the mean
time until $Q_4$ becomes positive again is bounded by a constant $C_0$ free
of~$k$ (@prop:fish-tail).
_(iv)~Busy periods_ (@lem:fish-firstpassage): while $N$ stays below the
threshold, class~4 is essentially the only queue being fed, so the system must
climb about~$k$ steps before the threshold releases it; a nonlinear Lyapunov
function shows it does so before $Q_4$ empties, which forces the mean busy period
to grow like~$k$. Short idle periods against busy periods of length $tilde.op k$ leave
only an $O(1\/k)$ fraction of time with $Q_4=0$, which by~(i) sends
$alpha(Phi^+_k)$ to~$1/2$.

Throughout we use that, under any greedy policy started from the empty state, the
set of non-empty classes is an independent set of~$G$; for the Fish this forces
$Q_3=Q_5=0$ whenever $Q_4>0$ or $Q_6>0$, and at most one of $Q_1,Q_2$ positive. We
write $N=sum_i Q_i$ for the total number of waiting items and, inside the
analysis of a fixed policy, abbreviate $Q_(k,i)$ to $Q_i$.

#prop(name: [Reduction])[
  If $Phi^+_k$ is stable for every $k in NN$ and $P(Q_(k,4)=0)->0$ as
  $k->infinity$, then $La_Gre=Lap$ for the Fish problem.
] <prop:fish-reduction>
#proof[
  A match on edge ${3,6}$ occurs either when a class-3 arrival matches~6, which,
  as ${3,6}$ is class~3's least-preferred edge, requires
  $Q_(k,1)=Q_(k,2)=Q_(k,4)=0$ and $Q_(k,6)>0$, or when a class-6 arrival
  matches~3, which, as class~6 prefers ${5,6}$, requires $Q_(k,5)=0$ and
  $Q_(k,3)>0$. Hence
  #nonum($
    mu(Phi^+_k)_(3, 6)
    &= lambda_3 thin P(Q_(k,1)=Q_(k,2)=Q_(k,4)=0, thin Q_(k, 6) > 0)
    +lambda_6 thin P(Q_(k, 3) > 0, thin Q_(k, 5) = 0) \
    &<= (lambda_3 + lambda_6) thin P(Q_(k, 4) = 0),
  $)
  because the first event is contained in ${Q_(k,4)=0}$ and, since $3$ and~$4$
  are adjacent, greediness forbids simultaneous class-3 and class-4 backlogs, so
  ${Q_(k,3)>0} subset.eq {Q_(k,4)=0}$. As
  $mu(Phi^+_k)_(3,6)=1/2-alpha(Phi^+_k) >= 0$ and
  $lambda_3+lambda_6=5$, this gives
  $1/2-5 thin P(Q_(k,4)=0) <= alpha(Phi^+_k) <= 1/2$, so $P(Q_(k,4)=0)->0$
  forces $alpha(Phi^+_k)->1/2$. The transposition $4<->6$ is
  an automorphism of the Fish preserving~$lambda$ (it swaps the edges
  ${3,4}<->{3,6}$ and ${4,5}<->{5,6}$ and fixes
  $1,2,3,5$) and sends $alpha|->-alpha$; the image family $Phi^-_k$ is thus
  greedy, stable, and satisfies $alpha(Phi^-_k)->-1/2$. Since $La_Gre$ is
  convex (@prop:greedypositive) and contains points converging to
  $plus.minus 1/2$, it contains $(-1/2,1/2)=Lap$; the reverse inclusion is
  immediate, so $La_Gre=Lap$.
]

#lem(name: [Class~6 never destabilizes])[
  For every $k in NN$, in stationary regime,
  $P(Q_(k, 6) = 0) >= 1-lambda_6\/lambda_5 = 1/3$.
] <lem:fish-class6>
#proof[
  Whenever $Q_6>0$ we have $Q_3=Q_5=0$, so a class-6 arrival finds its neighbours
  $3,5$ empty and joins the queue: $Q_6$ increases only at a sub-collection of the
  class-6 arrival epochs, of total rate at most~$lambda_6$. A class-5 arrival
  prefers edge ${5,6}$, hence matches~6 whenever $Q_6>0$: $Q_6$ decreases at
  every class-5 epoch while $Q_6>0$, of rate at least~$lambda_5$. Coupling $Q_6$
  with an $M\/M\/1$ queue~$Y$ of arrival rate $lambda_6$ and service rate
  $lambda_5$, driven by the same class-6 and class-5 arrival clocks, yields
  $Q_6(t) <= Y(t)$ for all $t$ from $Q_6(0)=Y(0)=0$. As $lambda_6<lambda_5$, the
  queue~$Y$ is positive recurrent with $P(Y=0)=1-lambda_6\/lambda_5=1/3$, and
  ${Y=0} subset.eq {Q_6=0}$.
]

#lem(name: [Drift of $Q_4+Q_6$])[
  Set $S=Q_4+Q_6$. On the event ${Q_4>0}$ the generator drift of~$S$ is
  piecewise constant and does not depend on~$Q_6$:
  #nonum($
    (cA S)(Q)=
    cases(
      & +1\, quad && N <= k-1#math-text[ and ]paren.l Q_1>0#math-text[ or ]Q_2>0 paren.r\,,
      & -2\, quad &&#math-text[otherwise, i.e. ]N >= k#math-text[ or ]Q_1=Q_2=0.,
    )
  $)
] <lem:fish-Sdrift>
#proof[
  When $Q_4>0$ we have $Q_3=Q_5=0$, so class-4 and class-6 arrivals both queue,
  contributing $+lambda_4$ and $+lambda_6$ to the drift of~$S$. A class-5 arrival
  prefers edge ${5,6}$ and so matches~6 if $Q_6>0$ and otherwise~4; in both cases
  it removes one unit of~$S$, contributing $-lambda_5$. A class-3 arrival removes
  one unit of~$S$ (by matching~4) exactly when it does not match a waiting class~1
  or~2: always in the high mode ($N >= k$), and only when $Q_1=Q_2=0$ in the low
  mode. With $lambda=(4,4,3,2,3,2)$ this gives $lambda_4+lambda_6-lambda_5=1$,
  reduced by a further $lambda_3=3$ whenever class~3 matches~4, which is the two
  stated values.
]

The positive value $+1$ occurs precisely in the low mode with a class-1 or class-2
backlog present, that is, in the regime the policy occupies while it builds $N$ up
towards the threshold; this is the drift that will make the busy period long. We
first record that the family is stable.

#prop(name: [Stability of the greedy family])[
  For every $k in NN$ the matching model $(G,lambda,Phi^+_k)$ is stable.
] <prop:fish-stability>
#proof[
  By construction $Phi^+_k$ applies the order of $Phi^+_0$ at every state with
  $N >= k$ and differs from $Phi^+_0$ only on the finite set ${N<k}$. This is the
  one property for which the sum threshold is needed: a threshold on $Q_4$ alone
  would leave the two policies differing on the infinite set ${Q_4<k}$. Now
  $Phi^+_k$ and $Phi^+_0$ have identical transition rates outside the finite set
  ${N<k}$, which contains the empty state; and, under $Phi^+_0$, every state
  reaches ${N<k}$ in finite mean time, because $Phi^+_0$ is positive recurrent
  (shown below) and ${N<k}$ contains~$nothing$. Since the two chains coincide
  off ${N<k}$, the chain under $Phi^+_k$ returns to ${N<k}$ in finite mean time
  as well; as ${N<k}$ is finite and the chain is irreducible, $Phi^+_k$ is
  positive recurrent. It therefore suffices to prove that the base policy $Phi^+_0$
  is positive recurrent.

  Under $Phi^+_0$ class~3 always prefers edge ${3,4}$. We bound the queues one
  group at a time, _without assuming stability_, and then combine the bounds by
  a coupling on a common family of arrival clocks. Recall that whenever $Q_4>0$ we
  have $Q_3=Q_5=0$ and at most one of $Q_1,Q_2$ positive; set $b=Q_1+Q_2$.

  _Queue~$4$._ On ${Q_4 >= 1}$ a class-4 arrival finds $3,5$ empty and joins
  the queue (rate $lambda_4=2$), while class~3 matches~4 (rate $lambda_3=3$) and
  class~5 matches~4 when $Q_6=0$; the up-rate is~$2$ and the down-rate is at
  least~$3$, both independent of~$b$. Driving $Q_4$ and an $M\/M\/1(lambda_4,lambda_3)
  =M\/M\/1(2,3)$ queue~$Y$ by the same class-3 and class-4 clocks gives $Q_4(t) <=
  Y(t)$ for all~$t$, with ${Y=0} subset.eq {Q_4=0}$ and $P(Y=0)=1-2/3=1/3$.

  _Queues $3,5,6$._ Queue~6 is dominated by $M\/M\/1(lambda_6,lambda_5)$ as in
  @lem:fish-class6. When $Q_3>0$, both class-1 and class-2 arrivals match~3
  (edges ${1,3},{2,3}$ are their top priority under $Phi^+_0$), so $Q_3$ has
  up-rate at most $lambda_3=3$ and down-rate at least $lambda_1+lambda_2=8$
  regardless of the queues $Q_1,Q_2$, whence $Q_3 scripts(<=)_upright("st") Y_3$ for $Y_3 tilde.op M\/M\/1(3,8)$. Queue~5 lives on
  ${Q_4=Q_6=0}$, where its up-rate is $lambda_5=3$ and its down-rate is
  $lambda_6+lambda_4 bold(1){Q_3=0}=2+2 dot.op bold(1){Q_3=0}$ (class~6 always
  matches~5, and class~4 matches~5 when $Q_3=0$). Since ${Y_3=0} subset.eq {Q_3=0}$,
  $Q_5$ is dominated by the queue of arrival rate~$3$ and service rate
  $2+2 dot.op bold(1){Y_3=0}$ modulated by the autonomous~$Y_3$; as
  $P(Y_3=0)=1-3/8=5/8$, its arrival rate~$3$ is below the mean service rate
  $2+2 dot.op 5/8=13/4$, so it is positive recurrent (again
  by~@loynes1962) and $Q_5$ is tight. None of these three queues feeds back
  into~$b$ or~$Q_4$.

  _Queues $1,2$._ On ${b >= 1}$ an unmatched class-1 or class-2 arrival
  raises~$b$ (rate $4$), a class-1 or class-2 arrival matched to the other class
  lowers it (rate $4$), and class~3 clears one of $1,2$ exactly when $Q_4=0$ (rate
  $lambda_3=3$); the net drift of~$b$ is $-3 dot.op bold(1){Q_4=0}$. Since
  ${Y=0} subset.eq {Q_4=0}$, the extra service is present whenever $Y=0$; couple
  $b$ with $tilde(b)$ of up-rate~$4$ and down-rate $4+3 dot.op bold(1){Y=0}$ over the
  autonomous chain~$Y$, so that $b(t) <= tilde(b)(t)$. The pair $(tilde(b),Y)$ admits
  the _exact_ Lyapunov function $V=tilde(b)+Y$: the linear function $g(Y)=Y$
  solves the phase Poisson equation, $cA_Y thin Y=lambda_4-lambda_3 bold(1){Y >= 1}=-1+3 dot.op bold(1){Y=0}$, so
  #nonum($
    cA(tilde(b)+Y)=-3 dot.op bold(1){Y=0}
    +lr((-1+3 dot.op bold(1){Y=0}), size: #120%)=-1 wide "on" {tilde(b) >= 1}
  $)
  (while on the boundary ${tilde(b)=0}$ the drift is $3+3 dot.op bold(1){Y=0}$).
  This exact drift identifies $tilde(b)$ as an $M\/M\/1$ queue of arrival rate~$4$ whose
  service rate $4+3 dot.op bold(1){Y=0}$ is modulated by the autonomous,
  positive-recurrent chain~$Y$: its arrival rate is strictly below the
  time-stationary mean service rate $4+3 thin P(Y=0)=5$, since $P(Y=0)=1/3$, so
  $tilde(b)$ is positive recurrent by the stability criterion for a queue in a
  stationary ergodic environment @loynes1962. (The additive drift alone does
  not close this, as the drift is positive on the infinite boundary ${tilde(b)=0}$;
  what makes $tilde(b)$ stable is the negative _mean_ drift the identity
  exhibits.) Hence $b scripts(<=)_upright("st") tilde(b)$ is tight.

  _Combining._ Building all five dominators (namely $Y$ for $Q_4$, the
  $M\/M\/1(2,3)$ for $Q_6$, the $M\/M\/1(3,8)$ for $Q_3$, the nested chain for $Q_5$, and
  $tilde(b)$ for $b >= Q_1,Q_2$) on the same arrival clocks as~$Q$ gives the pathwise
  bound $Q_i (t) <= D_i (t)$ for each coordinate. Each dominator is positive recurrent,
  hence tight, so the marginals $Q_i (t)$, and therefore $Q(t)$, are tight uniformly
  in~$t$. The chain has constant total jump rate $sum_i lambda_i=18$, so it is
  non-explosive, and it is irreducible on the communicating class of the empty state;
  a non-explosive irreducible chain on a countable state space whose time-marginals
  are tight is positive recurrent, since a transient or null-recurrent chain would
  spend an asymptotically vanishing fraction of time in every finite set,
  contradicting tightness @srikantbook. Hence $Phi^+_0$, and with it every
  $Phi^+_k$, is positive recurrent.
]

We now turn to the tail bound. Its heart is a lower bound, uniform in~$k$, on the
mean length of a busy period of class~4 started from a state with a moderate total
backlog.

#lem(name: [Uniform first-passage bound])[
  Let $Q(dot.op)$ evolve under $Phi^+_k$ from a state~$x$ with $Q_4=1$ and $N(x) <=
  k\/2$, and let $T_+$ be the first time at which $Q_4$ returns to~$0$. There is a
  constant $c>0$, independent of~$k$, such that
  $bb(E)_x lr([T_+]) >= c thin k$ for every $k >= 51$ and every such starting
  state.
] <lem:fish-firstpassage>
#proof[
  While $Q(dot.op)$ stays in the band $B_k={Q_4 >= 1, space N <= k-1}$ the policy acts as
  $Phi^+_infinity$; there $Q_3=Q_5=0$, $Q_1 Q_2=0$, and, writing $b=Q_1+Q_2$, $Q_4$ is
  a skip-free birth-death process with up-rate~$2$ and down-rate
  $d(b,Q_6)=3 thin bold(1){b=0}+3 thin bold(1){Q_6=0}$ modulated by the autonomous,
  $k$-independent birth-death chains $b$ and $Q_6$, no arrival changing two of
  $Q_4,b,Q_6$.

  Set $Phi=Q_4-c_1 rho^(thin b)-c_2 rho^(thin Q_6)$ with $rho=0.95$, $c_1=5.4$,
  $c_2=19.6$, and write $x_0=c_1(1-rho)=0.27$, $y_0=c_2(1-rho)=0.98$,
  $A_0=7-4 rho=3.2$, $B_0=3-2 rho=1.1$. Since no arrival moves two of $Q_4,b,Q_6$, the
  generator splits over the three coordinates, and on the four regions of the band
  #nonum($
    cA Phi=
    cases(
      & 2-x_0 A_0 rho^(thin b-1)-y_0 B_0 rho^(thin Q_6-1)\, quad && b >= 1\, space Q_6 >= 1\,,
      & -1+8 x_0-y_0 B_0 rho^(thin Q_6-1)\, quad && b=0\, space Q_6 >= 1\,,
      & -1+2 y_0-x_0 A_0 rho^(thin b-1)\, quad && b >= 1\, space Q_6=0\,,
      & -4+8 x_0+2 y_0\, quad && b=0\, space Q_6=0.,
    )
  $)
  Each case increases in $b$ and in $Q_6$ (as $rho<1$), so its minimum sits at the
  corner $b=Q_6=1$ (resp. $b=0$ or $Q_6=0$), giving the four values $0.058$, $0.082$,
  $0.096$, $0.12$; hence
  #nonum($
    cA Phi >= delta:=0.058>0 wide "on" B_k,
  $)
  independently of~$k$ and of the magnitude of~$Q_4$. A single transition changes
  $Phi$ by at most~$1$ in absolute value, and the total transition rate is
  $sum_i lambda_i=18$ at every state. Let $V=e^(-theta Phi)$ with $theta=0.006$.
  From $e^(-u) <= 1-u+1/2 u^2 e^(|u|)$ applied to $u=theta thin Delta_i Phi$,
  #nonum($
    cA V=V sum_i lambda_i lr((e^(-theta thin Delta_i Phi)-1), size: #120%)
    <= V lr((-theta delta+9 theta^2 e^theta), size: #120%)<0,
  $)
  because $9 theta e^theta=0.0543<0.058=delta$; so $V$ is a bounded nonnegative
  supermartingale on the band.

  Let $tau_0$ be the first time $Q_4=0$ and $tau_upright("hi")$ the first time
  $N=k$; on $[0,tau_0 and tau_upright("hi"))$ the chain stays in~$B_k$. On
  ${Q_4=0}$ we have $Phi in [-(c_1+c_2),0]=[-25,0]$, hence $V >= 1$; at any state
  with $Q_4=26$ (a level free of~$k$, chosen above $c_1+c_2=25$) we have $Phi >= 1$
  for every phase, so $V <= e^(-theta)$. From $Q_4=1$, twenty-five successive
  class-4 arrivals raise $Q_4$ to~$26$ without changing $b$ or $Q_6$, hence raising
  $N$ by~$25$; since $N(x) <= k\/2$ and $25<k\/2$ for $k >= 51$, these steps remain in
  the band, and they occur with probability at least $(lambda_4\/18)^25=(1\/9)^25$.
  Optional stopping of~$V$ at $tau_0 and tau_upright("hi")$ from $Q_4=26$ gives
  $P(tau_0<tau_upright("hi") divides Q_4=26) <= e^(-theta)$, so
  #nonum($
    q:=P lr((tau_upright("hi")<tau_0), size: #120%) >= (1\/9)^25 lr((1-e^(-theta)), size: #120%)>0,
  $)
  a bound independent of~$k$ and of the phase.

  Finally $N$ is skip-free: every event changes $N$ by exactly~$plus.minus 1$, an arrival
  either matching (one waiting item leaves) or queueing (one item joins). Hence
  reaching $N=k$ from $N(x) <= k\/2$ requires at least $k\/2$ upward steps of~$N$, so at
  least $k\/2$ transitions. On ${tau_upright("hi")<tau_0}$, of probability at
  least~$q$, the number of transitions before $T_+$ is therefore at least~$k\/2$;
  since the total rate is~$18$ at every state, the holding times are i.i.d.
  $upright("Exp")(18)$ and, by Wald's identity,
  $bb(E)_x lr([T_+]) >= q thin (k\/2)\/18=(q\/36) thin k$. Taking $c=q\/36$ gives the
  claim for every $k >= 51$.
]

#prop(name: [Tail of class~4])[
  $P(Q_(k,4)=0)=O(1\/k)$; in particular $P(Q_(k,4)=0)->0$ as $k->infinity$.
] <prop:fish-tail>
#proof[
  Fix~$k$; by @prop:fish-stability there is a stationary regime. The visits
  of~$Q_4$ to~$0$ split the trajectory into idle sojourns (in ${Q_4=0}$) and busy
  excursions (in ${Q_4 >= 1}$), so, writing $p_k=P(Q_(k,4)=0)$ and letting $T_0,T_+$
  be the sojourn lengths under the Palm measure of these visits,
  #nonum($
    p_k=frac(bb(E)_upright("Palm") lr([T_0]),
    bb(E)_upright("Palm") lr([T_0])+bb(E)_upright("Palm") lr([T_+]))
    <= frac(bb(E)_upright("Palm") lr([T_0]),
    bb(E)_upright("Palm") lr([T_+])).
  $)
  Both crossings are clean: a down-crossing $Q_4 colon 1->0$ leaves $Q_3=Q_5=0$, and
  the matching up-crossing is a class-4 arrival that queues, hence also finds
  $Q_3=Q_5=0$.

  _Idle bound._ On ${Q_4=0}$ class~3 cannot match the absent class~4, so its
  only threshold-sensitive choice is moot and the generator restricted to ${Q_4=0}$
  is the _same in both modes_; the boundary dynamics are thus free of~$k$. From
  any clean state ($Q_3=Q_5=0$) the next of the class-3, class-4, class-5 arrivals is
  a class-4 arrival with probability $lambda_4\/(lambda_3+lambda_4+lambda_5)
  =2\/8=1\/4$, and on that event the class-4 arrival occurs while the state is still
  clean and is therefore an up-crossing; between clean states, $Q_3$ and $Q_5$ return
  to~$0$ in $k$-free bounded mean time, being dominated by the $k$-independent chains
  of @prop:fish-stability. Hence $T_0$ is bounded above, uniformly in the entry
  state and in~$k$, by the first-passage time to an up-crossing in this fixed
  boundary chain, so $bb(E)_upright("Palm") lr([T_0]) <= C_0<infinity$ with
  $C_0$ free of~$k$. As the up-crossing rate equals $lambda_4 thin P(Q_4=0, thin Q_3=Q_5=0)$,
  the renewal-reward identity also reads
  $
    bb(E)_upright("Palm") lr([T_0])
    =frac(1, 2 thin P(Q_3=Q_5=0 divides Q_4=0)) <= C_0, #<equate:revoke> \
    "so" wide
    P(Q_3=Q_5=0 divides Q_4=0) >= frac(1, 2C_0). #<eq:fish-idle>
  $

  _Escape bound._ At an up-crossing $Q_4=1$ with $Q_3=Q_5=0$, so $N=1+b+Q_6$.
  Under the stationary law $b scripts(<=)_upright("st") tilde(b)$ and $Q_6 scripts(<=)_upright("st")
  M\/M\/1(2,3)$ have exponential tails uniform in~$k$
  (#cref(<prop:fish-stability>, <lem:fish-class6>)), so there are $k$-free constants
  $M<infinity$ and $z>1$ with
  $P(b+Q_6 >= m) <= M z^(-m)$ for every~$m$. Let $A={Q_4=Q_3=Q_5=0}$ and let
  $q_k=P_upright("Palm")(N>k\/2)$ be the Palm probability that an up-crossing carries a
  large backlog. Because up-crossings occur at the constant rate $lambda_4$
  throughout~$A$, the Palm entry law is the stationary law conditioned on~$A$; since
  $N=1+b+Q_6$ at an up-crossing, and using
  $P(A)=p_k thin P(Q_3=Q_5=0 divides Q_4=0) >= p_k\/(2C_0)$ from~@eq:fish-idle,
  #nonum($
    q_k=frac(P lr((A inter {b+Q_6> k\/2-1}), size: #120%), P(A))
    <= frac(P(b+Q_6 >= k\/2-1), P(A))
    <= frac(2C_0 M z, p_k) thin z^(-k\/2).
  $)
  By @lem:fish-firstpassage an up-crossing with $N <= k\/2$ has mean busy period
  at least $c thin k$, so
  #nonum($
    bb(E)_upright("Palm") lr([T_+]) >= c thin k thin (1-q_k)
    >= c thin k-frac(2c C_0 M z, p_k) thin k thin z^(-k\/2).
  $)

  _Combining._ Substituting into $p_k <= bb(E)_upright("Palm") lr([T_0])\/
  bb(E)_upright("Palm") lr([T_+]) <= C_0\/
  bb(E)_upright("Palm") lr([T_+])$ and rearranging,
  #nonum($
    c thin k thin p_k-2c C_0 M z thin k thin z^(-k\/2) <= C_0,
    wide "i.e." wide
    p_k <= frac(C_0 lr((1+2c M z thin k thin z^(-k\/2)), size: #120%), c thin k).
  $)
  As $k thin z^(-k\/2)->0$, the numerator tends to~$C_0$, and $p_k=O(1\/k)->0$.
]

Combining #cref(<prop:fish-reduction>, <prop:fish-stability>, <prop:fish-tail>) proves
@prop:greedy-fish: every $Phi^+_k$ is stable and $P(Q_(k,4)=0)->0$, so
$alpha(Phi^+_k)->1/2$; the $4<->6$ symmetry gives
$alpha(Phi^-_k)->-1/2$; and convexity of $La_Gre$ then yields
$La_Gre=(-1/2,1/2)=Lap$.

_On the choice of threshold._
The result does not depend on the exact trigger: any device that keeps $Q_4$
positive with growing probability while preserving greediness would do. We use a
threshold on the total queue length $N$ rather than on $Q_4$ for one reason, made
explicit in @prop:fish-stability: it confines the disagreement with the base
policy $Phi^+_0$ to the finite set ${N<k}$, which turns stability into a finite
perturbation of a single stable policy. A threshold on $Q_4$ produces a numerically
indistinguishable trade-off (see below), but its low-mode region ${Q_4<k}$ is
infinite and its class-4 queue is not autonomous, so the same short proof of
stability does not apply.

#paragraph[Numerical results.]
We corroborate the theorem by exact computation of the stationary distribution,
tractable because greediness confines the support to the independent sets of the
Fish. For the family $(Phi^+_k)$ the exact solve confirms, over the range $0 <=
k <= 20$, that $alpha(Phi^+_k)$ increases towards~$1/2$ (from $0.41$ at $k=0$
to $0.48$ at $k=20$) while $P(Q_(k,4)=0)$ decreases (from $0.73$ to $0.20$) and
$P(Q_(k,6)=0)$ decreases towards~$1/3$ (from $0.68$ to $0.44$), in line with
@lem:fish-class6; the drift of $Q_4+Q_6$ matches @lem:fish-Sdrift at
every reachable state, and the bound $cA Phi >= 0.058$ of
@lem:fish-firstpassage holds throughout the low-mode band. No linear Lyapunov
function certifies the stability of @prop:fish-stability: the drift in the
$Q_1,Q_2$ direction vanishes in the high mode, which is why the argument relies on
stochastic domination and the exact nonlinear corrector rather than a single linear
test.

@perf-fish shows the delay--regret trade-off. The sum-triggered chain becomes
too large to solve exactly at large~$k$, since its support grows in every
coordinate at once; the figure therefore uses the queue-4-triggered variant
$hat(Phi)^+_k$, which switches mode when $Q_4 >= k$ rather than when $N >= k$.
This variant keeps a bounded support in every coordinate except~$Q_4$, so it can be
solved exactly up to $k=128$, and wherever both can be computed it traces a
trade-off numerically indistinguishable from that of $Phi^+_k$. Since the vertex
at $alpha=1/2$ is bijective, we include the delay of the reward-optimal policy
$mles$ for comparison. The regret vanishes as $k->infinity$, at the cost of a
growing class-4 queue and hence a growing delay, exactly as @prop:greedy-fish
predicts.

#figure(
  include "../figures/fish.typ",
  kind: image,
  caption: [Approaching the vertex $alpha=1\/2$ in the Fish graph from @fig:fish with the queue-4-triggered variant $hat(Phi)^+_k$ ($r=(2, 2, 2, 1, -1, 0, 1)$); the reward-optimal policy $mles$ is shown for comparison.],
) <perf-fish>
