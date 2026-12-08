
#let title = [Online Stochastic Matching:\ A Polytope Perspective]
#let running-title = [Online Stochastic Matching: A Polytope Perspective]

#let authors = (
  (
    name: [Céline Comte#footnote[Corresponding author.]],
    plain-name: "Céline Comte",
    email: "celine.comte@cnrs.fr",
    website: "https://homepages.laas.fr/ccomte/",
    orcid: "0009-0005-9413-7124",
    affiliations: [Eindhoven University of Technology, Eindhoven, The Netherlands \
      Univ Toulouse, CNRS, LAAS-CNRS, Toulouse, France],
  ),
  (
    name: "Fabien Mathieu",
    email: "fabien@swapcard.com",
    website: "https://balouf.github.io/",
    orcid: "0000-0003-1362-0359",
    affiliations: [Swapcard, Paris, France \
      Sorbonne Université, CNRS, LIP6, Paris, France],
  ),
  (
    name: "Sushil Mahavir Varma",
    email: "sushilv@umich.edu",
    website: "https://sites.google.com/view/sushil-varma/home",
    orcid: "0000-0001-7855-3447",
    affiliations: [Industrial and Operations Engineering, University of Michigan Ann Arbor, Michigan, USA 48108],
  ),
  (
    name: "Ana Bušić",
    email: "ana.busic@inria.fr",
    website: "https://www.di.ens.fr/~busic/",
    orcid: "0000-0002-4133-3739",
    affiliations: [Inria, Paris, France \
      DI ENS, PSL University, Paris, France],
  ),
)
#let author-running = [Comte, Mathieu, Varma, and Bušić]
#let copyright = [Comte, Mathieu, Varma, and Bušić]

#let keywords = (
  "online matching", "stability", "conservation equation", "matching rates", "polytope",
  "regret–delay trade-off",
)

#let ccs-desc = [Mathematics of computing $->$ Queueing theory; Mathematics of computing $->$ Markov processes; Mathematics of computing $->$ Matchings and factors]

#let abstract = [
  Stochastic dynamic matching problems have recently gained attention in the stochastic-modeling community due to their diverse applications, such as supply-chain management and kidney exchange programs. In this paper, we study a matching problem where items of different classes arrive according to independent Poisson processes. Unmatched items are stored in a queue, and compatibility between items is represented by a simple graph, where items can be matched if their classes are connected.
  We provide a unified framework that determines whether such a problem is stabilizable and, if so, characterizes the whole set of matching rates achievable under stability; optimization and control results are then built on top of this characterization. Our approach relies on the conservation equation, which ensures a balance between arrivals and departures in any stable system. Our main contributions are as follows.
  We establish a link between the existence of stable policies, the dimensionality of the solution set of the conservation equation, and the compatibility graph's structure.
  We describe the convex polytope formed by non-negative solutions to the conservation equation,
  and we design policies that can achieve or closely approximate the vertices of this polytope.
  When a vertex can only be approximated, we quantify the resulting trade-off between regret and delay: our policies achieve arbitrarily small regret at the cost of increasing delay, and we prove that this trade-off is unavoidable.
  Lastly, we discuss potential extensions of our results beyond the main assumptions of this paper.
]

#let supplement = [Stochastic Matching Package \
  _Software (Python, PyPi):_ #link("https://balouf.github.io/stochastic_matching/companion/index.html")[`Documentation`] @SM22]
