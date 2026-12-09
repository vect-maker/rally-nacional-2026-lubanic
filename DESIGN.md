---
name: SITRACAFE
description: Warm botanical-archival design system for Nicaraguan specialty coffee traceability across mobile QR verification, offline farm telemetry, and cooperative acopio stations.
colors:
  espresso-roast: "#261302"
  espresso-container: "#3e2712"
  crema-tint: "#af8d71"
  crema-warm: "#e6bfa1"
  parchment-cream: "#fef8f4"
  parchment-pure: "#ffffff"
  parchment-low: "#f8f3ef"
  parchment-mid: "#f2ede9"
  parchment-high: "#ece7e3"
  parchment-dim: "#ded9d5"
  espresso-ink: "#1d1b19"
  warm-umber: "#4f453d"
  outline-clay: "#81756c"
  outline-sand: "#d3c4ba"
  botanical-canopy: "#326942"
  botanical-mint: "#b2eebc"
  botanical-deep: "#18512c"
  burnished-crema-gold: "#c58729"
  amber-wash: "#ffddb5"
  amber-umber: "#643f00"
  crimson-alert: "#ba1a1a"
  crimson-wash: "#ffdad6"
typography:
  display:
    fontFamily: "Playfair Display, ui-serif, Georgia, serif"
    fontSize: "2.25rem"
    fontWeight: 700
    lineHeight: 1.15
    letterSpacing: "-0.02em"
  headline:
    fontFamily: "Playfair Display, ui-serif, Georgia, serif"
    fontSize: "1.25rem"
    fontWeight: 700
    lineHeight: 1.25
    letterSpacing: "-0.01em"
  title:
    fontFamily: "Inter, ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 600
    lineHeight: 1.4
  body:
    fontFamily: "Inter, ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 400
    lineHeight: 1.5
  label:
    fontFamily: "JetBrains Mono, ui-monospace, SFMono-Regular, monospace"
    fontSize: "0.6875rem"
    fontWeight: 600
    lineHeight: 1.2
    letterSpacing: "0.08em"
rounded:
  sm: "4px"
  md: "8px"
  lg: "12px"
  full: "9999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "32px"
components:
  button-primary:
    backgroundColor: "{colors.espresso-container}"
    textColor: "{colors.parchment-cream}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    padding: "12px 16px"
  button-primary-hover:
    backgroundColor: "{colors.espresso-roast}"
  button-secondary:
    backgroundColor: "{colors.parchment-low}"
    textColor: "{colors.espresso-roast}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    padding: "8px 14px"
  card-surface:
    backgroundColor: "{colors.parchment-pure}"
    textColor: "{colors.espresso-ink}"
    rounded: "{rounded.md}"
    padding: "16px"
  input-field:
    backgroundColor: "{colors.parchment-low}"
    textColor: "{colors.espresso-ink}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "6px 16px"
  badge-status:
    backgroundColor: "{colors.botanical-mint}"
    textColor: "{colors.botanical-deep}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    padding: "2px 8px"
  nav-tab-active:
    backgroundColor: "{colors.espresso-container}"
    textColor: "{colors.parchment-cream}"
    typography: "{typography.label}"
    rounded: "{rounded.md}"
    padding: "4px 16px"
---

# Design System: SITRACAFE

## Overview

**Creative North Star: "The Highland Harvest Dispatch"**

SITRACAFE pairs warm botanical origin storytelling with rugged, offline-first agricultural utility. Every screen is grounded in a sun-warmed parchment canvas and deep roasted-espresso ink, evoking both an export-grade cupping certificate and a field ledger built to stay legible under bright Nicaraguan patio sunlight.

The visual language balances three distinct operating environments—mobile QR verification for international roasters, offline local telemetry for smallholder producers, and desktop acopio management for cooperatives—through a single shared palette, typographic hierarchy, and tactile border grammar. Rather than cold SaaS grays, neon IoT tropes, or glossy gradients, authority comes from editorial serif headlines, crisp monospace sensor readouts, and restrained botanical/amber status accents.

