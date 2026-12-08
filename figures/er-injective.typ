#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "er-injective"
#pgfplot(
  xmode: "log", xmin: 0.00108310616525183, xmax: 46.035332096033, xticks: decades(-4, 3),
  ymode: "log", ymin: 1e-08, ymax: 1000, yticks: decades(-10, 6, step: 2),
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
