<script setup lang="ts">
const modules = [
  {
    title: 'Pasaporte Digital de Lote',
    subtitle: 'Vista Pública Móvil (Escaneo QR)',
    to: '/pasaporte',
    icon: 'verified',
    badge: 'Comprador / Tostador',
    description:
      'Certificado trazable del micro-lote #DIP-2026-042 con dictamen Q-Grader SCA 88.5, curvas IoT verificadas y sello EUDR.',
    accentClass: 'border-secondary/40 bg-secondary-container/25 text-secondary',
  },
  {
    title: 'Visor Local del Productor',
    subtitle: 'Operación Offline (BLE / Wi-Fi 2.4 GHz)',
    to: '/visor',
    icon: 'sensors',
    badge: 'Finca & Patio',
    description:
      'Monitor de fermentación (semáforo pH 4.2–4.5), control térmico de secador solar (< 40 °C) y diagnóstico Store & Forward.',
    accentClass: 'border-on-tertiary-container/40 bg-tertiary-fixed/40 text-on-tertiary-fixed-variant',
  },
  {
    title: 'Portal de Cooperativa',
    subtitle: 'Estación de Acopio (Desktop / Tauri)',
    to: '/cooperativa',
    icon: 'inventory_2',
    badge: 'Cooperativa Dipilto R.L.',
    description:
      'Tablero de recepción de micro-lotes, validación de polígonos EUDR post-2020, puntaje Q-Lab e impresión de etiquetas QR.',
    accentClass: 'border-primary/30 bg-surface-container-high text-primary',
  },
]
</script>

<template>
  <div class="min-h-screen bg-background px-6 py-12 text-on-surface">
    <div class="mx-auto flex max-w-5xl flex-col gap-10">
      <header class="cert-corner-corner rounded-xl border border-primary-container/20 bg-surface-container-low p-8 text-center shadow-sm">
        <span class="inline-block rounded-full border border-secondary/30 bg-secondary-container/40 px-3 py-1 font-mono text-[11px] font-bold tracking-widest text-on-secondary-fixed-variant uppercase">
          Concepto de Plataforma · Nicaragua Innova 2026
        </span>
        <h1 class="mt-3 font-serif text-4xl font-bold tracking-tight text-primary sm:text-5xl">SITRACAFE</h1>
        <p class="mt-2 text-base font-medium text-secondary">
          Sistema Inteligente de Trazabilidad de Café Especial · Equipo Lubanic
        </p>
        <p class="mx-auto mt-3 max-w-2xl text-sm text-on-surface-variant">
          Demostración interactiva de los tres clientes principales de la arquitectura: trazabilidad pública vía código
          QR, monitoreo offline en finca mediante BLE/Wi-Fi local y gestión cooperativa de exportación.
        </p>
      </header>

      <section class="grid grid-cols-1 gap-6 md:grid-cols-3">
        <RouterLink
          v-for="mod in modules"
          :key="mod.to"
          :to="mod.to"
          class="group flex flex-col justify-between rounded-xl border border-outline-variant/60 bg-surface-container-lowest p-6 shadow-sm transition-all hover:-translate-y-0.5 hover:border-primary/40 hover:shadow-md"
        >
          <div>
            <div class="flex items-center justify-between">
              <span class="rounded border px-2 py-0.5 font-mono text-[10px] font-semibold uppercase" :class="mod.accentClass">
                {{ mod.badge }}
              </span>
              <span class="material-symbols-outlined text-2xl text-primary transition-transform group-hover:scale-110">
                {{ mod.icon }}
              </span>
            </div>
            <h2 class="mt-4 font-serif text-xl font-bold text-primary">{{ mod.title }}</h2>
            <p class="mt-0.5 font-mono text-[11px] text-on-surface-variant">{{ mod.subtitle }}</p>
            <p class="mt-3 text-sm leading-relaxed text-on-surface-variant">{{ mod.description }}</p>
          </div>

          <div class="mt-6 flex items-center gap-1 font-mono text-xs font-semibold text-secondary">
            <span>Abrir vista interactiva</span>
            <span class="material-symbols-outlined text-base transition-transform group-hover:translate-x-1">
              arrow_forward
            </span>
          </div>
        </RouterLink>
      </section>

      <footer class="border-t border-outline-variant/50 pt-4 text-center font-mono text-[11px] text-on-surface-variant">
        Equipo Lubanic · Centro Tecnológico Taller Luban (INATEC) · Prototipo Conceptual Vue 3
      </footer>
    </div>
  </div>
</template>
