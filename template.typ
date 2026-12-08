
#import "@preview/subpar:0.2.2"
#import "@preview/equate:0.3.2": equate, share-align as _share-align
#import "@preview/lovelace:0.3.0": pseudocode-list, line-label
#import "web/web.typ" as web-layer

#let sans = "New Computer Modern Sans"
#let gray = rgb(31%, 31%, 33%)

#let env-kinds = (
  thm: [Theorem],
  prop: [Proposition],
  dfn: [Definition],
  lem: [Lemma],
  coro: [Corollary],
  conj: [Conjecture],
  rem: [Remark],
  exa: [Example],
  extthm: [Extended Theorem],
)

#let _env-figure(kind, body) = figure(
  kind: kind,
  supplement: env-kinds.at(kind),
  numbering: "1",
  outlined: false,
  body,
)

#let _env-head(kind, name) = web-layer.tag("env-head", elem: "span", {
  show math.equation: it => strong(delta: -300, it)
  let num = context counter(figure.where(kind: kind)).display("1")
  if kind == "conj" {
    emph[#env-kinds.at(kind) #num]
    if name != none [ *(#name)*]
    [ #text(font: sans, style: "normal")[(open)].]
  } else {
    smallcaps[#env-kinds.at(kind) #num]
    if name != none [ *(#name).*] else [.]
  }
})

#let _env(kind) = (body, name: none) => _env-figure(kind, block(width: 100%, breakable: true, {
  set align(left)
  _env-head(kind, name)
  [ ]
  set text(style: "italic")
  body
}))

#let thm = _env("thm")
#let prop = _env("prop")
#let dfn = _env("dfn")
#let lem = _env("lem")
#let coro = _env("coro")
#let conj = _env("conj")
#let rem = _env("rem")
#let exa = _env("exa")
#let extthm(body, name: none, label: none) = {
  context counter(figure.where(kind: "extthm")).update(
    calc.max(0, counter(figure.where(kind: "thm")).get().first() - 1))
  if label != none [#_env("extthm")(body, name: name)#label] else { _env("extthm")(body, name: name) }
}

#let proof(body, title: [Proof]) = context if target() == "paged" {
  block(width: 100%, breakable: true, {
    set align(left)
    text(font: sans, fill: gray, weight: "bold")[#title.]
    [ ]
    body
    h(1fr)
    text(font: "DejaVu Sans Mono", fill: gray, sym.triangle.filled.l)
  })
} else {
  html.elem("div", attrs: (class: "proof"), {
    html.elem("span", attrs: (class: "proof-head"), [#title.])
    [ ]
    body
    [ ]
    html.elem("span", attrs: (class: "qed"), sym.triangle.filled.l)
  })
}

#let _item-counter = counter("statement-item")
#let _subitem-counter = counter("statement-subitem")

#let _web-enum(it, parents: ()) = html.elem("ol", attrs: (class: "enum-custom"), {
  let n = if it.start == auto { 1 } else { it.start }
  for child in it.children {
    let k = child.at("number", default: auto)
    if type(k) != int { k = n }
    html.elem("li", {
      html.elem("span", attrs: (class: "enum-num"), numbering(it.numbering, ..parents, k))
      [ ]
      {
        show enum: sub => _web-enum(sub, parents: parents + (k,))
        child.body
      }
    })
    n = k + 1
  }
})

#let statements(start: 1, body) = {
  _item-counter.update(start - 1)
  show enum: it => web-layer.on-web(it, _web-enum)
  set enum(
    full: true,
    numbering: (..ns) => {
      let ns = ns.pos()
      if ns.len() == 1 {
        _item-counter.update(ns.first())
        text(font: sans, weight: "bold", style: "normal")[(#numbering("i", ns.first()))]
      } else {
        _subitem-counter.update(ns.last())
        text(font: sans, weight: "bold", style: "normal")[#numbering("a", ns.last()).]
      }
    },
    start: start,
    body-indent: 0.5em,
    indent: 0pt,
  )
  body
}

#let item(lbl) = [#metadata((kind: "statement-item"))#lbl]
#let subitem(lbl) = [#metadata((kind: "statement-item", sub: true))#lbl]

#let _is-item(el) = (
  el != none and el.func() == metadata and type(el.value) == dictionary
    and el.value.at("kind", default: none) == "statement-item"
)
#let _item-number(el) = {
  let n = numbering("i", _item-counter.at(el.location()).first())
  if el.value.at("sub", default: false) { n + numbering("a", _subitem-counter.at(el.location()).first()) } else { n }
}

#let subequations(lbl, text: none) = {
  counter(math.equation).step()
  [#metadata((kind: "eq-parent", text: text))#lbl]
}

#let _is-parent(el) = (
  el != none and el.func() == metadata and type(el.value) == dictionary
    and el.value.at("kind", default: none) == "eq-parent"
)
#let _parent-text(el) = {
  let t = el.value.text
  if t != none { t } else { str(counter(math.equation).at(el.location()).first()) }
}

