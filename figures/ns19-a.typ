#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "ns19-a"
#pgfplot(
  xmode: "log", xmin: 0.0819217512285889, xmax: 1000, xticks: auto, xformat: "fixed", xminor: true,
  ymin: 1e-08, ymax: 4, yticks: ((0, $0$), (1, $1$), (2, $2$), (3, $3$), (4, $4$)),
  xlabel: [Delay], ylabel: [Regret],
  (
    policy(fig, "efilter", $mle$),
    policy(fig, "kfilter", $mlk$),
    policy(fig, "egpdp", $egpdp$),
    policy(fig, "egpd", $egpd$),
    policy(fig, "crpd", $crpd$),
    policy(fig, "filter", $mles$),
  ),
)
