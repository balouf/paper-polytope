#import "../template.typ": *
#import "../notation.typ": *

#let bslash = math.class("normal", sym.backslash)
#let big(body) = math.lr(body, size: 1.2em)
#let bigg(body) = math.lr(body, size: 2.4em)
#let Bigg(d) = math.stretch(d, size: 3em)
#let biggm(d) = math.stretch(d, size: 2.4em)
#let Exg(x) = $bb(E) lr([#x], size: #2.4em)$
#let opm = $one^((V^+, V^-))$

= Supplementary material of #fullref(<sec:non-unicyclic>). <app:non-unicyclic>

== Proof of @prop:converging_to_vertex. <app:converging_to_vertex>

We first prove two intermediate results,
#cref(<lemma:stability_generic>, <lemma:positive_delta>),
that will be instrumental in proving
the upper bound for the mean queue length
in @prop:converging_to_vertex.

#lem[
  Consider a matching problem $(G, lambda)$.
  If the #gls("crpg") $delta(G, lambda)$ is positive,
  then the #gls("ml") policy stabilizes $(G, lambda)$, and
  #nonum($ Ex(sum_(i in V) Q_i) <=
    frac(n, 2 delta(G, lambda)) sum_(i in V) lambda_i, $)
  where $Q = (Q_1, dots, Q_n)$ is the steady-state queue-length vector for the Markov chain induced by the #gls("ml") policy.
] <lemma:stability_generic>
#proof[
First note that, since $lambda > 0$, the #gls("ml") policy adapted to $(G, lambda)$ induces an irreducible Markov chain on the state space $cal(Q)_cal(G)$ defined in @eq:Q-greedy. Consider the quadratic test function~$W$ defined on $cal(Q)_cal(G)$ by
#nonum($ W(q) = sum_(i in V) q_i^2,
  quad q in cal(Q)_cal(G). $)
We define the drift of this test function by $Delta W(q) = Ex(W(Q_(t+1)) - W(Q_t) | Q_t = q)$ for each $q in cal(Q)_cal(G)$. Lastly, we let $cI_q = {i in V : q_i > 0}$ denote the support of~$q$, for each $q in cal(Q)_cal(G)$. Now, we simplify the drift under the #gls("ml") policy using the queue evolution recursion given by @eq:Q-rec. For all $q in cal(Q)_cal(G) without {0}$, we have
$ Delta W(q)
  = & bb(E) Bigg(\[) sum_(i in V) lr((Q_(t, i) + one{i = I_t}))^2 one{J_t = bot} #<equate:revoke> \
  & quad class("binary", +) lr((Q_(t, i) - one{i = J_t}))^2 one{J_t != bot} - Q_(t, i)^2 thick biggm(|) thick Q_t = q Bigg(\]), #<equate:revoke> \
  = & bb(E) Bigg(\[) sum_(i in V) one{i = I_t, J_t = bot} + one{i = J_t} #<equate:revoke> \
  & quad class("binary", +) 2 lr((one{i = I_t, J_t = bot} - one{i = J_t})) Q_(t, i) thick biggm(|) thick Q_t = q Bigg(\]), #<equate:revoke> \
  attach(=, t: (a)) & 1 + 2 sum_(i in V) q_i Exg(one{i = I_t, J_t = bot} - one{i = J_t} thick mid(|) thick Q_t = q), #<equate:revoke> \
  attach(=, t: (b)) & 1 + frac(2, sum_(i in V) lambda_i) sum_(i in V) lambda_i q_i - 2 sum_(i in V) q_i Exg(one{i = J_t} thick mid(|) thick Q_t = q), #<equate:revoke> \
  attach(=, t: (c)) & 1 + frac(2, sum_(i in V) lambda_i) sum_(i in V) lambda_i q_i - frac(2, sum_(i in V) lambda_i) sum_(j in V) lambda_j max_(i in V_j) q_i, #<equate:revoke> \
  attach(=, t: (d)) & 1 + frac(2, sum_(i in V) lambda_i) sum_(i in cI_q) lambda_i q_i - frac(2, sum_(i in V) lambda_i) sum_(j in V(cI_q)) lambda_j max_(i in V_j) q_i, #<equate:revoke> \
  attach(<=, t: (e)) & 1 - frac(2 delta(G, lambda), |cI_q| sum_(i in V) lambda_i) sum_(i in cI_q) q_i, #<equate:revoke> \
  = & 1 - frac(2 delta(G, lambda), |cI_q| sum_(i in V) lambda_i) sum_(i in V) q_i, #<equate:revoke> \
  <= & 1 - frac(2 delta(G, lambda), n sum_(i in V) lambda_i) sum_(i in V) q_i. #<eq:neg-drift> $
Here, $(a)$ follows as
#nonum($ sum_(i in V) one{i = I_t, J_t = bot} + sum_(i in V) one{i = J_t} = one{J_t = bot} + one{J_t != bot} = 1. $)
Next, $(b)$ follows as for all $i in V$, we have
#nonum($ q_i Ex(one{i = I_t, J_t = bot} | Q_t = q) &= q_i PP lr({i = I_t, J_t = bot | Q_t = q}), \
  &= q_i PP lr({J_t = bot | Q_t = q, i = I_t}) PP lr({i = I_t | Q_t = q}), \
  &= q_i frac(lambda_i, sum_(i in V) lambda_i) one lr({max_(j in V_i) q_j = 0}) = q_i frac(lambda_i, sum_(i in V) lambda_i). $)
The last equality follows from the fact that the #gls("ml") policy is greedy, which implies that, if $q_i > 0$, then $q_j = 0$ for all $j in V_i$.
Now, $(c)$ follows by using the definition of the #gls("ml") policy. In particular, we have
#nonum($ sum_(i in V) q_i Exg(one{i = J_t} thick mid(|) thick Q_t = q) &= frac(1, sum_(j in V) lambda_j) sum_(j in V) lambda_j sum_(i in V) q_i Exg(one{i = J_t} thick mid(|) thick Q_t = q\, j = I_t)
  \
  &= frac(1, sum_(j in V) lambda_j) sum_(j in V) lambda_j max_(i in V_j) q_i. $)
The equality $(d)$ follows by noting that $cI_q$ is equal to the support of $q$, i.e., we have $cI_q = {i in V : q_i > 0}$. The rest of the paragraph is dedicated to proving~$(e)$. First note that $(e)$ holds trivially when $q = 0$. Now, fix $q in cal(Q)_cal(G) bslash {0}$ and consider the bipartite graph
#nonum($ G_q = G lr((cI_q union V(cI_q), E_q)) quad "with" quad E_q = lr({{i, j} in E : i in cI_q, j in V(cI_q)}). $)
By definition of $delta(G, lambda)$, we have, for each non-empty $cI subset.eq cI_q$,
#nonum($ sum_(i in cI) lambda_i <= sum_(j in V(cI)) lambda_j - delta(G, lambda) = sum_(j in V(cI): \ exists i in cI, {i, j} in E_q) lambda_j - delta(G, lambda), $)
where the equality follows as $V(cI) subset.eq V(cI_q)$, and so, $V(cI) = V(cI) inter {j : exists i in cI, {i, j} in E_q}$ by the definition of $G_q$. Now, the above inequality implies that
#nonum($ sum_(i in cI) lr((lambda_i + frac(delta(G, lambda), |cI_q|))) &<= sum_(i in cI) lambda_i + frac(|cI| delta(G, lambda), |cI_q|) <= sum_(i in cI) lambda_i + delta(G, lambda), \
  &<= sum_(j in V(cI): \ exists i in cI, {i, j} in E_q) lambda_j quad forall cI subset.eq cI_q, thick cI != emptyset. $)
