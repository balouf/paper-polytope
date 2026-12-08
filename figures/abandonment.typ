#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "abandonment"
#pgfplot(
  width: 12cm, height: 7cm,
  xmode: "log", xmin: 0.0716019449646116, xmax: 200, xticks: auto, xminor: true,
  ymode: "log", ymin: 1e-08, ymax: 1, yticks: decades(-9, 1),
  xlabel: [Delay], ylabel: [Regret],
  legend: (columns: 3, transpose: true),
  (
    policy(fig, "efilter", $mle$),
    policy(fig, "kfilter", $mlk$),
    policy(fig, "egpd", $egpd$),
    policy(fig, "crpd", $crpd$),
    policy(fig, "egpdp", $egpdp$),
    policy(fig, "filter", $mles$),
  ),
)
