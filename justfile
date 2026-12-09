mod references
mod skills '.agents/skills/justfile'

typst_image := "localhost/typst-runtime:dev"
typst := "podman run --rm -v \"$(pwd):/work:Z\" -v \"$HOME/.cache/typst:/tmp/.cache/typst:z\" -w /work " + typst_image

# List available recipes
default:
    @just --list --list-submodules

# Render Mermaid diagrams to high-res assets
diagrams:
    npx -y @mermaid-js/mermaid-cli -i typst/assets/infra-flow.mmd -o typst/assets/infra-flow.png -b transparent -s 3

# Compile slides and/or report to PDF (target: all | slides | report)
compile target="all":
    #!/usr/bin/env bash
    set -euo pipefail
    mkdir -p docs/output
    if [[ "{{target}}" == "all" || "{{target}}" == "slides" ]]; then
        {{typst}} compile typst/slides.typ docs/output/slides.pdf
    fi
    if [[ "{{target}}" == "all" || "{{target}}" == "report" ]]; then
        {{typst}} compile typst/report.typ docs/output/report.pdf
    fi

# Watch for file changes and recompile automatically (target: slides | report)
watch target="slides":
    mkdir -p docs/output
    podman run --rm -it -v "$(pwd):/work:Z" -v "$HOME/.cache/typst:/tmp/.cache/typst:z" -w /work {{typst_image}} watch typst/{{target}}.typ docs/output/{{target}}.pdf

# Export slides and/or report as PNGs for visual inspection (target: all | slides | report)
preview target="all":
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ "{{target}}" == "all" || "{{target}}" == "slides" ]]; then
        mkdir -p docs/output/preview/slides
        rm -f docs/output/preview/slides/*.png
        {{typst}} compile --format png typst/slides.typ docs/output/preview/slides/page-{0p}.png
    fi
    if [[ "{{target}}" == "all" || "{{target}}" == "report" ]]; then
        mkdir -p docs/output/preview/report
        rm -f docs/output/preview/report/*.png
        {{typst}} compile --format png typst/report.typ docs/output/preview/report/page-{0p}.png
    fi