#let _plurals = (
  "Theorem": "Theorems", "Proposition": "Propositions", "Definition": "Definitions",
  "Lemma": "Lemmas", "Corollary": "Corollaries", "Conjecture": "Conjectures",
  "Remark": "Remarks", "Example": "Examples", "Extended Theorem": "Extended Theorems",
  "Figure": "Figures", "Table": "Tables", "Algorithm": "Algorithms", "Line": "Lines",
  "Section": "Sections", "Appendix": "Appendices", "Statement": "Statements",
  "Equation": "Equations",
)

#let _is-equation(el) = (
  el.func() == math.equation or (el.func() == figure and el.kind == math.equation)
)
#let _eq-nums(el) = {
  if el.func() == math.equation { counter(math.equation).at(el.location()) }
  else {
    let v = el.body.value
    if v.len() == 2 { (v.at(0) + v.at(1) - 1,) } else { v }
  }
}
#let _eq-number(el) = link(el.location(), numbering(el.numbering, .._eq-nums(el)))
#let _eq-value(el) = _eq-nums(el).first()

#let _plain(c) = {
  if type(c) == str { c }
  else if c.has("text") { c.text }
  else if c.has("children") { c.children.map(_plain).join(default: "") }
  else if c.has("body") { _plain(c.body) }
  else { "" }
}

