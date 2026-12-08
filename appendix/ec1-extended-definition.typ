#import "../template.typ": *
#import "../notation.typ": *

= Supplementary material of #fullref(<sec:extended-definition>). <app:extended-definition>

Our results are not limited to deterministic size-based policies but apply to a broader family of policies
that are either random or require a more complex state descriptor, or both.
We now introduce this family of policies,
with the goal of being as general as possible.

== Extended definition.

Under this more general definition,
the match-maker makes decisions based not only on the vector of queue sizes,
but also (possibly) on additional information that is captured by the system state.
The state space is a couple $(cS, | dot |)$,
where $cS$ is a countably infinite set
and $| dot |: cS -> NN^n$ is a function
that maps any state $s in cS$ to the vector giving the number of unmatched items of each class in that state,
denoted by $|s| = (|s|_1, |s|_2, dots, |s|_n)$.
The existence of the function $| dot |$
guarantees that the system state
contains enough information to retrieve
the number of unmatched items of each class,
which is a classical assumption in queueing theory
(see for instance @kelly[Section~3.2]).
We assume that there exists
a unique state $s in cS$ such that $|s| = 0$.
This state is called the _empty state_ and denoted by $nothing$.
This assumption guarantees that
the intuitive notion of system stability
will be captured by the positive recurrence
of the Markov chain describing the evolution of the system state#footnote[Without this assumption, one may construct two Markov chains associated with the same system, one positive recurrent and the other transient, for example if the state of the latter Markov chain embeds the time~$t$. This assumption is used only in the proofs of #cref(<prop:convexity>, <prop:stability-region-greedy>). In both cases, we can verify that the same conclusion holds as long as the set of states $s in cS$ such that $|s| = 0$ is finite. Assuming that this set is reduced to a singleton is merely a notational convenience.].

