#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "diamond-injective"
#pgfplot(
  width: 12cm, height: 7cm,
  xmode: "log", xmin: 0.118317638524165, xmax: 4803.42437939496, xticks: decades(-2, 5),
  ymode: "log", ymin: 1e-08, ymax: 0.4, yticks: decades(-9, 1),
  xlabel: [Delay], ylabel: [Regret],
  legend: (columns: 3, transpose: true, at: (0.03, 0.03), anchor: "south-west"),
  (
    policy(fig, "egpd", $egpd$),
    policy(fig, "efilter", $mle$),
    policy(fig, "kfilter", $mlk$),
    policy(fig, "crpd", $crpd$),
    policy(fig, "egpdp", $egpdp$),
    policy(fig, "filter", $mles$),
  ),
)
