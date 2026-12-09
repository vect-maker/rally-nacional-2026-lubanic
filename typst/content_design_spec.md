# SITRACAFE - Content Design Specification

> **Purpose**: Content-focused design spec for rebuilding `typst/slides.typ` using the `greenhouse` Touying theme, replacing the dense 7-slide layout with a 15-slide breathing deck and full `#speaker-note[...]` coverage.

## I. Project Information

| Item | Value |
| ---- | ----- |
| **Project Name** | SITRACAFE — Sistema Inteligente de Trazabilidad de Café Especial |
| **Page Format** | `presentation-16-9` (16:9 widescreen) |
| **Page Count** | 16 slides |
| **Style Objective** | A) General Versatile |
| **Complexity Level** | Rich |
| **Target Audience** | Jurado Rally Nacional de Innovación "Nicaragua Innova" 2026, mentores INATEC y actores del sector cafetalero |
| **Use Case** | Presentación en vivo (10–15 min) y documento de respaldo en stand |
| **Language** | Español (`es`) |
| **Created Date** | 2026-12-08 |

## II. Theme Selection

| Property | Value |
| -------- | ----- |
| **Theme Source** | `custom-rich` |
| **Theme Name** | `greenhouse` |
| **Theme Doc** | `typst/theme.md` |
| **Entry Function** | `greenhouse-theme` |
| **Template File** | `typst/template.typ` |

## III. Third-party Packages

| Package | Version | Import | Purpose |
| ------- | ------- | ------ | ------- |
| touying | 0.7.4 | `@preview/touying:0.7.4` | Slide framework (required by `greenhouse`) |
| codetastic | 0.2.2 | `@preview/codetastic:0.2.2` | Live scannable QR code on the Digital Passport slide |

## IV-A. Narrative Architecture

### Narrative Arc

**Selected arc**: **B (SCQA — Situation, Complication, Question, Answer)** adapted for a competition pitch.

### Audience Knowledge Gap

| Question | Answer |
|---|---|
| What does the audience **already know**? | Nicaragua produces world-class specialty coffee (Cup of Excellence), and rural wet mills face connectivity and manual record-keeping challenges. |
| What is the **one thing** they must know after? | SITRACAFE turns offline-first IoT post-harvest telemetry (pH, thermal curve, moisture) into verifiable SCA quality & EUDR evidence at an accessible MVP cost (C$ 26,430). |
| What **misconception** might they hold? | That IoT in rural farms requires expensive LoRa gateways, continuous internet, or foreign SaaS subscriptions, or that the software itself grades coffee. |
| What **action** should they take? | Recognize SITRACAFE as a viable, legally compliant, scalable process innovation ready for pilot validation across 3 cooperatives. |

### Ghost Deck Test

1. SITRACAFE: Trazabilidad Científica para el Café Especial Nicaragüense
2. El Problema: Valor Oculto en la Poscosecha
3. Sin datos auditables, el café de especialidad se paga como genérico
4. SITRACAFE frente a la bitácora en papel y el software extranjero
5. Ingeniería IoT & Red Offline-First
6. Cadena de valor trazable de la finca al tostador global
7. Arquitectura desacoplada: 4 nodos ESP32 IP67 + Store & Forward
8. ¿Por qué descartamos LoRa? Banda libre 2.4 GHz (BLE + Wi-Fi)
9. Tres Experiencias para Tres Realidades
10. Visor Local del Productor: monitoreo en patio sin internet
11. Portal de Cooperativa: acopio, EUDR y catación Q-Grader
12. Pasaporte Digital de Lote: transparencia directa vía QR
13. Viabilidad, Plan y Equipo
14. Presupuesto MVP accesible (C$ 26,430) y sostenibilidad CANVAS
15. Equipo Lubanic · Centro Tecnológico Taller Luban (INATEC)
16. ¡Muchas Gracias!

### Visual Direction

| Item | Decision |
|---|---|
| **Visual Premise** | Botanical greenhouse precision meets Nicaraguan specialty coffee: airy light surfaces for data and live app screenshots, dark forest dividers for narrative resets. |
| **Cross-Page Continuity** | Consistent `greenhouse` top iron-grey bar, three-column footer (`SITRACAFE · Equipo Lubanic · Nicaragua Innova 2026`), and `#seed-tag` badges for status cues. |
| **Image Treatment** | Live Vue 3 app screenshots (`app-*-mobile.png`, `app-cooperativa-desktop.png`) framed cleanly alongside concise bullets; ultra-wide SVG diagrams (`value-chain.svg`, `infra-flow.svg`) placed in `top-bottom` flow. |
| **Typography Delivery Plan** | Spanish copy at `18pt` base (`Liberation Sans` / `Noto Sans`, `DejaVu Sans Mono` for telemetry IDs), avoiding sub-12pt dense blocks. |

## IV. Content Outline

