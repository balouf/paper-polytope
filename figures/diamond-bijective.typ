#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "diamond-bijective"
#pgfplot(
  width: 12cm, height: 7cm,
  xmode: "log", xmin: 0.1, xmax: 10, xticks: auto, xformat: "fixed", xminor: true,
  ymin: 1e-08, ymax: 0.15, yticks: ((0, $0$), (0.05, $0.05$), (0.1, $0.1$), (0.15, $0.15$)),
  xlabel: [Delay], ylabel: [Regret],
  legend: (columns: 3, transpose: true),
  (
    policy(fig, "egpd", $egpd$),
    policy(fig, "efilter", $mle$),
    policy(fig, "kfilter", $mlk$),
    policy(fig, "crpd", $crpd$),
    policy(fig, "egpdp", $egpdp$),
    policy(fig, "filter", $mles$),
  ),
)
