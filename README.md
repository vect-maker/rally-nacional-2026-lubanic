# rally-nacional-2026-lubanic

## Typst Documents (Slides & Report)

The presentation slides ([`typst/slides.typ`](typst/slides.typ)) and technical report ([`typst/report.typ`](typst/report.typ)) are built with [Typst](https://typst.app/) via Podman (`localhost/typst-runtime:dev`), outputting to `docs/output/`.

### Commands

```bash
just                  # List all available recipes
just compile          # Compile both slides and report to docs/output/{slides,report}.pdf
just compile slides   # Compile only slides (or: report)
just watch slides     # Live reload / recompile on file save (slides | report)
just preview          # Export PNGs to docs/output/preview/{slides,report}/page-*.png
```

## Documentation

- [Desafío: Trazabilidad y comercialización del café especial](docs/desafio-trazabilidad-cafe.md)
- [Definición de Usuarios, Expectativas y Clientes de Acceso](docs/users-and-architecture.md)
- [Arquitectura Frontend Unificada y Flujos de Navegación](docs/frontend-flows.md)
- [Nota Técnica y Regulatoria: Justificación del Descarte de LoRa](docs/nota-regulatoria-lora.md)
- [Checklist de Generación de Mockups (Stitch)](docs/tasks-mockups.md)

