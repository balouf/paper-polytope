# Online Stochastic Matching: A Polytope Perspective

Sources of the research report
([hal-03502084](https://hal.science/hal-03502084),
[arXiv:2112.14457](https://arxiv.org/abs/2112.14457)), by Céline Comte, Fabien
Mathieu, Sushil Mahavir Varma and Ana Bušić, and of its companion notebooks. The
paper is to appear in *Stochastic Systems*.

- **Read the paper**: [web edition, PDF and notebooks](https://balouf.github.io/stochastic_matching/papers/polytope/)
  in the documentation of [stochastic_matching](https://github.com/balouf/stochastic_matching),
  the Python package the paper relies on. The
  [mini-site of this repository](https://balouf.github.io/paper-polytope/) holds the
  same pages, built from the latest commit.
- **Versions**: the tag `vN` holds the sources of the version N of the HAL deposit;
  its [release](https://github.com/balouf/paper-polytope/releases) carries the PDF,
  a bundle of the pages and their SHA-256 sums. The tags start at `v8`: versions 1
  to 7 of the deposit were written in LaTeX, before this repository.

## Build the paper

With [Typst](https://typst.app) 0.15.1:

```bash
typst compile --font-path fonts report.typ
typst compile --features html,bundle --format bundle --font-path fonts web.typ _build/web
```

`report.typ` (PDF, LIPIcs layout) and `web.typ` (one HTML page per section) read
the same text: `meta.typ` (title, authors, abstract), `sections/` and `appendix/`,
with `paper.bib`. `template.typ` holds the environments and the rules of the paper:
those of its content, shared by both editions, and those of the PDF; `template.css`
styles its environments on the web. `notation.typ`, `graphs.typ`, `plots.typ`,
`figures/` and `data/` draw the figures.

Two layouts are vendored: `lipics_template.typ`, the LIPIcs kit of
[paper-helper](https://github.com/balouf/paper-helper) (with `plainurl.csl`,
`fonts/` and `assets/`), and `web/`, its web layer.

`paper-helper build` makes everything the mini-site shows (PDF, web edition,
notebooks, home page) from `paper.toml`; `.github/workflows/paper.yml` runs it at
each push.

## Run the notebooks

`notebooks/` holds the companion notebooks, with the outputs the authors stored:
`first_steps` (categorizing graphs, rate solutions), `polytope` (kernel bases,
vertices) and `simulations` (the numerical results of the paper, which take hours
to compute). `uv.lock` pins their environment (Python 3.12, stochastic-matching
0.4.0, the version the paper cites):

```bash
uv run --with jupyterlab jupyter lab notebooks/
```

The compatibility graphs are interactive: they show once a notebook is executed,
and on the pages above.

## Origin

Each commit is a snapshot of the authors' working repository, made by
`paper-helper publish`; its message names the commit it comes from. Remarks and
corrections are welcome as issues.

## License

Text, figures and notebooks: [CC BY 4.0](LICENSE). `web/` and `lipics_template.typ`:
MIT (paper-helper, para-lipics). `fonts/`: GUST Font License. `assets/`: see its
README.
