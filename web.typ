//! Online Stochastic Matching: A Polytope Perspective
//! (Comte, Mathieu, Varma, Bušić), web edition: one page per section of
//! report.typ, for a documentation site (paper-helper build, `format = "bundle"`).
//! Compile with Typst 0.15.1, from this folder (one HTML file per page):
//!   typst compile --features html,bundle --format bundle --font-path fonts web.typ _build/web
#import "web/web.typ" as web-layer: article-header, web-rules
#import "template.typ": content-rules, web-adapters, appendix
#import "meta.typ": *

#set document(
  author: authors.map(a => a.at("plain-name", default: a.name)),
  keywords: keywords,
)
#show: content-rules
#let heading-id(it) = if it.has("label") {
  lower(str(it.label)).replace(regex("[^a-z0-9]+"), "-")
} else { web-layer.heading-id(it) }
#show: web-rules.with(heading-offset: 0, heading-id: heading-id, svg-math: (math.cancel, ref))
#show: web-adapters
#set heading(numbering: "1.1")
#set bibliography(style: "plainurl.csl", title: [References])
#set text(font: "New Computer Modern", size: 10pt)

#let page(name, title: none, body) = web-layer.page(name, title: title, chrome: false, {
  show heading.where(level: 1): it => {
    it
    html.style(read("template.css"))
  }
  body
})

#page("index.html", title: running-title, article-header(
  title: running-title,
  authors: authors,
  abstract: abstract,
  keywords: keywords,
  emails: false,
  links: (
    ([PDF], "../report.pdf"),
    ([HAL], "https://hal.science/hal-03502084"),
  ),
  meta: (
    ([Supplementary material], supplement),
    ([Subject classification], ccs-desc),
  ),
))

#page("intro.html", include "sections/01-introduction.typ")
#page("model.html", include "sections/02-model.typ")
#page("stability.html", include "sections/03-stability.typ")
#page("general.html", include "sections/04-general.typ")
#page("optimization.html", include "sections/05-non-unicyclic.typ")
#page("applications.html", {
  include "sections/06-applications.typ"
  include "sections/06-numerical-results.typ"
  include "sections/06-greedy.typ"
})
#page("extensions.html", include "sections/07-extensions.typ")

#page("references.html", {
  show regex("swh:1:\w+:[0-9a-f]{40}"): it => link("https://archive.softwareheritage.org/" + it.text, it)
  bibliography("paper.bib")
})

#show: appendix
#page("app-extended-definition.html", include "appendix/ec1-extended-definition.typ")
#page("app-stability.html", include "appendix/ec2-stability.typ")
#page("app-general.html", include "appendix/ec3-general.typ")
#page("app-optimization.html", include "appendix/ec4-non-unicyclic.typ")
#page("app-numerical-results.html", include "appendix/ec5-numerical-results.typ")
#page("app-extensions.html", include "appendix/ec6-extensions.typ")
