#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "fish"
#pgfplot(
  width: 12cm,
  xmode: "log", xmin: 0.260303984681561, xmax: 150.684936867648, xticks: decades(-2, 4),
  ymode: "log", ymin: 1e-08, ymax: 2, yticks: decades(-10, 4, step: 2),
  display-ticks: true,
  xlabel: [Delay], ylabel: [Regret],
  (
    policy(fig, "kfilter", $hat(Phi)^+_k$),
    policy(fig, "filter", $mles$),
  ),
)