For $cI = emptyset$, the comparison between the leftmost and rightmost sides holds trivially, both sums being zero. So, by the weighted version of Hall's marriage theorem @gregoryhall[Lemma 2.5], there exists $tilde(mu) in RR_(>= 0)^(|E_q|)$ such that
#nonum($ lambda_i + frac(delta(G, lambda), |cI_q|)
  &= sum_(j in V(cI_q): \ {i, j} in E_q) tilde(mu)_(i, j),
  quad forall i in cI_q,
  wide &
  lambda_j
  &>= sum_(i in cI_q: \ {i, j} in E_q) tilde(mu)_(i, j),
  quad forall j in V(cI_q). $)
Using the above, we get
#nonum($ sum_(i in cI_q) lambda_i q_i - sum_(j in V(cI_q)) lambda_j max_(i' in V_j) q_(i') &<= sum_({i, j} in E_q) tilde(mu)_(i, j) lr((q_i - max_(i' in V_j) q_(i'))) - frac(delta(G, lambda), |cI_q|) sum_(i in cI_q) q_i, \
  &<= -frac(delta(G, lambda), |cI_q|) sum_(i in cI_q) q_i, $)
where the last inequality follows as $max_(i' in V_j) q_(i') >= q_i$ for all ${i, j} in E_q$. This completes the proof of~(e).

Now, by @eq:neg-drift we immediately conclude that
#nonum($ Delta W(q) <= -1
  quad "for each " q in cal(Q)_cal(G)
  " such that" quad
  sum_(i in V) q_i >= frac(n sum_(i in V) lambda_i, delta(G, lambda)). $)
