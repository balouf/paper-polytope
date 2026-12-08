
#import "@preview/cetz:0.4.2"
#import "@preview/cetz-plot:0.1.3": plot as cplot
#import "notation.typ": fcolor, ecolor, kcolor, egcolor, gpcolor, crcolor

#let tpt = 0.99626pt
#let tcm = 2.54 / 72.27

#let very-thin = 0.2 * tpt
#let thin = 0.4 * tpt
#let semithick = 0.6 * tpt

#let lightgray204 = rgb(204, 204, 204)
#let gainsboro216 = rgb(216, 216, 216)
#let darkgray153 = rgb(153, 153, 153)
#let steelblue31119180 = rgb(31, 119, 180)
#let darkorange25512714 = rgb(255, 127, 14)
#let forestgreen4416044 = rgb(44, 160, 44)

#let pgfstyle = (
  filter: (color: fcolor, dash: (5.55 * tpt, 2.4 * tpt), mark: none),
  egpd: (color: egcolor, mark: "*", mark-size: 2),
  egpdp: (color: gpcolor, mark: "+", mark-size: 3),
  crpd: (color: crcolor, mark: "triangle*", mark-size: 2.5),
  efilter: (color: ecolor, mark: "square*", mark-size: 2),
  kfilter: (color: kcolor, mark: "x", mark-size: 3),
)

#let line-style(color) = (color: color, mark: none)

#let load(name) = csv("data/" + name + ".csv").slice(1).map(r => r.map(float))

#let policy(fig, key, label) = (data: load(fig + "-" + key), style: pgfstyle.at(key), label: label)

#let decades(a, b, step: 1) = range(a, b + 1, step: step).map(k => calc.pow(10.0, k))

#let _exp10(v) = int(calc.round(calc.log(v)))

#let _thousands(s) = {
  let out = ""
  for (i, c) in s.clusters().enumerate() {
    if i > 0 and calc.rem(s.len() - i, 3) == 0 { out += "," }
    out += c
  }
  out
}
#let tick-label(v, format, display: false) = {
  if type(format) == function { return format(v) }
  let body = if format == "sci" {
    let k = _exp10(v)
    if k < 0 { $10^(-#calc.abs(k))$ } else { $10^#k$ }
  } else if format == "fixed" {
    let k = _exp10(v)
    let s = if k < 0 { "0." + "0" * (-k - 1) + "1" } else { _thousands("1" + "0" * k) }
    math.equation(s)
  } else {
    panic("unknown tick format " + repr(format))
  }
  if display { math.equation(math.display(body.body)) } else { body }
}

#let axis(
  width: 7cm, height: 5.5cm,
  xmode: "linear", xmin: none, xmax: none, xticks: auto, xformat: "sci", xminor: false,
  ymode: "linear", ymin: none, ymax: none, yticks: auto, yformat: "sci", yminor: false,
  display-ticks: false,
  xlabel: none, ylabel: none, ylabel-shift: 0,
) = {
  let shrink = 45 * tcm
  (
    W: width / 1cm - shrink, H: height / 1cm - shrink,
    x: (mode: xmode, min: xmin, max: xmax, ticks: xticks, format: xformat, minor: xminor),
    y: (mode: ymode, min: ymin, max: ymax, ticks: yticks, format: yformat, minor: yminor),
    display-ticks: display-ticks,
    xlabel: xlabel, ylabel: ylabel, ylabel-shift: ylabel-shift,
  )
}

#let _is-log(a) = a.mode == "log"

#let _rel(a, v) = if _is-log(a) {
  (calc.log(v) - calc.log(a.min)) / (calc.log(a.max) - calc.log(a.min))
} else {
  (v - a.min) / (a.max - a.min)
}

#let to-canvas(ax, p) = (_rel(ax.x, p.at(0)) * ax.W, _rel(ax.y, p.at(1)) * ax.H)

#let _ticks(a, display) = {
  let tol = 1e-6
  let raw = if a.ticks == auto {
    assert(_is-log(a), message: "automatic ticks are only implemented for log axes")
    range(int(calc.floor(calc.log(a.min))), int(calc.ceil(calc.log(a.max))) + 1)
      .map(k => calc.pow(10.0, k))
  } else { a.ticks }
  raw.map(t => if type(t) == array { t } else { (t, tick-label(t, a.format, display: display)) })
    .filter(((v, _)) => {
      let r = _rel(a, v)
      r >= -tol and r <= 1 + tol
    })
}

