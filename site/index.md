# Online Stochastic Matching: A Polytope Perspective

*Online Stochastic Matching: A Polytope Perspective*, by Céline Comte, Fabien Mathieu, Sushil Mahavir Varma and Ana Bušić. Research report, 2026, [hal-03502084](https://hal.science/hal-03502084), [arXiv:2112.14457](https://arxiv.org/abs/2112.14457). To appear in *Stochastic Systems*.

- <a href="report.pdf">PDF</a>, in the LIPIcs layout.
- {doc}`Web edition <report/index>`: the full text, one page per section, appendices included, with links between statements, equations and references.
- Companion notebooks, with the Python package [stochastic-matching](https://balouf.github.io/stochastic_matching/):
  {doc}`first steps <first_steps>` (categorizing graphs, rate solutions),
  {doc}`polytope analysis <polytope>` (kernel bases, vertices),
  {doc}`simulations <simulations>` (the numerical results of the paper).
- Sources of the paper and of the notebooks: [balouf/paper-polytope](https://github.com/balouf/paper-polytope).

## Abstract

Stochastic dynamic matching problems have recently gained attention in the stochastic-modeling community due to their diverse applications, such as supply-chain management and kidney exchange programs. In this paper, we study a matching problem where items of different classes arrive according to independent Poisson processes. Unmatched items are stored in a queue, and compatibility between items is represented by a simple graph, where items can be matched if their classes are connected. We provide a unified framework that determines whether such a problem is stabilizable and, if so, characterizes the whole set of matching rates achievable under stability; optimization and control results are then built on top of this characterization. Our approach relies on the conservation equation, which ensures a balance between arrivals and departures in any stable system. Our main contributions are as follows. We establish a link between the existence of stable policies, the dimensionality of the solution set of the conservation equation, and the compatibility graph's structure. We describe the convex polytope formed by non-negative solutions to the conservation equation, and we design policies that can achieve or closely approximate the vertices of this polytope. When a vertex can only be approximated, we quantify the resulting trade-off between regret and delay: our policies achieve arbitrarily small regret at the cost of increasing delay, and we prove that this trade-off is unavoidable. Lastly, we discuss potential extensions of our results beyond the main assumptions of this paper.

:::{toctree}
:hidden:

Web edition <report/index>
First steps <first_steps>
Polytope analysis <polytope>
Simulations <simulations>
:::