#let _target(lbl) = {
  let el = query(lbl).first()
  let loc = el.location()
  if _is-item(el) {
    ("Statement", link(loc, _item-number(el)), none)
  } else if _is-parent(el) {
    ("Equation", text(style: "normal", link(loc)[(#_parent-text(el))]), none)
  } else if _is-equation(el) {
    ("Equation", text(style: "normal", _eq-number(el)), if el.numbering == "(1)" or el.func() == figure { _eq-value(el) } else { none })
  } else if el.func() == heading {
    (_plain(el.supplement), ref(lbl, supplement: []), none)
  } else if el.func() == figure {
    let value = if type(el.numbering) == str { el.counter.at(loc).first() }
      else if el.kind == image {
        counter(figure.where(kind: image)).at(loc).first() * 1000 + el.counter.at(loc).first()
      } else { none }
    let sup = _plain(el.supplement)
    if sup == "" { sup = if el.kind == table { "Table" } else { "Figure" } }
    (sup, ref(lbl, supplement: []), value)
  } else {
    panic("cref: unsupported element for " + str(lbl))
  }
}

#let nref(lbl) = context {
  let el = query(lbl).first()
  if _is-item(el) {
    link(el.location(), _item-number(el))
  } else if _is-parent(el) {
    link(el.location(), _parent-text(el))
  } else if _is-equation(el) {
    link(el.location(), numbering("1", .._eq-nums(el)))
  } else {
    ref(lbl, supplement: [])
  }
}

#let cref(..lbls) = context {
  let groups = ()
  for t in lbls.pos().map(_target) {
    if groups.len() > 0 and groups.last().sup == t.at(0) {
      groups.last().items.push(t)
    } else {
      groups.push((sup: t.at(0), items: (t,)))
    }
  }
  let render-group(g) = {
    let items = g.items
    let name = if items.len() > 1 { _plurals.at(g.sup, default: g.sup + "s") } else { g.sup }
    let runs = ()
    for it in items {
      let n = it.at(2)
      if (runs.len() > 0 and n != none and runs.last().last().at(2) != none
          and runs.last().last().at(2) + 1 == n) {
        runs.last().push(it)
      } else {
        runs.push((it,))
      }
    }
    let parts = ()
    for r in runs {
      if r.len() >= 3 {
        parts.push([#r.first().at(1)–#r.last().at(1)])
      } else {
        for it in r { parts.push(it.at(1)) }
      }
    }
    let body = if parts.len() == 1 { parts.first() }
      else if parts.len() == 2 [#parts.at(0) and #parts.at(1)]
      else [#parts.slice(0, -1).join([, ]), and #parts.last()]
    [#name~#body]
  }
  let rendered = groups.map(render-group)
  if rendered.len() == 1 { rendered.first() }
  else if rendered.len() == 2 [#rendered.at(0) and #rendered.at(1)]
  else [#rendered.slice(0, -1).join([, ]), and #rendered.last()]
}

#let fullref(lbl) = context {
  let el = query(lbl).first()
  let title = _plain(el.body).trim().trim(".", at: end)
  link(el.location())[#cref(lbl) (#title)]
}

#let nonum(eq) = math.equation(block: true, numbering: none, eq.body)

#let ddollar(eq) = {
  show math.equation.where(block: true): set align(center)
  math.equation(block: true, numbering: none, eq.body)
}

#let paragraph(title) = context if target() == "paged" {
  block(above: 1.4em, below: 0.8em, sticky: true, {
    show math.equation: set text(weight: "regular")
    text(font: sans, size: 12pt, weight: "bold", title)
  })
} else {
  html.elem("p", attrs: (class: "paragraph-head"), title)
}

#let share-align(body) = context if target() == "paged" { _share-align(body) } else { body }

#let tagged(tag, lbl, body) = {
  let eq = math.equation(block: true, numbering: _ => tag, body.body)
  if lbl != none [#eq#lbl] else { eq }
  counter(math.equation).update(n => n - 1)
}

#let acronyms = (
  crpg: ([CRPG], [Complete Resource Pooling Gap]),
  spp: ([SPP], [Static Planning Problem]),
  gpc: ([GPC], [General Position Condition]),
  gpg: ([GPG], [General Position Gap]),
  ml: ([ML], [Match-the-Longest]),
  vqml: ([VQML], [Virtual-Queue Match-the-Longest]),
  fcfm: ([FCFM], [First-Come-First-Match]),
  egpd: ([EGPD], [Extended Greedy Primal-Dual]),
  hrf: ([HRF], [Highest-Reward-First]),
  crpd: ([CRPD], [Constant-Regret Primal-Dual]),
)
#let _gls-used = state("gls-used", ())

#let acrfull(key) = {
  let (short, long) = acronyms.at(key)
  [#long (#short)]
}
#let glslong(key) = acronyms.at(key).at(1)
#let gls(key) = context {
  if key in _gls-used.get() { acronyms.at(key).at(0) } else { acrfull(key) }
  _gls-used.update(u => if key in u { u } else { u + (key,) })
}
#let glsf(key) = {
  _gls-used.update(u => u.filter(k => k != key))
  gls(key)
}
#let Gls = gls

#let subfig = subpar.grid.with(
  numbering-sub: "(a)",
  numbering-sub-ref: "1a",
  gutter: 1em,
  show-sub: it => layout(size => {
    set grid(gutter: 0pt, align: auto)
    let w = measure(it.body, width: size.width).width
    if w > 0pt and w + 3.33pt < size.width { box(width: w + 3.33pt, it) } else { it }
  }),
  show-sub-caption: (num, it) => {
    set align(left)
    set par(justify: true, first-line-indent: 0pt)
    set text(size: 8.5pt)
    text(font: sans, weight: "bold", num)
    [ ]
    it.body
  },
)

#let panel(body, caption, lbl: none) = [#figure(block(width: 100%, align(center, body)), caption: caption)#lbl]

#let repeated(lbl, body, caption: none) = {
  let num = ref(lbl, supplement: none)
  context if target() == "paged" {
    block(width: 100%, breakable: false, {
      set align(center)
      body
      v(0.65em)
      set align(left)
      set text(size: .9em)
      box(fill: rgb(99%, 78%, 7%), inset: 1.4mm)
      h(3mm)
      text(font: sans, weight: "bold")[Figure #num (repeated)]
      h(2mm)
      caption
    })
  } else {
    html.elem("figure", attrs: (class: "fig fig-image fig-repeated"), {
      web-layer.frame(body)
      html.elem("figcaption", {
        html.elem("span", attrs: (class: "caption-label"), [Figure #num (repeated)])
        [ ]
        caption
      })
    })
  }
}

#let algo2e(body) = align(left, block(breakable: false, {
  show grid.cell.where(x: 0): set text(weight: "bold")
  pseudocode-list(stroke: 0.4pt + black, hooks: 0pt, indentation: 1.5em, line-gap: .62em, body)
}))

#let math-text(body) = text(font: "New Computer Modern", body)

#let pdf-rules(body) = {
  show figure.where(kind: "thm")
    .or(figure.where(kind: "prop"))
    .or(figure.where(kind: "dfn"))
    .or(figure.where(kind: "lem"))
    .or(figure.where(kind: "coro"))
    .or(figure.where(kind: "conj"))
    .or(figure.where(kind: "rem"))
    .or(figure.where(kind: "exa"))
    .or(figure.where(kind: "extthm")): it => block(
    width: 100%, breakable: true, above: 1.1em, below: 1.1em, it.body,
  )
  show figure.where(kind: image, outlined: true).or(figure.where(kind: table)).or(figure.where(kind: "algorithm")): set figure(placement: auto)
  show figure.where(kind: "lovelace-line-number"): set figure(placement: none)
  show figure.where(kind: image).or(figure.where(kind: table)): set block(above: 14pt, below: 14pt)

  show terms: it => it.children.map(item => block(above: .65em, below: .65em,
    pad(left: 1.5em, {
      set par(first-line-indent: 0pt)
      h(-1.5em)
      text(font: sans, weight: "bold", fill: gray, item.term)
      h(.5em)
      item.description
    }))).join()

  show link: it => {
    if type(it.dest) != str { return it }
    let shown = _plain(it.body)
    let dest = it.dest.trim("mailto:", at: start)
    if shown == dest or (dest.starts-with("https://doi.org/") and shown == dest.slice(16)) {
      text(font: "DejaVu Sans Mono", size: .9em, it)
    } else { it }
  }

  show: equate.with(breakable: true, sub-numbering: false)
  show math.equation.where(block: true): set block(above: 10pt, below: 10pt)
  show math.equation.where(block: true): it => {
    if it.at("label", default: none) == <equate:revoke> { it } else { pad(left: 15pt, it) }
  }
  show math.equation.where(block: true): set align(left)

  show heading.where(level: 4): it => block(above: 1.4em, below: 0.8em, sticky: true, {
    set text(font: sans, size: 12pt, weight: "bold")
    if it.numbering != none {
      numbering(it.numbering, ..counter(heading).at(it.location()))
      h(0.8em)
    }
    it.body
  })
  body
}