**Key Characteristics:**
- Warm parchment tonal hierarchy (`#fef8f4` to `#ded9d5`) paired with deep espresso ink (`#261302`).
- Three-voice typography: `Playfair Display` for origin and brand authority, `Inter` for clean UI copy, and `JetBrains Mono` for telemetry, lot IDs, and uppercase badges.
- Botanical Canopy (`#326942`) reserved for verified EUDR/local-link health; Burnished Crema Gold (`#c58729`) for specialty quality and thermal indicators.
- Tactile, certifiable components with hairline sand borders (`#d3c4ba`), subtle corner brackets, and sunlight-contrast shadows.

## Colors

A warm, earth-anchored palette built on parchment neutrals, espresso primary actions, botanical green verification, and burnished gold quality accents.

### Primary
- **Espresso Roast** (`espresso-roast`): High-contrast anchor for headings, primary borders, and active desktop focus states.
- **Espresso Container** (`espresso-container`): Primary action fill for key buttons (PDF certificate export, local reading sync, lot registration) and active navigation pills.
- **Crema Tint & Crema Warm** (`crema-tint`, `crema-warm`): Subtle warm-brown highlights used on dark espresso containers, active nav icons, and secondary metadata.

### Secondary
- **Botanical Canopy** (`botanical-canopy`): Reserved for verified compliance and healthy connectivity—EUDR deforestation-free seals, active BLE P2P local-network status, and optimal fermentation indicators.
- **Botanical Mint & Botanical Deep** (`botanical-mint`, `botanical-deep`): Soft tinted badge container and high-contrast label ink for verified origin and `SCA > 85` status pills.

### Tertiary
- **Burnished Crema Gold** (`burnished-crema-gold`): Accent for specialty cupping medallions, altitude/farm icons, and solar dryer thermal indicators.
- **Amber Wash & Amber Umber** (`amber-wash`, `amber-umber`): Warm highlight surface and text ink for `Finca & Patio` badges and cautionary telemetry thresholds.

### Neutral
- **Parchment Cream** (`parchment-cream`): Global page canvas (`#fef8f4`) that eliminates harsh pure-white glare.
- **Parchment Pure / Low / Mid / High / Dim** (`parchment-pure` through `parchment-dim`): Five-step surface ramp for separating cards, headers, table rows, and sidebars without heavy drop shadows.
- **Espresso Ink & Warm Umber** (`espresso-ink`, `warm-umber`): Primary body copy and secondary descriptive text.
- **Outline Clay & Outline Sand** (`outline-clay`, `outline-sand`): Muted metadata labels and `1px` structural hairline borders.
- **Crimson Alert & Crimson Wash** (`crimson-alert`, `crimson-wash`): Reserved strictly for out-of-range sensor alerts or validation failures.

### Named Rules
**The Botanical Restraint Rule.** Botanical Canopy (`#326942`) and Burnished Crema Gold (`#c58729`) are semantic signals for verification, link health, and specialty quality—never decorative wallpaper.
**The Warm Neutral Rule.** Never introduce cool slate grays or pure `#000000` black; all neutrals stay anchored in the espresso-to-parchment warm axis.

## Typography

**Display Font:** `Playfair Display` (with `ui-serif, Georgia, serif`)
**Body Font:** `Inter` (with `ui-sans-serif, system-ui, sans-serif`)
**Label/Mono Font:** `JetBrains Mono` (with `ui-monospace, SFMono-Regular, monospace`)

**Character:** Editorial authority meets scientific precision—ceremonial serif headers establish provenance and trust, while monospace numerals and uppercase micro-labels keep pH, temperature, moisture, and lot hashes scannable at a glance.

### Hierarchy
- **Display** (700, `2.25rem` / `3rem` on `sm+`, `1.15` line-height, `-0.02em` tracking): Hub and hero titles (`SITRACAFE`) where brand provenance leads.
- **Headline** (700/600, `1.25rem`, `1.25` line-height, `-0.01em` tracking): Sticky mobile app-bar wordmarks and section titles.
- **Title** (600, `0.875rem`, `1.4` line-height): Card titles, farm names, and cooperative table headers.
- **Body** (400, `0.875rem`, `1.5` line-height): Descriptions, cupping notes, and explanatory copy; kept concise inside mobile cards and desktop inspector panels.
- **Label** (600/700, `0.5625rem`–`0.75rem`, `1.2` line-height, `0.08em`–`0.1em` tracking, uppercase): Monospace badges, status pills, button labels, and telemetry timestamps.