| Page # | Slide Type | Title | Narrative Fn | Visual Rhythm | Page Rhythm | Key Content | Layout Notes |
|---|---|---|---|---|---|---|---|
| 1 | `title-slide` | SITRACAFE | hook | hero-light | anchor | Subtitle, Equipo Lubanic · Taller Luban (INATEC), Nicaragua Innova 2026 | Built-in `#title-slide()` |
| 2 | `new-section-slide` | El Problema: Valor Oculto en la Poscosecha | breathe | hero-dark | anchor | Section divider | Auto from `= ...` |
| 3 | `slide` | Sin datos auditables, el café especial se castiga | ground | content-light | dense | 3 `growth-stat` (US$ 140/lb, pH 4.2–4.5 / <40 °C, EUDR) + `bloom-box` gap summary | 3-col stats + bottom callout |
| 4 | `slide` | SITRACAFE frente a papel y software extranjero | prove | content-light | dense | `botanical-table` comparing Papel Manual, Sw. Extranjero, SITRACAFE | Full-width table + `propagation-box` |
| 5 | `new-section-slide` | Ingeniería IoT & Red Offline-First | breathe | hero-dark | anchor | Section divider | Auto from `= ...` |
| 6 | `slide` | Cadena de valor trazable de principio a fin | build | content-light | breathing | `value-chain.svg` + 3 `pane-card` pillars (IP67, Offline-First, Precio Prémium) | Top SVG + 3-col cards |
| 7 | `slide` | Arquitectura desacoplada: ESP32 + Store & Forward | build | content-light | dense | `infra-flow.svg` + 2 `pane-card` (4 nodos sensores IP67 / Colector Local & Gateway) | Top SVG + 2-col cards |
| 8 | `slide` | ¿Por qué descartamos LoRa? Banda libre 2.4 GHz | pivot | content-light | dense | `botanical-table` comparing LoRa (TELCOR/gateways) vs BLE + Wi-Fi 2.4 GHz + `terracotta-box` | Table + key takeaway |
| 9 | `new-section-slide` | Tres Experiencias para Tres Realidades | breathe | hero-dark | anchor | Section divider | Auto from `= ...` |
| 10 | `slide` | Visor Local del Productor: patio sin internet | prove | content-light | dense | `app-visor-mobile.png` + `pane-card` (BLE P2P, alertas pH/40 °C, cero carga nube) | `#cols(1.1fr, 1.5fr)` |
| 11 | `slide` | Portal de Cooperativa: acopio, EUDR y catación | prove | content-light | dense | `app-cooperativa-desktop.png` + `pane-card` (EUDR post-2020, Q-Lab neutral, impresión QR) | `#cols(1.6fr, 1fr)` |
| 12 | `slide` | Pasaporte Digital de Lote: evidencia vía QR | prove | content-light | dense | `app-pasaporte-mobile.png` + lote `#DIP-2026-042` (`pane-card`) + live `#qrcode` | `#cols(1fr, 1.3fr, 0.9fr)` |
| 13 | `new-section-slide` | Viabilidad, Plan y Equipo | breathe | hero-dark | anchor | Section divider | Auto from `= ...` |
| 14 | `slide` | Presupuesto MVP (C$ 26,430) y ruta de 6 meses | resolve | content-light | dense | 4 `growth-stat` + 2 `pane-card` (Modelo CANVAS 3 ingresos / Plan 3 etapas) | 4-col stats + 2-col cards |
| 15 | `slide` | Equipo Lubanic · Taller Luban (INATEC) | resolve | content-light | dense | 4 integrantes (`pane-card`) + Mentora (`propagation-box`) | 2x2 grid + bottom box |
| 16 | `ending-slide` | ¡Muchas Gracias! | resolve | hero-light | anchor | Closing slide | Built-in `#ending-slide` |

## V. Image Resource List

| Filename | Size | Ratio | Layout | Usage | Status | Notes |
|---|---|---|---|---|---|---|
| `value-chain.svg` | 1160x150 | 7.73 | top-bottom | Slide 6 | Existing | End-to-end coffee value chain |
| `infra-flow.svg` | 1160x225 | 5.16 | top-bottom | Slide 7 | Existing | Edge-to-cloud Store & Forward flow |
| `app-visor-mobile.png` | 780x1688 | 0.46 | left-right | Slide 10 | Captured | Live `/visor` mobile viewport |
| `app-cooperativa-desktop.png` | 2560x1600 | 1.60 | left-right | Slide 11 | Captured | Live `/cooperativa` desktop viewport |
| `app-pasaporte-mobile.png` | 780x1688 | 0.46 | left-right | Slide 12 | Captured | Live `/pasaporte` mobile viewport |
| `app-home-desktop.png` | 2560x1600 | 1.60 | — | Excluded | Captured | Hub view not needed separately; 3 role views cover all journeys |
| `infra-flow.png` | 2352x462 | 5.09 | — | Excluded | Existing | Superseded by vector `infra-flow.svg` |
