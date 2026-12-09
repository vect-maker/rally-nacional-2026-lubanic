# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Equal showcase across three primary user journeys in the Nicaraguan specialty coffee value chain (micro-lots with SCA score ≥ 80):

- **International Buyer / Roaster (`Pasaporte Digital de Lote`, `/pasaporte`):** Scans a QR code on a coffee bag on a mobile browser to verify farm origin, EUDR compliance, fermentation/drying telemetry, and official Q-Grader cupping scores.
- **Smallholder Coffee Producer (`Visor Local del Productor`, `/visor`):** Uses a smartphone or tablet connected to a local collector over BLE / Wi-Fi 2.4 GHz in the patio or wet mill to monitor fermentation pH (`4.2–4.5`), solar dryer temperature (`< 40 °C`), and Store & Forward sync status without internet access.
- **Cooperative Acopio & Export Staff (`Portal de Cooperativa`, `/cooperativa`):** Operates from a desktop/laptop station (web or planned Tauri wrapper) to inspect received micro-lots, validate post-2020 EUDR deforestation-free polygons, review Q-Lab scores, and print QR labels.

## Product Purpose

SITRACAFE (*Sistema Inteligente de Trazabilidad de Café Especial*) is an interactive stand and evaluation demonstration for the **IV Edición del Rally Nacional de Innovación "Nicaragua Innova" 2026** (Equipo Lubanic, Centro Tecnológico Taller Luban — INATEC). It demonstrates how farm-level IoT telemetry is transformed into verifiable, export-grade traceability evidence that defends fair premium pricing for Nicaraguan specialty coffee.

## Positioning

Unlike generic farm-management apps or bulk commodity tracking, SITRACAFE is purpose-built for differentiated specialty micro-lots in mountainous rural zones with intermittent connectivity:

- **Decoupled Edge Architecture:** Producers never act as the cloud upload channel; an ESP32 sensor network + Local Collector + Store & Forward Edge Gateway handles persistence and asynchronous sync, while the producer's device acts strictly as a read-only local viewer.
- **Neutral Verification Role:** SITRACAFE hosts and transparentizes external laboratory evaluations rather than issuing sensory scores itself.

## Operating Context

- **Evaluation & Stand Context:** Presented at Nicaragua Innova 2026 via an interactive Vue 3 web prototype (`HomeView` hub linking to `/pasaporte`, `/visor`, and `/cooperativa`), alongside Typst technical documentation and presentation slides.
- **Field & Export Context:** Rural wet mills and solar dryers with unstable or absent cellular/WAN links (requiring offline-first / PWA readiness for `/visor`), paired with international export compliance requirements under the EU Deforestation Regulation (EUDR).
- **Broader Ecosystem (Documented, Out of Current 3-View Demo Scope):** Q-Grader laboratory evaluation (`/catacion`) and institutional reporting for CONATRADEC / MIFIC (`/institucional`) are documented in the architecture for future expansion.

## Capabilities and Constraints

- **Language Strategy:** Spanish is the primary and sole language across the platform (bilingual English toggle discarded for this demonstration).
- **Q-Grader Disclaimer:** Must preserve the explicit clarification that sensory evaluations (e.g., SCA `88.5`) are conducted independently by certified Q-Graders and accredited external laboratories—SITRACAFE only hosts and displays the certified data.
- **Offline-First / PWA Readiness:** `Visor Local` (`/visor`) must operate reliably without internet access, reflecting local collector/Store & Forward sync states honestly (e.g., *"Lote sincronizado hace X horas"* rather than claiming false cloud real-time).
- **Scope Boundary:** Current focus is perfecting the 3 core demo views (`/pasaporte`, `/visor`, `/cooperativa`) rather than building a full production backend or adding the `/catacion` and `/institucional` portals.

## Brand Commitments

- **Attribution:** Equipo Lubanic · Centro Tecnológico Taller Luban (INATEC) · Concepto de Plataforma Nicaragua Innova 2026.
- **Voice:** Technical, transparent, and trustworthy—bridging rural agricultural reality with international specialty-coffee standards.

## Evidence on Hand

- **Project & Architecture Docs:** [desafio-trazabilidad-cafe.md](docs/desafio-trazabilidad-cafe.md), [users-and-architecture.md](docs/users-and-architecture.md), [frontend-flows.md](docs/frontend-flows.md), [nota-regulatoria-lora.md](docs/nota-regulatoria-lora.md).
- **Typst Report & Slides:** [typst/report.typ](typst/report.typ), [typst/slides.typ](typst/slides.typ), [typst/report/metadata.typ](typst/report/metadata.typ).
- **Mock Dataset & Visual References:** [frontend/src/data/mockLots.ts](frontend/src/data/mockLots.ts) (micro-lot `#DIP-2026-042`, Finca El Paraíso, Dipilto, Nueva Segovia, Geisha Honey, SCA `88.5`) and Stitch reference captures in [typst/assets/](typst/assets/).
- **Absences (Do Not Fabricate):** No live production backend, no real-time IoT hardware feed connected to this frontend, and no real commercial buyer testimonials or export contracts beyond the documented Nicaragua 2026 Cup of Excellence benchmark (`US$140/lb`).

## Product Principles

1. **Telemetry as Price Defense:** Every sensor reading (pH, thermal curve, moisture) and EUDR polygon exists to substantiate micro-lot quality and protect producer margins.
2. **Honest Connectivity:** Never fake cloud real-time; surface local collector, offline, and Store & Forward sync states clearly.
3. **Zero Upload Burden on Producers:** The farm viewer is strictly for monitoring and preventive alerts, never responsible for cloud synchronization.
4. **Equal Clarity Across Three Worlds:** Each of the 3 views serves a distinct environment—mobile QR buyer verification, offline patio monitoring, and desktop cooperative acopio—without forcing one workflow onto another.