### Named Rules
**The Tabular Telemetry Rule.** All lot IDs (`#DIP-2026-042`), sensor values (`pH 4.3`, `35.4 °C`), altitudes (`1,450 msnm`), and verification hashes render in `JetBrains Mono` so digits align cleanly across cards and tables.

## Layout

A unified responsive architecture anchored by a sticky top **Role Ribbon** (`RoleRibbon.vue`) with a global active micro-lot selector, scaling fluidly from single-column mobile (`375px`–`639px`) to multi-pane desktop (`1024px+`):

- **Role Ribbon (`App.vue`):** Sticky `60px` desktop top bar (two-row compact header on mobile) carrying the `SITRACAFE` brand, 4 route tabs (`Inicio`, `Pasaporte QR`, `Visor Local`, `Cooperativa`), and the active lot selector (`#DIP-2026-042`, etc.).
- **Hub (`/`):** Centered `max-w-6xl` container (`px-4 sm:px-6`) with a `.cert-corner-corner` hero dispatch + active lot card and a 1-column mobile / 3-column desktop (`md:grid-cols-3`) module grid.
- **Pasaporte Digital (`/pasaporte`):** Single-column mobile stack expanding to a 12-column desktop archival spread (`lg:grid-cols-12`: origin + PDF/Share actions on `lg:col-span-5`; Q-Grader medallion, IoT telemetry, and EUDR card on `lg:col-span-7`).
- **Visor Local (`/visor`):** Full-width offline BLE / Store & Forward status header above a 1-column mobile / 3-column desktop (`lg:grid-cols-12`) instrument board (Fermentation pH, Solar Dryer, Local Hub Diagnostics & Sync Queue).
- **Cooperativa (`/cooperativa`):** Collapsible slide-over sidebar drawer on `< lg` and static `256px` (`w-64`) sidebar on `lg+`; 2x2 mobile / 4-column desktop KPI row; mobile lot cards (`< md`) switching to a 5-column data table (`md+`) beside the Lot Inspector (`xl:col-span-4`).

### Named Rules
**The Responsive Continuity Rule.** Every route adapts its density and pane count across breakpoints while keeping the top Role Ribbon and active micro-lot context anchored.

## Elevation & Depth

Depth is conveyed primarily through **tonal parchment layering**—stepping from `parchment-cream` (`#fef8f4`) canvas to `parchment-low` (`#f8f3ef`) headers/sidebars and `parchment-pure` (`#ffffff`) active cards—reinforced by `1px` `outline-sand` hairline borders. Shadows are used sparingly to keep cards crisp under bright outdoor light.

### Shadow Vocabulary
- **Sunlight Contrast Shadow** (`box-shadow: 0 4px 16px -2px rgba(62, 39, 18, 0.08), 0 1px 3px 0 rgba(62, 39, 18, 0.06)`): Applied to field-critical status bars and sensor cards in `Visor Local` for outdoor legibility.
- **Header Hairline Shadow** (`box-shadow: 0 1px 3px 0 rgba(62, 39, 18, 0.04)`): Subtle separation beneath sticky top bars.

### Named Rules
**The Tonal Layering Rule.** Separate adjacent surfaces by stepping along the parchment container ramp and adding a `1px` `outline-sand` border before reaching for drop shadows.

## Shapes

Sharp-yet-approachable geometry anchored in `4px` (`rounded`) and `8px` (`rounded-lg`) corners, with `12px` (`rounded-xl`) reserved for hero certificate cards and hub modules, and `9999px` (`rounded-full`) for status indicator dots and top concept pills.