#let content-rules(body) = {
  show figure.where(kind: image): set figure(supplement: [Figure])
  show figure.where(kind: table): set figure.caption(position: bottom)

  set math.equation(numbering: "(1)")
  show sym.gt.eq: sym.gt.eq.slant
  show sym.lt.eq: sym.lt.eq.slant
  show math.lr: it => if it.size == 100% + 0pt { math.lr(it.body, size: 1em) } else { it }

  show ref: it => {
    let el = it.element
    if el == none { return it }
    if _is-item(el) { cref(it.target) }
    else if _is-parent(el) { text(style: "normal", link(el.location())[(#_parent-text(el))]) }
    else if _is-equation(el) and it.supplement == auto { text(style: "normal", _eq-number(el)) }
    else { it }
  }
  body
}

#let report-rules(body) = {
  show: pdf-rules
  show: content-rules
  body
}

#let _sequence = [].func()
#let _kids(c) = if type(c) == content and c.func() == _sequence { c.children } else { (c,) }
#let _line-label(c) = c.func() == raw and c.at("lang", default: none) == "typc" and c.text.starts-with("<")
#let _needs-equate(eq) = _kids(eq.body).any(c => (
  type(c) == content and (
    c.func() == linebreak or _line-label(c)
      or (c.func() == math.lr and _kids(c.body).any(k => type(k) == content and k.func() == linebreak))
  )
))

#let web-adapters(body) = {
  show math.equation.where(block: true): it => web-layer.on-web(it, it => {
    if it.numbering == none { return it }
    if it.at("label", default: none) == <equate:revoke> {
      return html.elem("div", attrs: (class: "eq"), {
        math.equation(block: true, numbering: none, it.body)
        html.elem("div", attrs: (class: "eq-num"), numbering(it.numbering, ..counter(math.equation).at(it.location())))
      })
    }
    if not _needs-equate(it) { return it }
    html.elem("div", attrs: (class: "eq eq-lines"), web-layer.frame({
      show: equate.with(breakable: false, sub-numbering: false)
      it
    }))
  })
  body
}

#let appendix(body) = {
  counter(heading).update(0)
  set heading(numbering: "A.1", supplement: [Appendix])
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    it
  }
  body
}
