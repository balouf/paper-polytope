
#import "@preview/cetz:0.4.2"

#let class-fill = rgb(80%, 80%, 100%)
#let k2-blue = rgb(40%, 40%, 100%)
#let tikz-red = rgb(255, 0, 0)
#let tikz-blue = rgb(0, 0, 255)
#let tikz-orange = rgb(255, 128, 0)
#let inner-sep = 3.333pt
#let plain = (paint: black, thickness: 0.4pt)
#let spanner = (paint: black, thickness: 0.7mm)
#let extra = (paint: black, thickness: 0.7mm, dash: "dotted")
#let k1 = (paint: tikz-red, thickness: 0.7mm)
#let k2 = (paint: k2-blue, thickness: 0.7mm)

#let node-radius(name) = if str(name).len() > 1 { 0.37 } else { 0.31 }

#let bifan = ((2, 1, 30), (3, 1, -30), (4, 3, 30))
#let yshape = ((2, 1, -90), (3, 1, -30), (4, 3, 0))
#let threefan = ((2, 1, 0), (3, 2, 0), (5, 1, -60), (4, 5, 0))
#let codomino = ((2, 1, 30), (6, 1, -30), (3, 2, 0), (5, 6, 0), (4, 5, 30))
#let whirl = (
  (2, 1, 30), (3, 2, 30), (4, 3, -30), (5, 4, -30), (8, 1, -30),
  (7, 8, -30), (6, 7, 30), (9, 1, 90), (10, 5, -90),
)

#let place-nodes(spec, d: 1.5, origin: (0, 0), scale: 1) = {
  let pos = ("1": origin.map(c => c * scale))
  for entry in spec {
    let (i, s, a) = entry.slice(0, 3)
    let dist = entry.at(3, default: d)
    let (x, y) = pos.at(str(s))
    pos.insert(str(i), (x + scale * dist * calc.cos(a * 1deg), y + scale * dist * calc.sin(a * 1deg)))
  }
  pos
}

#let sc(p, scale) = p.map(c => c * scale)

#let graph(body) = cetz.canvas(length: 1cm, body)

#let nodes(P, labels: (:), fill: class-fill, only: none, stroke: 0.4pt) = {
  for (name, p) in P {
    if only != none and name not in only.map(str) { continue }
    let r = node-radius(name)
    cetz.draw.circle(p, radius: r, fill: fill, stroke: stroke, name: "n" + name)
    cetz.draw.content(p, labels.at(name, default: $#name$))
  }
}

#let _anchors = (
  "above": "south", "below": "north", "left": "east", "right": "west",
  "above left": "south-east", "above right": "south-west",
  "below left": "north-east", "below right": "north-west",
  "center": "center",
)
#let edge(P, a, b, style: plain, label: none, side: "above", sloped: false, pos: 0.5,
  shift: (0, 0), label-fill: none, label-color: auto, arrow: none) = {
  let (xa, ya) = P.at(str(a))
  let (xb, yb) = P.at(str(b))
  let (dx, dy) = (xb - xa, yb - ya)
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let ra = node-radius(str(a))
  let rb = node-radius(str(b))
  let s = (xa + ux * ra, ya + uy * ra)
  let t = (xb - ux * rb, yb - uy * rb)
  cetz.draw.line(s, t, stroke: style, mark: if arrow != none { (end: arrow) } else { none })
  if label != none {
    let m = (xa + dx * pos + shift.at(0), ya + dy * pos + shift.at(1))
    let angle = if sloped {
      let a = calc.atan2(dx, dy)
      if a > 90deg { a - 180deg } else if a < -90deg { a + 180deg } else { a }
    } else { 0deg }
    let color = if label-color != auto { label-color } else { style.at("paint", default: black) }
    let pad = inner-sep / 1cm + style.at("thickness", default: 0.4pt) / 1cm / 2
    cetz.draw.content(m, text(fill: color, label), anchor: _anchors.at(side), padding: pad,
      angle: angle, frame: if label-fill != none { "rect" } else { none },
      fill: label-fill, stroke: none)
  }
}

#let spacer(p, scale: 1, size: 0.235) = {
  let (x, y) = sc(p, scale)
  if size > 0 {
    cetz.draw.rect((x - size / 2, y - size / 2), (x + size / 2, y + size / 2), stroke: none)
  } else { cetz.draw.content((x, y), []) }
}

#let vertex-dot(p, size: 4pt, fill: tikz-orange, name: none) = cetz.draw.circle(
  p, radius: size / 2, fill: fill, stroke: none, name: name)
