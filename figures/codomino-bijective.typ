#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "codomino-bijective"
#pgfplot(
  width: 12cm, height: 7cm,
  xmode: "log", xmin: 0.0710020464853634, xmax: 5, xticks: auto, xminor: true,
  ymin: 1e-08, ymax: 1.3,
  yticks: ((0, $0$), (0.2, $0.2$), (0.4, $0.4$), (0.6, $0.6$), (0.8, $0.8$), (1, $1$), (1.2, $1.2$)),
  xlabel: [Delay], ylabel: [Regret],
  (
    policy(fig, "egpd", $egpd$),
    policy(fig, "efilter", $mle$),
    policy(fig, "kfilter", $mlk$),
    policy(fig, "egpdp", $egpdp$),
    policy(fig, "crpd", $crpd$),
    policy(fig, "filter", $mles$),
  ),
)
