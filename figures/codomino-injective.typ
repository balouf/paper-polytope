#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "codomino-injective"
#pgfplot(
  width: 12cm, height: 7cm,
  xmode: "log", xmin: 0.0978035756865191, xmax: 4652.39823851246, xticks: auto, xminor: true,
  ymode: "log", ymin: 1e-08, ymax: 5, yticks: decades(-9, 2),
  xlabel: [Delay], ylabel: [Regret],
  legend: (at: (0.03, 0.03), anchor: "south-west"),
  (
    policy(fig, "efilter", $mle$),
    policy(fig, "egpd", $egpd$),
    policy(fig, "kfilter", $mlk$),
    policy(fig, "egpdp", $egpdp$),
    policy(fig, "crpd", $crpd$),
    policy(fig, "filter", $mles$),
  ),
)
