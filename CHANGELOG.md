# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.2.0] - 2026-11-27

### Added

- New post: solving simultaneous equations with statistical methods (`posts/2026-11-27-solving-equations-with-stats-trick/`)
- Sequence convergence post: direct proof of $a^n/n! \to 0$ via a geometric bound (`SequenceConvergence_20260803_proof1.lean`)
- Lua filters ported from regmonkey-datascience-blog: `crossref-heading-title` (headings as theorem titles), `command-block` (numbered "Command N" blocks with `@cmd-` refs), `circle-numbered` (①②③ lists)
- Rule blocks (`.custom_rule` on `#cor-`), `.paren-list`, `.circle-numbered`, `.step-tag`, and `.padding-left-*` / `.code-padding` utilities
- `justfile` with `help`, `new`, `tag-search`, and `publish` recipes, plus Just syntax highlighting (`syntax/just.xml`)
- `just tag-search --all` lists every post with its categories (no pattern required)
- `just publish --yes` publishes to GitHub Pages without prompts, with the destination pinned in `_publish.yml`
- Development guide page (`docs/development.qmd`) linked from the navbar
- uv-managed Python virtual environment (`pyproject.toml`, `uv.lock`) auto-configured for reticulate via `.Rprofile`
- VS Code snippets for `rule` and `command` blocks; file-watcher excludes for build/cache directories
- README section on publishing with `quarto publish`

### Changed

- Lean toolchain bumped from v4.32.2 to v4.36.0 (dependencies updated in `_lean/lake-manifest.json`)
- Theorem-type snippets (`def` / `thm` / `exr` / `exm`) use a `### ` heading for the title instead of `[...]{.def-title}`
- Listing table: fixed column widths, English column labels, and a stacked card layout on narrow screens
- Glossary generator renders inline math (`$...$`, `$$...$$`, `\(...\)`, `\[...\]`) with MathJax while keeping safe-link support
- Sequence convergence post: existing Lean proof renamed to `SequenceConvergence_20260803_proof2.lean`; extra blank lines before references removed

### Removed

- `pseudocode` (leovan) Quarto extension and its configuration

### Fixed

- MathJax is loaded via Quarto's `html-math-method` instead of a manual script tag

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

[Unreleased]: https://github.com/RyoNakagami/regmonkey-math-blog/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/RyoNakagami/regmonkey-math-blog/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/RyoNakagami/regmonkey-math-blog/releases/tag/v0.1.0