#let _cplot-options(ax) = {
  let opts = (:)
  for (name, a) in (("x", ax.x), ("y", ax.y)) {
    opts.insert(name + "-min", a.min)
    opts.insert(name + "-max", a.max)
    opts.insert(name + "-mode", if _is-log(a) { "log" } else { "lin" })
    opts.insert(name + "-base", 10)
    opts.insert(name + "-label", none)
    opts.insert(name + "-format", none)
    if a.ticks == auto {
      opts.insert(name + "-tick-step", 1)
      opts.insert(name + "-minor-tick-step", if a.minor { 1 } else { none })
    } else {
      opts.insert(name + "-tick-step", none)
      opts.insert(name + "-minor-tick-step", none)
      opts.insert(name + "-ticks", _ticks(a, false).map(((v, _)) => calc.min(a.max, calc.max(a.min, v))))
    }
  }
  opts
}

#let draw-frame(ax) = {
  import cetz.draw: *
  set-style(axes: (
    stroke: (paint: black, thickness: thin, cap: "square"),
    tick: (stroke: very-thin + black, length: -0.15, minor-length: 66.6667%, label: (offset: 0)),
    top: (tick: (stroke: none)),
    right: (tick: (stroke: none)),
  ))
  cplot.plot(size: (ax.W, ax.H), axis-style: "scientific", legend: none, .._cplot-options(ax), {
    cplot.add-anchor("origin", (ax.x.min, ax.y.min))
  })
}

#let _bounds(body) = box(text(top-edge: "bounds", bottom-edge: "bounds", body))

#let draw-labels(ax) = {
  import cetz.draw: *
  let isep = 0.3333em.to-absolute() / 1cm
  let tick = 0.15
  let xt = _ticks(ax.x, ax.display-ticks)
  let yt = _ticks(ax.y, ax.display-ticks)
  for (v, lbl) in xt {
    content((_rel(ax.x, v) * ax.W, -tick - isep), _bounds(lbl), anchor: "north", padding: 0)
  }
  for (v, lbl) in yt {
    content((-tick - isep, _rel(ax.y, v) * ax.H), _bounds(lbl), anchor: "east", padding: 0)
  }
  if ax.xlabel != none {
    let h = calc.max(0, ..xt.map(((_, l)) => measure(_bounds(l)).height / 1cm))
    content((ax.W / 2, -tick - h - 3 * isep), _bounds(ax.xlabel), anchor: "north", padding: 0)
  }
  if ax.ylabel != none {
    let w = calc.max(0, ..yt.map(((_, l)) => measure(_bounds(l)).width / 1cm))
    content((-tick - w - 3 * isep - ax.ylabel-shift, ax.H / 2), _bounds(ax.ylabel),
      angle: 90deg, anchor: "south", padding: 0)
  }
}

#let draw-mark(p, kind, s, color, fill-opacity: 100%) = {
  import cetz.draw: *
  let r = s * tcm
  let (x, y) = p
  let stroke = (paint: color, thickness: semithick, join: "miter", cap: "butt")
  let fill = color.transparentize(100% - fill-opacity)
  if kind == "*" {
    circle(p, radius: r, fill: fill, stroke: stroke)
  } else if kind == "square*" {
    rect((x - r, y - r), (x + r, y + r), fill: fill, stroke: stroke)
  } else if kind == "triangle*" {
    line((x, y + r), (x + r * calc.cos(-30deg), y + r * calc.sin(-30deg)),
      (x + r * calc.cos(-150deg), y + r * calc.sin(-150deg)), close: true, fill: fill, stroke: stroke)
  } else if kind == "x" {
    let d = 0.70710678 * r
    line((x - d, y - d), (x + d, y + d), stroke: stroke)
    line((x - d, y + d), (x + d, y - d), stroke: stroke)
  } else if kind == "+" {
    line((x - r, y), (x + r, y), stroke: stroke)
    line((x, y - r), (x, y + r), stroke: stroke)
  } else if kind != none {
    panic("unknown mark " + repr(kind))
  }
}

#let _line-stroke(style) = (
  paint: style.color, thickness: style.at("thickness", default: semithick),
  dash: if style.at("dash", default: none) != none { (array: style.dash, phase: 0pt) } else { none },
  join: "miter", miter-limit: 10, cap: "butt",
)

#let _clip-segment(p, q, W, H) = {
  let (x0, y0) = p
  let (x1, y1) = q
  let (dx, dy) = (x1 - x0, y1 - y0)
  let (t0, t1) = (0.0, 1.0)
  for (pk, qk) in ((-dx, x0), (dx, W - x0), (-dy, y0), (dy, H - y0)) {
    if pk == 0 {
      if qk < 0 { return none }
    } else {
      let r = qk / pk
      if pk < 0 {
        if r > t1 { return none }
        if r > t0 { t0 = r }
      } else {
        if r < t0 { return none }
        if r < t1 { t1 = r }
      }
    }
  }
  ((x0 + t0 * dx, y0 + t0 * dy), (x0 + t1 * dx, y0 + t1 * dy), t0 > 0, t1 < 1)
}

