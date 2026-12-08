//! Online Stochastic Matching: A Polytope Perspective
//! (Comte, Mathieu, Varma, Bušić), research report, LIPIcs layout.
//! Compile with Typst 0.15.1, from this folder:
//!   typst compile --font-path fonts report.typ
#import "lipics_template.typ": para-lipics
#import "template.typ": report-rules, appendix
#import "meta.typ": *

#set document(
  title: "Online Stochastic Matching: A Polytope Perspective",
  author: authors.map(a => a.at("plain-name", default: a.name)),
  keywords: keywords,
)
#show: para-lipics.with(
  title: title,
  title-running: running-title,
  authors: authors,
  author-running: author-running,
  abstract: abstract,
  keywords: keywords.join(", "),
  ccs-desc: ccs-desc,
  supplement: supplement,
  copyright: copyright,
  hide-lipics: true,
  two-sided: false,
)
#show: report-rules
#set bibliography(style: "plainurl.csl")

#include "sections/01-introduction.typ"
#include "sections/02-model.typ"
#include "sections/03-stability.typ"
#include "sections/04-general.typ"
#include "sections/05-non-unicyclic.typ"
#include "sections/06-applications.typ"
#include "sections/06-numerical-results.typ"
#include "sections/06-greedy.typ"
#include "sections/07-extensions.typ"

#{
  show regex("swh:1:\w+:[0-9a-f]{40}"): it => link("https://archive.softwareheritage.org/" + it.text,
    text(font: "DejaVu Sans Mono", size: .9em, it))
  bibliography("paper.bib")
}

#pagebreak()
#show: appendix
#include "appendix/ec1-extended-definition.typ"
#include "appendix/ec2-stability.typ"
#include "appendix/ec3-general.typ"
#include "appendix/ec4-non-unicyclic.typ"
#include "appendix/ec5-numerical-results.typ"
#include "appendix/ec6-extensions.typ"
