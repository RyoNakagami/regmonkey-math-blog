# ------------------------------------------------
# Author: Ryo Nakagami
# Revised: 2026-08-03
# File: script/lean-engine.R
# Description:
#   Registers a `lean` knitr engine so that ```{lean} chunks in .qmd posts
#   are executed via `lake env lean --stdin` inside the _lean/ workspace
#   (mathlib imports available).
#
#   Loaded automatically from the project-root .Rprofile — no per-post
#   setup chunk is needed.
#
#   Behavior:
#     - Chunk code is piped to a fresh `lean` process per chunk
#       (no state is shared between chunks).
#     - On a Lean error the render fails, unless the chunk sets
#       `#| error: true` (useful for intentionally showing failing proofs).
# ------------------------------------------------

local({
  # Sourced with cwd = project root (guaranteed by .Rprofile lookup rules),
  # so resolve _lean once here and capture the absolute path in the closure.
  lean_dir <- normalizePath("_lean", mustWork = TRUE)

  knitr::knit_engines$set(lean = function(options) {
    if (Sys.which("lake") == "") {
      stop("`lake` not found on PATH. Install elan: https://github.com/leanprover/elan")
    }
    code <- paste(options$code, collapse = "\n")
    # elan resolves the toolchain from the *cwd*'s lean-toolchain, not from
    # `--dir`; knitr runs engines in the post's directory, which would pick
    # elan's default toolchain and fail on Mathlib's .olean (incompatible header).
    old_wd <- setwd(lean_dir)
    on.exit(setwd(old_wd), add = TRUE)
    out <- suppressWarnings(system2(
      "lake",
      c("--dir", shQuote(lean_dir), "env", "lean", "--stdin"),
      input = code, stdout = TRUE, stderr = TRUE
    ))
    status <- attr(out, "status")
    if (!is.null(status) && status != 0 && !isTRUE(options$error)) {
      stop("Lean chunk failed:\n", paste(out, collapse = "\n"))
    }
    knitr::engine_output(options, code, paste(out, collapse = "\n"))
  })
})
