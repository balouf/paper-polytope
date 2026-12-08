#import "../plots.typ": *
#import "../notation.typ": *

#let fig = "diamond_10"
#context {
  let ax = axis(
    width: 0.94 * 140mm, height: 5.5cm,
    xmode: "log", xmin: 0.001, xmax: 10, xticks: auto, xminor: true,
    ymin: -0.1375, ymax: 0.1375, yticks: ((-0.1, $-0.1$), (0, $0$), (0.1, $0.1$)),
    xlabel: [Matching rate $display(beta = mu_(2, 3))$],
    ylabel: [Kernel coordinate $display(alpha)$],
    ylabel-shift: 0.2,
  )
  cetz.canvas(length: 1cm, {
    draw-area(ax, load(fig + "-lann"), fill: gainsboro216, stroke: gainsboro216)
    draw-area(ax, load(fig + "-greedy"), fill: darkgray153, stroke: darkgray153)
    draw-legend(ax, (
      (label: $Lann$, area: (fill: gainsboro216, stroke: gainsboro216)),
      (label: $Lagre = [alpha_-, alpha_+]$, area: (fill: darkgray153, stroke: darkgray153)),
    ), at: (0.99, 0.93), size: 8.5pt)
    draw-frame(ax)
    let curves = (
      (data: load(fig + "-upper"), style: line-style(steelblue31119180),
        label: [Upper bound #ref(<eq:diamond-greedy-ineq-2>)--#ref(<eq:diamond-greedy-ineq-1>)]),
      (data: load(fig + "-limit"), style: line-style(darkorange25512714),
        label: [Limit $alpha=0$]),
      (data: load(fig + "-lower"), style: line-style(forestgreen4416044),
        label: [Lower bound~#ref(<eq:diamond-greedy-ineq-2>)--#ref(<eq:diamond-greedy-ineq-1>)]),
    )
    draw-series(ax, curves)
    draw-labels(ax)
    draw-legend(ax, curves.map(s => (label: s.label, style: s.style)), at: (0.99, 0.395), size: 8.5pt)
  })
}
