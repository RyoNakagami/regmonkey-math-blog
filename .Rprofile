# Project .Rprofile — sourced by R sessions started at the project root.
# NOTE: this overrides ~/.Rprofile for sessions in this project.

# Register the `lean` knitr engine for Quarto posts
if (file.exists("script/lean-engine.R")) {
  source("script/lean-engine.R")
}

# Point reticulate ({python} chunks) at the uv-managed .venv.
# Resolve only the .venv dir: normalizePath() on bin/python would follow the
# symlink to the base interpreter and lose the venv's site-packages.
if (file.exists(".venv/bin/python")) {
  Sys.setenv(RETICULATE_PYTHON = file.path(normalizePath(".venv"), "bin", "python"))
}
