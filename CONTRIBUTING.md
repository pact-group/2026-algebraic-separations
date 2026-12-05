# Contributing

Thank you for helping. This project is meant to be open to everyone.

## Ways to contribute

- Open an **issue** for a question, a gap you found, a step you do not understand, or a
  suggestion. Questions are welcome; if a step is unclear to you, it is probably unclear to
  others too.
- Open a **pull request** to fix, simplify, or extend something. Small PRs are easiest to review.
- Use `main/XX_skeleton.tex` as a template for any additional notes. 

## Licensing of contributions

By contributing, you agree that your contribution is licensed under the same license as the
project, [CC BY 4.0](LICENSE).

## Conventions

- `main/` contains only the documents (`.tex` files). Everything they share (preamble, macros,
  bibliography) is in `main/preamble/`, referenced by plain relative paths so any TeX tool can
  build them. Please do not rename a shared macro in `main/preamble/pactmacros.tex` without
  checking every document.
- Use `\todoc{...}` for something that still needs doing. Use `\pnote{XY}{...}` for a note
  from contributor XY (visible only when `\drafttrue`).
- Cite sources in `main/preamble/references.bib`.
