# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-08-03

Initial release.

### Added

- Quarto website scaffold (`_quarto.yml`, `index.qmd`, `about.qmd`, `REFERENCES.qmd`) published via GitHub Pages
- Lean 4 Lake project under `_lean/` with pinned toolchain and dependencies for running article code
- Lean execution from articles via knitr chunks (`script/lean-engine.R`) with `freeze: auto` caching
- First post: sequence convergence (`posts/2026-08-03-sequence-convergence/`) with Lean source `SequenceConvergence_20260803.lean`
- Quarto extensions: `regmonkey_glossary_generator`, `reveal_vspace`, `pseudocode` (leovan), `custom-numbered-blocks` (ute)
- Custom theming (light/dark SCSS, web fonts, MathJax setup) and Lean 4 syntax highlighting (`syntax/lean4.xml`)
- Google Tag Manager and Search Console setup (`include/setup_googletagmanager*.html`, `seo/`)
- Repository tooling: pre-commit config, editorconfig, VS Code settings/snippets, GitHub issue templates, commit rules (`docs/COMMITRULES.md`)