The policy is now a function
$Phi: cS times V times (V union {bot}) times cS -> [0, 1]$
such that $Phi(s, i, j, s')$ is the conditional probability that,
given an incoming class-$i$ item finds the system in state~$s$,
the matching decision is~$j$ and the new state is~$s'$.
More formally, the dynamics are described by a Markov chain
$((S_t, I_t, J_t), t in NN)$,
where $I = (I_t, t in NN)$ is the sequence of incoming item classes and,
for each $t in NN$, $i in V$, $j in V union {bot}$, and $s, s' in cS$, we have
#nonum($
  PP(J_t = j, S_(t+1) = s' thick | thick S_t = s, I_t = i)
  &= Phi(s, i, j, s').
$)
The stochastic process $S = (S_t, t in NN)$
is also a Markov chain, with transition probabilities
#nonum($
  PP(S_(t+1) = s' thick | thick S_t = s)
  &= (sum_(i in V) lambda_i sum_(j in V union {bot}) Phi(s, i, j, s'))
  / (sum_(i in V) lambda_i),
  quad t in NN,
  quad s, s' in cS.
$)
We assume that the Markov chain~$S$ has state space~$cS$ and is irreducible,
and that $S_0 = nothing$.
The policy is assumed to be _adapted_ to the compatibility graph~$G$ and _consistent_
in the sense that, for each $(s, i, j, s') in cS times V times (V union {bot}) times cS$,
we have $Phi(s, i, j, s') > 0$ only if
#nonum($
  j in {j' in V_i : |s|_(j') >= 1} union {bot},
  quad "and" quad
  |s'| = cases(
    |s| + one_i & quad "if" j = bot",",
    |s| - one_j & quad "if" j != bot".",
  )
$)

Using this extended definition, the previously defined policy models can be easily expressed. For example, the matching policy~$Phi$ is called _size-based_
if $| dot |$ is the identity (implying $cS subset NN^n$)
and _deterministic_ if,
for each $s in cS$ and $i in V$,
there exists $(j, s') in (V union {bot}) times cS$
such that $Phi(s, i, j, s') = 1$.
The policy is called _greedy_ if
$sum_(s' in cS) Phi(s, i, bot, s') = 0$
for each $(s, i) in cS times V$
such that ${j in V_i: |s|_j >= 1} != emptyset$,
and _non-greedy_ otherwise.
#gls("fcfm") e.g., see @C22 @MBM21
is a classical example of a deterministic policy
that is not size-based:
its state space is a couple $(cS, | dot |)$ where
$cS$ is a subset of the set
of sequences $c = (c_1, c_2, dots, c_p)$
made of a finite but arbitrarily large number~$p$ of elements of $V$,
and $|c|_i$ is the cardinality of the set ${q in {1, 2, dots, p}: c_q = i}$,
for each $i in V$.
A policy that is neither size-based nor deterministic
will appear in the proof of @prop:convexity.

The stochastic process $Q = (Q_t, t in NN)$
defined by $Q_t = |S_t|$ for each $t in NN$
is called the _queue-size process_.
This process does not satisfy the Markov property in general,
but it does satisfy the evolution equations~@eq:Q-rec and~@eq:Q-unfolded,
with $L_i = (L_(t, i), t in NN)$ and $M_k = (M_(t, k), t in NN)$
defined by~@eq:L and~@eq:M for each $i in V$ and $k in E$.
The state space of the queue-size process
is given by $cQ = {|s|, s in cS}$.
The policy is greedy if $cQ = cQ_Gre$
and non-greedy if $cQ supset.neq cQ_Gre$,
where $cQ_Gre$ is still given by~@eq:Q-greedy.

#rem(name: [Arrival rates vs. arrival sequence])[
  We will often identify the matching model $(G, lambda, Phi)$
  with the Markov chain~$S$.
  This is a slight abuse of language:
  the triplet $(G, lambda, Phi)$ specifies
  the transition diagram of this Markov chain
  but, even if $Phi$ is deterministic,
  characterizing its sample paths
  requires specifying the sequence~$I$,
  sampled according to $lambda = (lambda_1, lambda_2, dots, lambda_n)$.
  This slight abuse of language will not cause confusion
  when discussing stability and matching rates,
  but the distinction will matter in @sec:non-unicyclic.
]

#rem(name: [Discrete time vs. continuous time])[
  The discrete-time Markov chain~$S$
  gives the sequence of states observed by incoming items,
  and it was analyzed under various policies~@MM16 @JMRS20.
  Yet, in queueing theory, it is more common
  to consider the continuous-time Markov chain
  describing the system state over time.
  However, as observed in @C22[Section~2.2.2],
  $S$ is the jump chain of this continuous-time Markov chain,
  and both Markov chains have the same stationary measures
  because the departure rate from each state
  in the continuous-time Markov chain
  is constant equal to $sum_(i in V) lambda_i$.
  Therefore, our results are equally relevant
  to study performance metrics
  like the mean queue size or the mean waiting time of items.
]

== Equivalent policies. <sec:equivalent_policies>

With our extended definition, a decision rule can be associated with an infinite number of policies. For instance, it is always possible to artificially expand the state definition, resulting in an unlimited range of policies.
We define here an equivalence relation between policies that captures the intuitive concepts of
_yielding identical distributions of matching decisions_ (for random policies) and _making the same decisions_ (for deterministic policies).
This discussion will also prepare the ground for #cref(<prop:Kn-greedy-policy>, <prop:D-greedy-policy>).

Consider a policy $Phi_1$ adapted to a compatibility graph~$G = (V, E)$,
and let $(cS_1, | dot |_1)$ denote its state space.
Assume that the function $| dot |_1 : cS_1 -> NN^n$
can be written as a composition of two functions,
$chevron.l dot chevron.r : cS_1 -> cS_2$
and $| dot |_2 : cS_2 -> NN^n$,
such that $cS_2$ is the image of $cS_1$ through~$chevron.l dot chevron.r$.
Moreover, assume that
there exists a policy $Phi_2$ with state space $(cS_2, | dot |_2)$,
adapted to the graph~$G$, such that
for each $s_2, s'_2 in cS_2$, $i in V$, and $j in V union {bot}$, we have
$
  sum_(s'_1 in cS_1: chevron.l s'_1 chevron.r = s'_2)
  Phi_1(s_1, i, j, s'_1)
  = Phi_2(s_2, i, j, s'_2)
  quad "for each" s_1 in cS_1 "such that" chevron.l s_1 chevron.r = s_2.
$ <eq:equivalence>
We say that policy $Phi_1$ can be _reduced_ to policy~$Phi_2$ and that $chevron.l dot chevron.r$ is a _reduction_ function.
If $((S_(1, t), I_t, J_(1, t)), t in NN)$
and $((S_(2, t), I_t, J_(2, t)), t in NN)$ denote
the Markov chains associated with policies~$Phi_1$ and $Phi_2$, respectively,
under the same sequence $(I_t, t in NN)$ of incoming item classes,
then for each $t in NN$,
(i) the conditional distribution of $(J_(1, t), chevron.l S_(1, t+1) chevron.r)$
given that $S_(1, t) = s_1$ and $I_t = i$
is the same for all states $s_1 in cS_1$
that have the same image $s_2 = chevron.l s_1 chevron.r$, and
(ii) $(chevron.l S_(1, t) chevron.r, I_t, J_(1, t))$ and $(S_(2, t), I_t, J_(2, t))$
have the same distribution.
Conclusion~(ii) follows from an inductive argument
and implies that policies $Phi_1$ and $Phi_2$
are stable or unstable under the same conditions and, if stable,
yield the same matching-rate vector.

The special case where the policy $Phi_2$ is deterministic
will be useful in #cref(<prop:Kn-greedy-policy>, <prop:D-greedy-policy>).
In this case, @eq:equivalence says that,
for each $s_2 in cS_2$ and $i in V$,
there exist $j in V union {bot}$
and $s'_2 in cS_2$ such that
$sum_(s'_1 in cS_1: chevron.l s'_1 chevron.r = s'_2) Phi_1(s_1, i, j, s'_1)
= Phi_2(s_2, i, j, s'_2) = 1$
for each $s_1 in cS_1$ such that $chevron.l s_1 chevron.r = s_2$.
This condition implies that
the Markov chains under $Phi_1$ and $Phi_2$ are equivalent pathwise
(i.e., $chevron.l S_(1, t) chevron.r = S_(2, t)$ and $J_(1, t) = J_(2, t)$ for each $t in NN$)
and not just in distribution.

In general, we say that two policies $Phi_1$ and $Phi_2$ adapted to the graph~$G$
are _equivalent_ if there exists a policy~$Phi$ adapted to the graph~$G$
such that both~$Phi_1$ and~$Phi_2$ can be reduced to $Phi$.
This equivalence between~$Phi_1$ and~$Phi_2$ can be interpreted as indicating that the two policies, when they are in equivalent states, i.e. states that have the same reduction, yield identical distributions of matching decisions. It follows that,
if we let $(Q_(1, t), t in NN)$ and $(Q_(2, t), t in NN)$
denote the queue-size processes under $Phi_1$ and $Phi_2$
with the same sequence $(I_t, t in NN)$ of incoming item classes,
then we have $PP(Q_(1, t) = q) = PP(Q_(2, t) = q)$
for each $t in NN$ and $q in cQ$.