Signature archival details in [main.css](file:///var/home/ocelot/Repositories/rally-nacional-2026-lubanic/frontend/src/assets/main.css):
- **Certificate Corner Brackets (`.cert-corner-corner`):** `8px × 8px` top-left and bottom-right `1.5px` espresso corner ticks (`opacity: 0.4`) that frame official headers and certificates.
- **Guilloché Micro-Dot Texture (`.guilloche-border`):** `8px × 8px` radial-gradient espresso dot pattern evoking banknote/certificate security borders.

## Components

Tactile, legible, and certifiable—crisp hairline borders, uppercase mono badges, and confident espresso action buttons.

### Buttons
- **Shape:** `4px` radius (`rounded`) on desktop/passport actions; `8px` (`rounded-lg`) on `Visor Local` touch targets.
- **Primary:** `espresso-container` (`#3e2712`) fill with `parchment-cream` (`#fef8f4`) uppercase `11px` label, `12px 16px` padding (mobile) or `8px 16px` (desktop), `1px` border.
- **Hover / Focus:** Transitions to `espresso-roast` (`#261302`) or `tertiary`; tactile `active:scale-95` (mobile) or `active:scale-[0.98]` (desktop) press feedback.
- **Secondary / Ghost:** Transparent or `parchment-low` fill with `espresso-roast` text and `1px`–`2px` `outline-sand` / `espresso-roast` border; hovers to `parchment-mid`.

### Chips / Badges
- **Style:** `4px` radius (`rounded`), `2px 8px` padding, `10px` uppercase `JetBrains Mono` bold text, `1px` tinted border.
- **State:** Botanical Mint (`#b2eebc`) / Botanical Deep (`#18512c`) for verified EUDR & BLE P2P; Amber Wash (`#ffddb5`) / Amber Umber (`#643f00`) for patio/thermal tags.

### Cards / Containers
- **Corner Style:** `8px` (`rounded-lg`) for sensor/data cards; `12px` (`rounded-xl`) for hero certificate headers and hub cards.
- **Background:** `parchment-pure` (`#ffffff`) or `parchment-low` (`#f8f3ef`) over `parchment-cream` canvas.
- **Shadow Strategy:** Flat tonal layering by default; `sunlight-contrast-shadow` on outdoor field cards.
- **Border:** `1px` `outline-sand` (`#d3c4ba` at 50–100% opacity).
- **Internal Padding:** `16px` (`p-4`) on mobile; `24px` (`p-6`) on hub/desktop cards.

### Inputs / Fields
- **Style:** `parchment-low` (`#f8f3ef`) background, `1px` `outline-sand` border, `4px` radius (`rounded`), `12px` text with leading `24px` outline icon (`pl-10`).
- **Focus:** Border shifts to `espresso-roast` (`#261302`) with a `1px` `espresso-roast` focus ring.

### Navigation
- **Unified Role Ribbon:** Sticky top navigation bar in `parchment-low` with `backdrop-blur-sm`; active route uses `espresso-container` pill with `crema-warm` filled icon and crisp `11px` mono label.
- **Cooperative Sidebar:** Collapsible slide-over drawer on `< lg` and fixed-width `256px` rail on `lg+` with active section highlight in `espresso-container`.

### Signature Component
- **Certificate Header Card (`.cert-corner-corner`):** Combines `parchment-low` surface, subtle espresso corner brackets, `Playfair Display` title, and `JetBrains Mono` verification badge.

## Do's and Don'ts

### Do:
- **Do** keep all backgrounds, surfaces, and text on the warm parchment-to-espresso tonal ramp (`#fef8f4` to `#261302`).
- **Do** use `JetBrains Mono` for all telemetry values, lot IDs, altitudes, and uppercase status badges.
- **Do** preserve archival certificate cues (`.cert-corner-corner`, `Playfair Display` headers, hairline borders) when adapting layouts to responsive breakpoints.
- **Do** reserve Botanical Canopy (`#326942`) and Burnished Crema Gold (`#c58729`) for semantic status and quality indicators.

### Don't:
- **Don't** introduce cold sterile SaaS grays, cool blues, or pure `#000000` blacks.
- **Don't** use glossy gradients, neon IoT glow effects, or heavy multi-layer drop shadows.
- **Don't** use `Playfair Display` for dense telemetry tables or small UI controls—keep it for brand and section authority.
- **Don't** invent placeholder data or remove the Q-Grader external-evaluation framing.