Thus, by the Foster--Lyapunov theorem @srikantbook, we conclude from~@eq:neg-drift that the Markov chain under the #gls("ml") policy is positive recurrent. Now, by the moment bound theorem @hajekrandomprocbook[Proposition 6.14], we further conclude that in steady state, we have
#nonum($ Ex(sum_(i in V) Q_i) <= frac(n, 2 delta(G, lambda)) sum_(i in V) lambda_i. $)
This completes the proof of the lemma.
]
Now we turn our attention to studying the #gls("crpg") of $(G', lambda'_epsilon.alt)$. We start by defining additional notation for convenience. Define the set of "positive" nodes by $V^+ = {i^+ : i in V}$ and the set of "negative" nodes by $V^- = {i^- : i in V}$.  Let $bb(I)_(G')$ be the set of all independent sets in $G'$.
Note that each independent set~$cI in bb(I)_(G')$ can be uniquely written as $cI = J^- union K^+$
where $J^- = cI inter V^-$ and $K^+ = cI inter V^+$ (with at least one of them non-empty).
Observe that $J in {emptyset} union bb(I)_G$ and~$K in {emptyset} union bb(I)_(G^star)$. Now, we lower bound the #gls("crpg") of the augmented graph in the following lemma. In particular, combining the following lemma
with @prop:stability-region-form implies that $(G', lambda'_epsilon.alt)$ is stabilizable whenever $(G, lambda)$ is.

#lem[
  For the augmented problem $(G', lambda'_epsilon.alt)$, we have
  #nonum($ delta(G', lambda'_epsilon.alt) >= min lr({epsilon.alt min_(i in V) lambda_i + delta(G^star, lambda), (1 - epsilon.alt) min_(i in V) lambda_i + delta(G^star, lambda), delta(G, lambda)}). $)
] <lemma:positive_delta>
#proof[
Consider a non-empty $cI in bb(I)_(G')$ and let $J in {emptyset} union bb(I)_G$ and $K in {emptyset} union bb(I)_(G^star)$ such that $J^- = cI inter V^-$ and $K^+ = cI inter V^+$, so that $cI = J^- union K^+$. Observe that $J$ and~$K$ cannot be both empty at the same time, as $cI$ is not empty. Using the definition of~$G'$, we can verify that, for each $0 < epsilon.alt < 1$, we have
$ sum_(i in V_(G')(cI)) lambda'_(epsilon.alt, i) - sum_(i in cI) lambda'_(epsilon.alt, i) = & epsilon.alt lr((sum_(i in V_G (J)) lambda_i - sum_(i in J) lambda_i)) + (1 - epsilon.alt) sum_(i in V_G (J) without V_(G^star)(K)) lambda_i #<equate:revoke> \
  & class("binary", +) (1 - epsilon.alt) lr((sum_(i in V_(G^star)(K)) lambda_i - sum_(i in K) lambda_i)) + epsilon.alt sum_(i in V_G (K) without V_G (J)) lambda_i. #<eq:gap-epsilon> $
To prove the lemma, it suffices to show that the right-hand side of~@eq:gap-epsilon is larger than or equal to the right-hand side of the inequality in @lemma:positive_delta.

We first note that
$ delta(G, lambda) >= delta(G^star, lambda). $ <eq:delta-G-G-star>
Indeed, since $E^star subset.eq E$, every independent set of $G$
is also an independent set of $G^star$, and
$V_(G^star)(L) subset.eq V_G (L)$ for every
$L in bb(I)_G$. Consequently,
#nonum($ sum_(i in V_G (L)) lambda_i - sum_(i in L) lambda_i
  >=
  sum_(i in V_(G^star)(L)) lambda_i - sum_(i in L) lambda_i
  >= delta(G^star, lambda),
  wide L in bb(I)_G. $)
Taking the minimum over $L in bb(I)_G$ proves
@eq:delta-G-G-star.

First, we handle the cases in which
one of $J$ and $K$ is empty. If $J = emptyset$, then $K != emptyset$,
and @eq:gap-epsilon gives
$ sum_(i in V_(G')(cI)) lambda'_(epsilon.alt, i)
  - sum_(i in cI) lambda'_(epsilon.alt, i)
  &=
  (1 - epsilon.alt)
  lr((
    sum_(i in V_(G^star)(K)) lambda_i
    - sum_(i in K) lambda_i
  ))
  + epsilon.alt sum_(i in V_G (K)) lambda_i
  #<equate:revoke> \
  & >=
  (1 - epsilon.alt)
  lr((
    sum_(i in V_(G^star)(K)) lambda_i
    - sum_(i in K) lambda_i
  ))
  + epsilon.alt sum_(i in V_(G^star)(K)) lambda_i
  #<equate:revoke> \
  & =
  lr((
    sum_(i in V_(G^star)(K)) lambda_i
    - sum_(i in K) lambda_i
  ))
  + epsilon.alt sum_(i in K) lambda_i
  >=
  delta(G^star, lambda) + epsilon.alt min_(i in V) lambda_i,
  #<eq:empty-J-gap> $
where the first inequality follows from
$V_(G^star)(K) subset.eq V_G (K)$, and the last one follows since
$K != emptyset$. Similarly, if $K = emptyset$, then $J != emptyset$, and
@eq:gap-epsilon gives
$ sum_(i in V_(G')(cI)) lambda'_(epsilon.alt, i)
  - sum_(i in cI) lambda'_(epsilon.alt, i)
  &=
  epsilon.alt
  lr((
    sum_(i in V_G (J)) lambda_i - sum_(i in J) lambda_i
  ))
  + (1 - epsilon.alt) sum_(i in V_G (J)) lambda_i
  #<equate:revoke> \
  & =
  lr((
    sum_(i in V_G (J)) lambda_i - sum_(i in J) lambda_i
  ))
  + (1 - epsilon.alt) sum_(i in J) lambda_i
  #<equate:revoke> \
  & >=
  delta(G, lambda) + (1 - epsilon.alt) min_(i in V) lambda_i
  >=
  delta(G^star, lambda) + (1 - epsilon.alt) min_(i in V) lambda_i,
  #<eq:empty-K-gap> $
where the last inequality follows from
@eq:delta-G-G-star. It therefore remains to consider the case in which
$J != emptyset$ and $K != emptyset$. We divide this case into the
following two subcases.

*Case I:*
Either $V_G (K) subset.eq.not V_G (J)$ or
$V_G (J) subset.eq.not V_(G^star)(K)$. Thus, at least one of the sets
#nonum($ V_G (J) without V_(G^star)(K)
  wide "and" wide
  V_G (K) without V_G (J) $)
is non-empty. Since all arrival rates are positive, the sum of the
second and fourth terms in @eq:gap-epsilon is therefore bounded
below by $min{epsilon.alt, 1 - epsilon.alt} min_(i in V) lambda_i$. Moreover, since $J != emptyset$ and $K != emptyset$, the first and
third terms in @eq:gap-epsilon are bounded below, respectively,
by $epsilon.alt delta(G, lambda)
  >= epsilon.alt delta(G^star, lambda)$
and
$(1 - epsilon.alt) delta(G^star, lambda)$,
where the first inequality follows from
@eq:delta-G-G-star. Consequently,
$ sum_(i in V_(G')(cI)) lambda'_(epsilon.alt, i)
  - sum_(i in cI) lambda'_(epsilon.alt, i)
  >=
  min{epsilon.alt, 1 - epsilon.alt} min_(i in V) lambda_i
  + delta(G^star, lambda). $ <eq:case_1_crp_gap>

*Case II:* We have $V_G (K) subset.eq V_G (J)$ and $V_G (J) subset.eq V_(G^star)(K)$. Thus, we have
#nonum($ V_(G^star)(K) subset.eq V_G (K) subset.eq V_G (J) subset.eq V_(G^star)(K) ==> V_(G^star)(K) = V_G (K). $)
Now, as $K in bb(I)_(G^star)$, we have $K inter V_(G^star)(K) = emptyset$. Thus, we have $K inter V_G (K) = emptyset$, which implies that $K in bb(I)_G$. Now, using the above, we get
#nonum($ sum_(i in V_(G^star)(K)) lambda_i - sum_(i in K) lambda_i = sum_(i in V_G (K)) lambda_i - sum_(i in K) lambda_i >= delta(G, lambda), quad "and" quad sum_(i in V_G (J)) lambda_i - sum_(i in J) lambda_i >= delta(G, lambda), $)
where the inequalities above follow by the definition of $delta(G, lambda)$ and noting that $J, K in bb(I)_G$. Now, using @eq:gap-epsilon, we get
$ sum_(i in V_(G')(cI)) lambda'_(epsilon.alt, i) - sum_(i in cI) lambda'_(epsilon.alt, i) >= delta(G, lambda). $ <eq:case_2_crp_gap>
Combining the boundary-case estimates
@eq:empty-J-gap and @eq:empty-K-gap with
@eq:case_1_crp_gap and @eq:case_2_crp_gap, we obtain,
for every non-empty $cI in bb(I)_(G')$,
#nonum($ sum_(i in V_(G')(cI)) lambda'_(epsilon.alt, i) - sum_(i in cI) lambda'_(epsilon.alt, i) >= min lr({epsilon.alt min_(i in V) lambda_i + delta(G^star, lambda), (1 - epsilon.alt) min_(i in V) lambda_i + delta(G^star, lambda), delta(G, lambda)}), $)
which completes the proof by definition of $delta(G', lambda'_epsilon.alt)$.
]

Now that we have stated and proved #cref(<lemma:stability_generic>, <lemma:positive_delta>), we are ready to prove @prop:converging_to_vertex below.
#proof(title: [Proof of @prop:converging_to_vertex])[
Let $Phi'_epsilon.alt$ denote the #gls("ml") policy adapted to $(G', lambda'_epsilon.alt)$.
As explained at the beginning of @sec:achievability,
the policies $Phi_epsilon.alt$ and $Phi'_epsilon.alt$ are practically equivalent, except that $Phi_epsilon.alt$ is seen as a (non-greedy $epsilon.alt$-dependent) policy adapted to the original problem $(G, lambda)$, while $Phi'_epsilon.alt$ is seen as a (greedy) policy adapted to the ($epsilon.alt$-dependent) extended problem $(G', lambda'_epsilon.alt)$. More formally, let ${Q_t}$ denote the queue process under $(G, lambda, Phi_epsilon.alt)$, and let ${Q'_t}$ denote the queue
process under $(G', lambda'_epsilon.alt, Phi'_epsilon.alt)$. Couple the arrivals to be of the same class and same $+\/class("normal", -)$ label in both systems, and let $Phi_epsilon.alt$ execute
the projection onto $G$ of the edge selected by $Phi'_epsilon.alt$ in
$G'$, with the same tie-breaking rule. If $Q_(0, i) = Q'_(0, i^+) + Q'_(0, i^-)$ for all $i in V$, then every arrival and every match changes the two sides of this
identity by the same amount. Hence, we get
$ Q_(t, i)
  =
  Q'_(t, i^+)
  +
  Q'_(t, i^-),
  wide i in V, thick t >= 0. $ <eq:coupling>
Now, we divide the proof into two parts. In the first part, we show that the expected queue length is $O(1\/epsilon.alt)$. Then, the second part deals with the matching rates.

*Controlling the expected queue length:*
We first observe that
$delta(G^star, lambda) >= 0$. Indeed, let $cal(I)$ be a non-empty independent set of $G^star$.
Since $A^star mu = lambda$ and $mu >= 0$, and since no edge of
$G^star$ has both endpoints in $cal(I)$, we have
#nonum($ sum_(i in cal(I)) lambda_i
  =
  sum_({i, j} in E^star: \ i in cal(I), thick j in V_(G^star)(cal(I))) mu_(i, j)
  <=
  sum_(j in V_(G^star)(cal(I))) lambda_j. $)
Taking the minimum over all non-empty independent sets $cal(I)$ gives
$delta(G^star, lambda) >= 0$.
Since $(G, lambda)$ is stabilizable,
@prop:stability-region-form implies that
$delta(G, lambda) > 0$. Together with
$delta(G^star, lambda) >= 0$,
$lambda_min : = min_(i in V) lambda_i > 0$, and
$epsilon.alt in (0, 1)$, @lemma:positive_delta yields $delta(G', lambda'_epsilon.alt) > 0$. By @lemma:stability_generic, the Markov chain induced by the #gls("ml") policy on
$(G', lambda'_epsilon.alt)$ is positive recurrent. Let $pi'$ denote the stationary distribution of ${Q'_t}$. Then, @eq:coupling implies stability of
$(G, lambda, Phi_epsilon.alt)$. Moreover, under
$Q' tilde pi'$, define $Q_i = Q'_(i^+) + Q'_(i^-)$ for all $i in V$. By @eq:coupling, this gives the stationary queue-length vector
under $Phi_epsilon.alt$. Thus, we have
#nonum($ Ex(sum_(i in V) Q_i) &= Ex(sum_(i in V^+ union V^-) Q'_i) <= frac(2 n, 2 delta(G', lambda'_epsilon.alt)) sum_(i in V) lambda_i, \
  &<= frac(n, min lr({epsilon.alt min_(i in V) lambda_i + delta(G^star, lambda), delta(G, lambda)})) sum_(i in V) lambda_i, $)
where the first inequality follows by applying
@lemma:stability_generic to the extended matching problem
$(G', lambda'_epsilon.alt)$,
and the second inequality follows by applying @lemma:positive_delta
and noting that, for all $epsilon.alt in (0, 0.5)$, we have $epsilon.alt <= 1 - epsilon.alt$.
Defining $C_1 = n sum_(i in V) lambda_i$ completes the proof of the first part.

*Controlling the matching rates:*
Let
$mu(Phi_epsilon.alt)$ be the matching-rate vector (indexed by $E$) under the $epsilon.alt$-filtering #gls("ml") policy adapted to $(G, lambda)$ with filter $E^star$,
while
$mu(Phi'_epsilon.alt)$ denotes the matching-rate vector (indexed by $E'$) under the #gls("ml") policy adapted to $(G', lambda'_epsilon.alt)$.
The rest of the proof is divided into two main parts: first we prove the following bound on our objective $||mu - mu(Phi_epsilon.alt)||_1$ in terms of $mu(Phi'_epsilon.alt)$:
$ ||mu - mu(Phi_epsilon.alt)||_1 <= sum_({i, j} in E^star) big(|mu_(i, j) - mu(Phi'_epsilon.alt)_(i^+, j^+)|) + 2 epsilon.alt sum_(j in V) lambda_j. $ <eq:one_norm_matching_rates>
Then, we show that $sum_({i, j} in E^star) big(|mu_(i, j) - mu(Phi'_epsilon.alt)_(i^+, j^+)|) = O(epsilon.alt)$ using properties of the #gls("ml") policy to complete the proof. Intuitively, $lambda'_epsilon.alt$ is designed in such a way that under any stable policy, all but $O(epsilon.alt)$ arrivals are matched using edges in $E^+$. So, $mu(Phi'_epsilon.alt)_(i^+, j^+)$ must be close to $mu_(i, j)$ for all ${i, j} in E^star$.

We start by proving @eq:one_norm_matching_rates. As the $epsilon.alt$-filtering #gls("ml") policy mimics the #gls("ml") policy adapted to $(G', lambda'_epsilon.alt)$, we have
#nonum($ mu lr((Phi_epsilon.alt))_(i, j) = cases(
  mu lr((Phi'_epsilon.alt))_(i^+, j^-) + mu lr((Phi'_epsilon.alt))_(i^-, j^+) + mu lr((Phi'_epsilon.alt))_(i^-, j^-) + mu lr((Phi'_epsilon.alt))_(i^+, j^+)
  quad & italic("if ") {i, j} in E^star,
  mu lr((Phi'_epsilon.alt))_(i^+, j^-) + mu lr((Phi'_epsilon.alt))_(i^-, j^+) + mu lr((Phi'_epsilon.alt))_(i^-, j^-) quad & italic("if ") {i, j} in E bslash E^star.
) $)
In other words, under the coupling defined at the start of the proof, a match using an edge ${i, j} in E$ in the system $(G, lambda, Phi_epsilon.alt)$ corresponds to exactly one match using an edge in $lr({
{i^(ell_1), j^(ell_2)} :
ell_1, ell_2 in {+, -}
}) inter E'$ in $(G', lambda'_epsilon.alt, Phi'_epsilon.alt)$. Using the above, we can upper bound our objective $||mu - mu(Phi_epsilon.alt)||_1$ in terms of $mu(Phi'_epsilon.alt)$ as follows:
#nonum($ ||mu - mu(Phi_epsilon.alt)||_1
  & attach(=, t: (a)) sum_({i, j} in E^star)
  big(|mu_(i, j) - mu(Phi_epsilon.alt)_(i, j)|) + sum_({i, j} in E bslash E^star) mu(Phi_epsilon.alt)_(i, j), \
  & attach(<=, t: (b)) sum_({i, j} in E^star)
  big(|mu_(i, j) - mu(Phi'_epsilon.alt)_(i^+, j^+)|) + sum_({i, j} in E) lr((mu lr((Phi'_epsilon.alt))_(i^+, j^-) + mu lr((Phi'_epsilon.alt))_(i^-, j^+) + mu lr((Phi'_epsilon.alt))_(i^-, j^-))), \
  & attach(<=, t: (c)) sum_({i, j} in E^star)
  big(|mu_(i, j) - mu(Phi'_epsilon.alt)_(i^+, j^+)|) + 2 epsilon.alt sum_(j in V) lambda_j. $)
Here, $(a)$ follows by recalling that $E^star$ is defined as the support of~$mu$.
Next, $(b)$ follows as, for all ${i, j} in E^star$,
#nonum($ big(|mu_(i, j) - mu(Phi_epsilon.alt)_(i, j)|) &= big(|mu_(i, j) - mu lr((Phi'_epsilon.alt))_(i^+, j^+) - mu lr((Phi'_epsilon.alt))_(i^+, j^-) - mu lr((Phi'_epsilon.alt))_(i^-, j^+) - mu lr((Phi'_epsilon.alt))_(i^-, j^-)|), \
  &<= big(|mu_(i, j) - mu lr((Phi'_epsilon.alt))_(i^+, j^+)|) + mu lr((Phi'_epsilon.alt))_(i^+, j^-) + mu lr((Phi'_epsilon.alt))_(i^-, j^+) + mu lr((Phi'_epsilon.alt))_(i^-, j^-). $)
Lastly, $(c)$ follows by noting that
#nonum($ sum_({i, j} in E) lr((mu lr((Phi'_epsilon.alt))_(i^+, j^-) + mu lr((Phi'_epsilon.alt))_(i^-, j^-)))
  &<= sum_(j in V) sum_(i in V: \ {i, j} in E) lr((
  mu lr((Phi'_epsilon.alt))_(j^-, i^+) + mu lr((Phi'_epsilon.alt))_(j^-, i^-)
  )), \
  &attach(=, t: (*)) sum_(j in V) lambda'_(epsilon.alt, j^-) = epsilon.alt sum_(j in V) lambda_j, \
  sum_({i, j} in E) mu lr((Phi'_epsilon.alt))_(i^-, j^+) &<= sum_(i in V) sum_(j in V: \ {i, j} in E) mu lr((Phi'_epsilon.alt))_(i^-, j^+), \
  &attach(<=, t: (*)) sum_(i in V) lambda'_(epsilon.alt, i^-) = epsilon.alt sum_(i in V) lambda_i, $)
where $(*)$ follows by applying the conservation equations~@eq:system to the extended matching model $(G', lambda'_epsilon.alt, Phi'_epsilon.alt)$.
This completes the proof of~@eq:one_norm_matching_rates.

Now, we proceed to show that $sum_({i, j} in E^star) big(|mu_(i, j) - mu(Phi'_epsilon.alt)_(i^+, j^+)|) = O(epsilon.alt)$.
Recall that, by @prop:vertex,
the columns of matrix~$A^star$ are linearly independent.
This observation has multiple consequences:
- The system of linear equations $A^star y = lambda$ in the unknown~$y$ has a unique solution, which we know to be equal to~$mu$.
- The system of linear equations $A^star y = tilde(lambda)$ in the unknown~$y$ has a unique solution, which we know to be equal to $tilde(mu) = {mu(Phi'_epsilon.alt)_(i^+, j^+)}_({i, j} in E^star)$, where $tilde(lambda)$ is given by
  #nonum($ tilde(lambda)_i = sum_(j in V: \ {i, j} in E^star) mu(Phi'_epsilon.alt)_(i^+, j^+) quad i in V. $)
- The matrix $(A^star)^T A^star$ is invertible, and the Moore-Penrose inverse of $A^star$ is $((A^star)^T A^star)^(-1) (A^star)^T$.
Thus, we have $mu - tilde(mu) = ((A^star)^T A^star)^(-1) (A^star)^T (lambda - tilde(lambda))$, which implies
$ sum_({i, j} in E^star) big(|mu_(i, j) - mu(Phi'_epsilon.alt)_(i^+, j^+)|) <= ||((A^star)^T A^star)^(-1) (A^star)^T||_(1 -> 1) ||lambda - tilde(lambda)||_1, $ <eq:pensore_inverse>
where $||dot.op||_(1 -> 1)$ denotes the induced
$ell_1$ operator norm. Now, we upper bound the term $||lambda - tilde(lambda)||_1$ as follows:
$ ||lambda - tilde(lambda)||_1 &= sum_(i in V) bigg(|lambda_i - sum_(j in V: \ {i, j} in E^star) mu(Phi'_epsilon.alt)_(i^+, j^+)|), #<equate:revoke> \
  &<= sum_(i in V) bigg(|(1 - epsilon.alt) lambda_i - sum_(j in V: \ {i, j} in E^star) mu(Phi'_epsilon.alt)_(i^+, j^+)|) + epsilon.alt sum_(i in V) lambda_i, #<equate:revoke> \
  & attach(=, t: (a))
  sum_(i in V) sum_(j in V: \ {i, j} in E) mu(Phi'_epsilon.alt)_(i^+, j^-) + epsilon.alt sum_(i in V) lambda_i, #<equate:revoke> \
  & attach(<=, t: (b)) 2 epsilon.alt sum_(i in V) lambda_i, #<eq:int_step_matching_rates> $
where $(a)$ again follows by applying~@eq:system to the extended matching model $(G', lambda'_epsilon.alt, Phi'_epsilon.alt)$,
and $(b)$ is justified as follows:
#nonum($ sum_(i in V) sum_(j in V: \ {i, j} in E) mu(Phi'_epsilon.alt)_(i^+, j^-)
  attach(=, t: (i)) sum_(j in V) sum_(i in V: \ {i, j} in E) mu(Phi'_epsilon.alt)_(i^+, j^-) attach(<=, t: (i i)) sum_(j in V) lambda'_(epsilon.alt, j^-) = epsilon.alt sum_(j in V) lambda_j. $)
Here, $(i)$ follows by switching the order of summation, and $(i i)$ follows by noting that ${i^+ in V^+ : {i^+, j^-} in E^plus.minus} subset.eq {i in V' : {i, j} in E'}$ and again applying~@eq:system to the matching model $(G', lambda'_epsilon.alt, Phi'_epsilon.alt)$. Now, by combining @eq:int_step_matching_rates with @eq:pensore_inverse, we get
#nonum($ sum_({i, j} in E^star) big(|mu_(i, j) - mu(Phi'_epsilon.alt)_(i^+, j^+)|) <= 2 ||((A^star)^T A^star)^(-1) (A^star)^T||_(1 -> 1) sum_(i in V) lambda_i epsilon.alt. $)
Lastly, substituting the above inequality into @eq:one_norm_matching_rates and defining $C_2 = 2 lr((1 + ||((A^star)^T A^star)^(-1) (A^star)^T||_(1 -> 1))) sum_(i in V) lambda_i$ completes the proof.
]

== Proof of @prop:lower_bound. <app:lower_bound>

We consider an arbitrary Markovian, stationary matching policy that matches at most $cal(M) in NN$ pairs of items in one time step. In particular, we consider a matching policy that only depends on the current state of the underlying Markov chain of the matching problem. To be more precise, consider an irreducible, aperiodic, and positive recurrent DTMC $(S_t, t in NN)$ defined in a similar way as in @app:extended-definition, such that $Q_t$ and $Phi_t$ are functions of $S_t$, where $Phi_(t, i)$ is the number of class-$i$ items matched at time $t$ for all $i in V$. If $Q_t = S_t$, then the matching policy simply depends on the current queue lengths, e.g., the #gls("ml") policy. Now, given an injective-only vertex~$mu$, the following theorem formalizes the trade-off between closeness to $mu$ and the queue lengths in the steady-state (denoted by $Q_infinity$) for any such matching policy. @prop:lower_bound is a special case of @prop:lower_bound_extended with $cal(M) = 1$. The proof of @prop:lower_bound_extended is given in the rest of this subsection.

#extthm(label: <prop:lower_bound_extended>)[
  Consider an injective-only vertex $mu$ of $Lann$. Then, under any nonanticipative, Markovian, stationary matching policy $Phi$ that matches at most $cal(M)$
  pairs in one time step and whose induced Markov chain admits a
  stationary distribution, if $||mu(Phi) - mu||_1 <= epsilon.alt$, then $Ex(||Q_infinity||_2^2) >= Omega lr((1\/epsilon.alt))$, where $Q_infinity$ is the queue length under the steady state of $(S_t, t in NN)$.
]

As $mu$ is injective-only, there exists a connected component of $G^star = (V, E^star)$ that is bipartite by #cref(<def:injective>, <def:bijective>). Denote such a connected component by $G^compose = (V^+ union V^-, E^compose)$, where $V^+$ and $V^-$ are the (disjoint) parts of the connected component, and $E^compose subset.eq E^star$.
Now, consider the following test function:
#nonum($ W(q) = inner(opm, q)^2,
  quad q in cQ, $)
where $one^((V^+, V^-))_i = 1$ for $i in V^+$, $-1$ for $i in V^-$, and $0$ otherwise.
For each $t in NN$, let $A_t$ denote the class of the incoming item at time~$t$, so that $A_t = one_(I_t)$, where $I_t$ is the class of the $(t + 1)$-th item. Thus, $lambda_i \/ sum_(j in V) lambda_j$ is the probability that $A_t = one_i$.
We also define $delta M_(t, k) = M_(t, k) - M_(t - 1, k)$ to be the number of items matched using edge $k in E$ at time~$t$.
Thus, we have $sum_(k in E_i) delta M_(t, k) = Phi_(t, i)$
for all $i in V$. For the rest of the proof, we consider the steady state of the Markov chain underlying the matching problem. In particular, we consider the steady state of the (discrete-time) Markov chain $(S_t, t in NN)$, of which $Q = (Q_t, t in NN)$ and $Phi = (Phi_t, t in NN)$ are functions.

If $Ex(W(Q)) = infinity$,
then we have $Ex(sum_(i in V) Q_i^2) = infinity$
which completes the proof of the theorem.
Indeed, for each $q in NN^n$,
#nonum($ W(q) &= lr((sum_(i in V^+) q_i))^2 + lr((sum_(i in V^-) q_i))^2 - 2 lr((sum_(i in V^+) q_i)) lr((sum_(i in V^-) q_i)), \
  &<= lr((sum_(i in V^+) q_i))^2 + lr((sum_(i in V^-) q_i))^2, \
  &<= |V^+| sum_(i in V^+) q_i^2 + |V^-| sum_(i in V^-) q_i^2. $)
Now, assume instead that $Ex(W(Q)) < infinity$. In stationarity, we have $Ex(W(Q_(t + 1))) = Ex(W(Q_t))$. In particular, we take the expectation under the steady-state distribution of $(S_t, t in NN)$. Using this, we get
$ 0 &= Ex(inner(opm, Q_(t + 1))^2 - inner(opm, Q_t)^2), #<equate:revoke> \
  &= Ex(inner(opm, Q_t + A_t - Phi_t)^2 - inner(opm, Q_t)^2), #<equate:revoke> \
  &= Ex(inner(opm, A_t - Phi_t)^2) + 2 Ex(inner(opm, Q_t) inner(opm, A_t - Phi_t)), #<equate:revoke> \
  & attach(=, t: (a)) Ex(inner(opm, A_t - Phi_t)^2) - 2 Ex(inner(opm, Q_t) inner(opm, Phi_t)), #<equate:revoke> \
  & attach(>=, t: (b)) frac(sum_(i in V^+ union V^-) lambda_i, 2 sum_(i in V) lambda_i) - 2 Ex(inner(opm, Q_t) inner(opm, Phi_t)), #<equate:revoke> \
  &>= frac(sum_(i in V^+ union V^-) lambda_i, 2 sum_(i in V) lambda_i) - 2 sqrt(Ex(inner(opm, Q_t)^2) Ex(inner(opm, Phi_t)^2)) quad "(by Cauchy–Schwarz)", #<equate:revoke> \
  & attach(>=, t: (c)) frac(sum_(i in V^+ union V^-) lambda_i, 2 sum_(i in V) lambda_i) - 4 sqrt(Ex(inner(opm, Q_t)^2) Ex(lr((sum_(k in E bslash E^star) delta M_(t, k)))^2)), #<equate:revoke> \
  & attach(>=, t: (d)) frac(sum_(i in V^+ union V^-) lambda_i, 2 sum_(i in V) lambda_i) - 4 sqrt(cal(M) Ex(inner(opm, Q_t)^2) sum_(k in E bslash E^star) Ex(delta M_(t, k))), #<equate:revoke> \
  & attach(>=, t: (e)) frac(sum_(i in V^+ union V^-) lambda_i, 2 sum_(i in V) lambda_i) - 4 sqrt(frac(cal(M) epsilon.alt, sum_(i in V) lambda_i) Ex(inner(opm, Q_t)^2)). #<eq:zero_drift_lower_bound> $
Here, $(a)$ follows by noting that $Ex(inner(opm, A_t)) = inner(opm, lambda) \/ sum_(i in V) lambda_i = 0$,
as $mu$ is a feasible solution to the conservation equations~@eq:system and $G^compose = (V^+ union V^-, E^compose)$ is a connected component of the subgraph of~$G$ induced by the support of~$mu$. Note that we also use the independence of $A_t$ and $Q_t$ in this step.
Next, $(b)$ follows by noting that
#nonum($ Ex(inner(opm, A_t - Phi_t)^2)
  &>= Ex(inner(opm, A_t - Phi_t)^2 one_(lr({abs(inner(opm, A_t)) = 1, inner(opm, Phi_t) = 0}))) \
  &= PP lr({abs(inner(opm, A_t)) = 1, inner(opm, Phi_t) = 0}) \
  & attach(=, t: (i)) PP lr({I_t in V^+ union V^-, inner(opm, Phi_t) = 0}) \
  & attach(>=, t: (i i)) PP lr({I_t in V^+ union V^-, sum_(k in E bslash E^star) delta M_(t, k) = 0}) \
  &>= frac(sum_(i in V^+ union V^-) lambda_i, sum_(i in V) lambda_i) - PP lr({sum_(k in E bslash E^star) delta M_(t, k) >= 1}) \
  &>= frac(sum_(i in V^+ union V^-) lambda_i, sum_(i in V) lambda_i) - Ex(sum_(k in E bslash E^star) delta M_(t, k)) \
  & attach(>=, t: (i i i)) frac(sum_(i in V^+ union V^-) lambda_i - epsilon.alt, sum_(i in V) lambda_i) >= frac(sum_(i in V^+ union V^-) lambda_i, 2 sum_(i in V) lambda_i), $)
where the last inequality holds for $epsilon.alt$ small enough. Note that $(i)$ follows as $abs(inner(opm, A_t)) = 1$ if and only if an item whose class lies in $V^+ union V^-$ arrives at time $t$. Next, $(i i)$ holds as
#nonum($ {delta M_(t, k) = 0 thick forall k in E bslash E^star} subset.eq lr({inner(opm, Phi_t) = 0}), $)
which is justified as follows: the event ${delta M_(t, k) = 0 thick forall k in E bslash E^star}$ implies that every match performed at time~$t$ uses an edge of $E^star$. Any edge of $E^star$ with an endpoint in $V^+ union V^-$ lies in $E^compose$ (as $G^compose$ is a connected component of $G^star$) and therefore connects $V^+$ to $V^-$, while the other edges of $E^star$ do not intersect $V^+ union V^-$. In both cases, we get $inner(opm, Phi_t) = 0$. Lastly, $(i i i)$ follows as $Ex(delta M_t) = mu(Phi) \/ sum_(i in V) lambda_i$ in the steady state and
#nonum($ ||mu(Phi) - mu||_1 <= epsilon.alt ==> sum_(k in E bslash E^star) mu(Phi)_k <= epsilon.alt. $)
Further, $(c)$ follows by noting that
#nonum($ big(|inner(opm, Phi_t)|) = & bigg(|sum_(i in V^+) Phi_(t, i) - sum_(i in V^-) Phi_(t, i)|) = bigg(|sum_(i in V^+) sum_(j in V_i) delta M_(t, {i, j}) - sum_(i in V^-) sum_(j in V_i) delta M_(t, {i, j})|), \
  <= & sum_(i in V^+) sum_(j in V_i bslash V^-) delta M_(t, {i, j}) + sum_(i in V^-) sum_(j in V_i bslash V^+) delta M_(t, {i, j}) quad "(triangle inequality)" \
  & class("binary", +) bigg(|sum_(i in V^+) sum_(j in V_i inter V^-) delta M_(t, {i, j}) - sum_(i in V^-) sum_(j in V_i inter V^+) delta M_(t, {i, j})|), \
  attach(=, t: (*)) & sum_(i in V^+) sum_(j in V_i bslash V^-) delta M_(t, {i, j}) + sum_(i in V^-) sum_(j in V_i bslash V^+) delta M_(t, {i, j}), \
  attach(<=, t: (**)) & 2 sum_(k in E bslash E^star) delta M_(t, k), $)
where $(*)$ follows by noting that $sum_(i in V^+) sum_(j in V_i inter V^-) delta M_(t, {i, j}) = sum_(i in V^-) sum_(j in V_i inter V^+) delta M_(t, {i, j})$ as the sets of edges that we are summing over are the same on the left-hand and right-hand sides. In particular, we are adding over all the edges between $V^+$ and $V^-$. Next, $(class("normal", *) class("normal", *))$ follows by noting that all edges connecting $i in V^+$ to $j in V bslash V^-$ are not in $E^star$. Similarly, all edges connecting $i in V^-$ to $j in V bslash V^+$ are also not in $E^star$ by the definition of $G^compose$. Now, $(d)$ follows by the assumption that at most $cal(M)$ pairs of items can be matched in a single time step.
Lastly, $(e)$ follows as $Ex(delta M_t) = mu(Phi) \/ sum_(i in V) lambda_i$ in the steady state and
#nonum($ ||mu(Phi) - mu||_1 <= epsilon.alt ==> sum_(k in E bslash E^star) mu(Phi)_k <= epsilon.alt. $)
Now, to complete the proof, we use @eq:zero_drift_lower_bound, which implies
#nonum($ Ex(sum_(i in V) Q_(infinity, i)^2)
  &>= frac(1, |V|) Ex(lr((sum_(i in V) Q_(infinity, i)))^2) >= frac(1, |V|) Ex(inner(opm, Q_t)^2) \
  & attach(>=, t: #ref(<eq:zero_drift_lower_bound>)) frac(lr((sum_(i in V^+ union V^-) lambda_i))^2, 64 cal(M)|V|sum_(i in V) lambda_i) dot.op frac(1, epsilon.alt) = Omega lr((frac(1, epsilon.alt))). $)
Note that the first inequality follows as $||q||_2^2 >= ||q||_1^2\/|V|$ for all $q in RR^(|V|)$. This completes the proof.
#h(1fr) #Halmos

== Detailed comparison with the reward-maximization literature. <app:comp_to_lit>

This appendix expands the correspondence sketched in @sec:comp_to_lit between our polytope perspective and the recent literature on reward maximization in stochastic matching.

=== Comparison with @KAG23 @KAG24 @G24.

A recent line of work on stochastic matching focuses on reward maximization, enforcing stability not by constraining the policy but by _discarding_ a controlled fraction of agents: surplus arrivals are removed through the slack variables of the problem below, so that the retained system is stable while the long-run reward is optimized. In particular, @KAG23 maximize a long-run reward and keep the queues bounded by removing agents in this way.
Specifically, this literature considers the #gls("spp"), defined as
$ max_(A z + s = lambda, z, s >= 0) r^T z, $ <eq:spp>
where $s$ represents slack variables allowing a fraction of the arrivals to be "thrown away"~@KAG23.
A key assumption in this framework is the #glsf("gpc"), which states that the optimal solution $(z^star, s^star)$ to #cref(<eq:spp>) is unique and non-degenerate~@KAG23[Definition 3.1].

Our framework is closely connected to this approach through several structural and conceptual parallels:

*#gls("spp") and polytope vertices.*
Consider a matching problem $(G, lambda)$ where $G$ is surjective, and a reward vector $r$ such that #cref(<eq:spp>) admits a unique solution $(z^star, s^star)$ with $s^star = 0$. In this case, $(G, lambda)$ is stabilizable, $z^star$ is a vertex of the polytope $Pi_(>= 0)$, and #gls("gpc") is satisfied if and only if $z^star$ is bijective.

*Filtering policies.* When #gls("gpc") is satisfied and $s^star = 0$, our optimal policy $mles$ proposed in @coro:achievable (originally introduced in @BCM21[Proposition 6.10]) coincides exactly with the match-the-longest-queue optimal policy in~@KAG23.

*Similarity between #gls("gpg") and #gls("crpg").*
When #gls("gpc") is satisfied, the smallest non-zero element of $(z^star, s^star)$, denoted $tilde(epsilon.alt) > 0$ and called #glsf("gpg"), is used to study the performance of the system#footnote[We denote the #gls("gpg") by $tilde(epsilon.alt)$ to avoid conflict with our $epsilon.alt$-filtering notation.]. Both $tilde(epsilon.alt)$ and the #gls("crpg") $delta(G, lambda)$ measure, in different ways, the robustness of an optimal policy. If $s^star = 0$ and if $G^star = (V, E^star)$ denotes the support graph of the vertex $z^star$, they are related through the following equation:
$ delta(G, lambda) >= delta(G^star, lambda) >= tilde(epsilon.alt). $ <eq:gpg-crp>

*Differences between #gls("gpg") and #gls("crpg").*
While $delta(G, lambda)$ is a function only of the graph and arrival rates, $tilde(epsilon.alt)$ additionally captures the effect of rewards. The two parameters are only connected (through #cref(<eq:gpg-crp>)) when #gls("gpc") is satisfied and $s^star = 0$.
For example, consider the diamond graph from @fig:illustration with arrival rates $lambda = (1, 2, 2, 1)$. In this case, one can check that $delta = 2 > 0$. For a reward vector $r = (1, 0, 1, 0, 1)$, the #gls("spp") solution is $z^star = (1, 0, 1, 0, 1)$, $s^star = 0$, which is degenerate (i.e., injective-only) and thus $tilde(epsilon.alt)$ is not defined.
Conversely, one can have $delta <= 0$ (meaning that the problem $(G, lambda)$ is not stabilizable) and $tilde(epsilon.alt) > 0$ (meaning that arrival rates are "imbalanced"). Consider for example $V = {1, 2}$ and $E = {{1, 2}}$ with arrival rates $lambda_1 > lambda_2 > 0$. $G$ is not stabilizable, so $delta <= 0$ (more precisely, $delta = lambda_2 - lambda_1 < 0$). On the other hand, the #gls("spp") solution is $z^star = lambda_2$, $s^star = (lambda_1 - lambda_2, 0)$, so $tilde(epsilon.alt) = min{lambda_1 - lambda_2, lambda_2} > 0$.

*Elimination of slack variables.*
@G24 extends the model from @KAG23 @KAG24 by considering multi-way matching and variable arrival rates, and explores the meaning of the #gls("gpc") in that context. Assuming that the solution of #gls("spp") is a bijective vertex with support $E^star$, they propose to use a filtering policy on $E^star$. Since #gls("ml") can become unstable in multi-way matching, a _Sum-of-Squares_ policy operating on a virtual queue is instead employed. They also eliminate the need for a slack variable $s$ by augmenting the graph with mono-edges of zero reward for each node. Applied to our framework, or more exactly its hypergraph extension presented in @sec:hypergraphs, this trick ensures that #gls("spp") solutions always correspond to a polytope face, and #gls("gpc") is satisfied if and only if that face is a bijective vertex.

#proof(title: [Proof of #cref(<eq:gpg-crp>)])[
  We first prove $delta(G, lambda) >= delta(G^star, lambda)$: as $E^star subset.eq E$, if $cI$ is an independent set of $G$, it is also an independent set of $G^star$, and $V_(G^star)(cI) subset.eq V_G (cI)$, where $V_G (cI)$ (resp. $V_(G^star)(cI)$) is the neighbor set of $cI$ in $G$ (resp. $G^star$). We conclude by comparing #cref(<eq:crp_gap>) applied to $delta(G, lambda)$ and $delta(G^star, lambda)$.

  For the second part of the inequality, by the definition of $tilde(epsilon.alt)$, we have $z^star_k >= tilde(epsilon.alt)$ for all $k in E^star$. For any $epsilon.alt < tilde(epsilon.alt)$, we define $z(epsilon.alt) in RR_+^(|E^star|)$ as $z_k (epsilon.alt) = z^star_k - epsilon.alt > 0$ for all $k in E^star$, and note that $z(epsilon.alt)$ is the unique solution to $A^star z = lambda(epsilon.alt)$ with $lambda_j (epsilon.alt) = lambda_j - epsilon.alt d^star_j > 0$ for all $j in V$ ($d^star_j$ denotes the degree of $j$ in $G^star$). Thus, by @prop:stability-region-form#nref(<cond:stability-region-form-3>), we have
  #nonum($ sum_(j in V_(G^star)(cI)) lambda_j - sum_(i in cI) lambda_i > epsilon.alt lr((sum_(j in V_(G^star)(cI)) d^star_j - sum_(i in cI) d^star_i)), quad forall cI in bb(I)_(G^star). $)
  As $G^star$ is bijective, it has no bipartite component, which implies
  #ddollar($ sum_(j in V_(G^star)(cI)) d^star_j - sum_(i in cI) d^star_i >= 1, quad forall cI in bb(I)_(G^star). $)

  By minimizing over all independent sets $cI in ind_(G^star)$, we obtain
  #nonum($ epsilon.alt < min_(cI in bb(I)_(G^star)) lr((sum_(j in V_(G^star)(cI)) lambda_j - sum_(i in cI) lambda_i)) = delta(G^star, lambda). $)
  As $epsilon.alt < tilde(epsilon.alt)$ is arbitrary, we get
  #nonum($ tilde(epsilon.alt) <= delta(G^star, lambda). $)
]

=== Comparison with @NS19 @WXY23.

@NS19 introduced the #gls("egpd") policies, a family of reward-based stable policies developed for general multi-way matching settings. Under their stabilizability condition @NS19[Assumption~5], which is equivalent to the condition of~@prop:stability-region-form (i.e., surjective compatibility graph and existence of a positive solution to~@eq:system), they prove that #gls("egpd") asymptotically maximizes a concave function of the matching rewards while ensuring system stability. Notably, #gls("egpd") provides a canonical alternative to $epsilon.alt$-filtering for approaching any vertex (bijective or injective-only) of $Pi_(>= 0)$ under the stability constraint.

Their work is instrumental for extending our results beyond simple graphs to multi-way matching (cf. @sec:hypergraphs). In particular, the #gls("egpd") algorithm is built on a variant of the #gls("ml") policy that operates over a virtual queue system. This variant stabilizes any stabilizable problem~$(G, lambda)$, regardless of whether $G$ is simple or contains multi-edges, and can thus be used as a direct replacement for the standard #gls("ml") policy in multi-way matching contexts. We call this policy #gls("vqml").

While #gls("egpd") ensures stability and asymptotic optimality, it does not provide explicit guarantees on queue lengths. In contrast, our analysis establishes concrete bounds on queue lengths. Specifically, we show that for bijective vertices, the reward is achieved exactly (rather than just asymptotically) with bounded queue lengths. For injective-only vertices, we prove that one can approach the optimal reward to within $epsilon.alt$ at a cost of $O(1\/epsilon.alt)$ for queue lengths. These explicit bounds are, to our knowledge, new relative to~@NS19.

More recently, @WXY23 introduced the #gls("crpd") policy, a variant of #gls("egpd").
They use an alternative, but related, #gls("gpc") based on the dual of the reward-maximization problem $max_(z in Pi_(>= 0)) r^T z$, which excludes the case where the primal solution is a unique but degenerate (i.e., injective-only) vertex. #gls("crpd") features two key modifications compared to the original policy:
+ The edge reward vector $r$ is replaced by $r' = r - U A$, where $U$ represents shadow prices on the nodes, chosen to solve $min_(U A >= r) U lambda$. If the arrival rates $lambda$ are not known, they are replaced by empirical estimates $hat(lambda)$ based on observed arrivals so far. Under the assumption that the optimal point corresponds to a bijective vertex of support $G^star = (V, E^star)$, it can be shown that $r' <= 0$ and $r'_k = 0$ if and only if $k in E^star$. Thus, $r'$ acts as a re-weighted reward that penalizes edges outside the optimal support.
+ The parameter $beta$ controlling the rewards-versus-queues trade-off is not static but decreases over time, typically $beta(t) = t^(-alpha)$ for some $alpha > 0$. As time progresses, this makes the algorithm increasingly reward-centric.

When $alpha$ is large, #gls("crpd") effectively estimates $E^star$ (using either $lambda$ or empirical $hat(lambda)$) and restricts matching exclusively to $E^star$.
In effect, this approach is a filtering policy on $E^star$, as in~@BCM21 @KAG23, with the main difference being the use of a virtual queue mechanism (#gls("vqml")) instead of #gls("ml").

Interestingly, our numerical experiments revealed that using values of $alpha$ below the range originally proposed in~@WXY23 (typically $alpha < 1\/2$) produces a new family of policies parameterized by $alpha$, exhibiting a nuanced delay--regret trade-off reminiscent of #gls("egpd") or $epsilon.alt$-filtering. This phenomenon is discussed in @sec:numerical-results.

Finally, when the #gls("spp") optimum is not unique (i.e. the maximizing set is a face of $Pi_(>= 0)$ rather than a single vertex), one can look for an element of that face whose support graph is surjective and, failing that, select a vertex of the face (necessarily injective-only) and approach it, for instance by $epsilon.alt$-filtering. We also note that the stability of the filtered #gls("ml") policy for a bijective vertex (@coro:achievable(i)) can alternatively be derived from @KAG23[Lemma 5.4] together with the Foster--Lyapunov theorem.
