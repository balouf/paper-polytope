#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "er-bijective"
#pgfplot(
  xmode: "log", xmin: 0.00112269186027213, xmax: 2.57192910908401, xticks: decades(-4, 2),
  ymode: "log", ymin: 1e-08, ymax: 800, yticks: decades(-10, 6, step: 2),
  xlabel: [Delay], ylabel: [Regret],
  legend: (at: (0.03, 0.03), anchor: "south-west"),
  (
    policy(fig, "egpd", $egpd$),
    policy(fig, "efilter", $mle$),
    policy(fig, "kfilter", $mlk$),
    policy(fig, "egpdp", $egpdp$),
    policy(fig, "crpd", $crpd$),
    policy(fig, "filter", $mles$),
  ),
)
