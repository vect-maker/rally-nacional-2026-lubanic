typst_image := "localhost/typst-runtime:dev"
typst := "podman run --rm -v \"$(pwd):/work:Z\" -v \"$HOME/.cache/typst:/tmp/.cache/typst:z\" -w /work " + typst_image

# List available recipes
default:
    @just --list

# Render Mermaid diagrams to high-res assets
diagrams:
    npx -y @mermaid-js/mermaid-cli -i slides/assets/infra-flow.mmd -o slides/assets/infra-flow.png -b transparent -s 3

# Compile slides to PDF
compile:
    mkdir -p docs/output
    {{typst}} compile slides/main.typ docs/output/main.pdf

# Watch for file changes and recompile automatically
watch:
    mkdir -p docs/output
    podman run --rm -it -v "$(pwd):/work:Z" -v "$HOME/.cache/typst:/tmp/.cache/typst:z" -w /work {{typst_image}} watch slides/main.typ docs/output/main.pdf

# Export slides as images for visual inspection
preview:
    mkdir -p docs/output/preview
    rm -f docs/output/preview/*.png
    {{typst}} compile --format png slides/main.typ docs/output/preview/slide-{0p}.png