#let clip-polyline(pts, W, H) = {
  let pieces = ()
  let cur = ()
  for i in range(1, pts.len()) {
    let c = _clip-segment(pts.at(i - 1), pts.at(i), W, H)
    if c == none {
      if cur.len() > 1 { pieces.push(cur) }
      cur = ()
      continue
    }
    let (a, b, cut-start, cut-end) = c
    if cur.len() == 0 or cut-start {
      if cur.len() > 1 { pieces.push(cur) }
      cur = (a,)
    }
    cur.push(b)
    if cut-end {
      pieces.push(cur)
      cur = ()
    }
  }
  if cur.len() > 1 { pieces.push(cur) }
  pieces
}

#let _bounded(ax, data) = data.filter(((x, y)) => (not _is-log(ax.x) or x > 0) and (not _is-log(ax.y) or y > 0))

#let draw-line(ax, s) = {
  let pts = _bounded(ax, s.data).map(p => to-canvas(ax, p))
  for piece in clip-polyline(pts, ax.W, ax.H) {
    cetz.draw.line(..piece, stroke: _line-stroke(s.style))
  }
}

#let draw-marks(ax, s) = {
  let style = s.style
  let kind = style.at("mark", default: none)
  if kind == none { return }
  let eps = 1e-6
  for p in _bounded(ax, s.data).map(p => to-canvas(ax, p)) {
    if p.at(0) >= -eps and p.at(0) <= ax.W + eps and p.at(1) >= -eps and p.at(1) <= ax.H + eps {
      draw-mark(p, kind, style.mark-size, style.color)
    }
  }
}

#let draw-series(ax, series) = {
  for s in series { draw-line(ax, s) }
  for s in series { draw-marks(ax, s) }
}

#let draw-area(ax, data, fill: none, stroke: none) = {
  cetz.draw.line(..data.map(p => to-canvas(ax, p)), close: true, fill: fill,
    stroke: if stroke != none { (paint: stroke, thickness: thin, join: "miter") } else { none })
}

#let _legend-image(entry) = {
  let w = 0.6
  box(width: w * 1cm, height: 0pt, place(horizon + left, cetz.canvas(length: 1cm, {
    import cetz.draw: *
    rect((0, -0.3), (w, 0.3), stroke: none, fill: none)
    if "area" in entry {
      rect((0, -0.1), (w, 0.1), fill: entry.area.fill.transparentize(20%),
        stroke: (paint: entry.area.stroke, thickness: thin))
    } else {
      let style = entry.style
      line((0, 0), (w, 0), stroke: _line-stroke(style))
      if style.at("mark", default: none) != none {
        draw-mark((w / 2, 0), style.mark, style.mark-size, style.color, fill-opacity: 80%)
      }
    }
  })))
}

#let legend-box(entries, columns: 1, transpose: false, size: none) = {
  let body = {
    let n = entries.len()
    let rows = calc.ceil(n / columns)
    let (nr, nc) = if transpose { (columns, rows) } else { (rows, columns) }
    let cells = ()
    for i in range(nr) {
      for j in range(nc) {
        let k = if transpose { j * columns + i } else { i * columns + j }
        if k < n {
          let e = entries.at(k)
          cells.push(_legend-image(e))
          cells.push(box(inset: (left: 2 * tpt, right: 2 * tpt, top: 2 * tpt, bottom: 2 * tpt + 0.15em),
            text(top-edge: "bounds", bottom-edge: "baseline", e.label)))
        } else {
          cells.push([])
          cells.push([])
        }
      }
    }
    box(
      fill: white.transparentize(20%),
      stroke: thin + lightgray204,
      inset: (x: 3 * tpt, y: 2 * tpt),
      grid(columns: (0.6cm, auto) * nc, align: left + horizon, ..cells),
    )
  }
  if size != none { text(size: size, body) } else { body }
}

#let draw-legend(ax, entries, at: (0.98, 0.98), anchor: "north-east", ..args) = {
  cetz.draw.content((at.at(0) * ax.W, at.at(1) * ax.H), legend-box(entries, ..args), anchor: anchor, padding: 0)
}

#let pgfplot(series, legend: (:), ..options) = context {
  let ax = axis(..options)
  cetz.canvas(length: 1cm, {
    draw-frame(ax)
    draw-series(ax, series)
    draw-labels(ax)
    let entries = series.filter(s => s.at("label", default: none) != none)
      .map(s => (label: s.label, style: s.style))
    if entries.len() > 0 { draw-legend(ax, entries, ..legend) }
  })
}
