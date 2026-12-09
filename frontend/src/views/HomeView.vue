<script setup lang="ts">
import { useSitracafeStore } from '@/stores/sitracafe'

const store = useSitracafeStore()

const modules = [
  {
    title: 'Pasaporte Digital de Lote',
    subtitle: 'Comprador Internacional · Escaneo QR',
    to: '/pasaporte',
    icon: 'verified',
    badge: 'Trazabilidad Pública',
    description:
      'Certificado verificable del micro-lote con origen georreferenciado, curvas de fermentación/secado IoT, polígono EUDR y dictamen externo Q-Grader.',
    accentClass: 'border-secondary/40 bg-secondary-container/50 text-on-secondary-fixed-variant',
  },
  {
    title: 'Visor Local del Productor',
    subtitle: 'Finca & Patio · Red Local BLE / Wi-Fi',
    to: '/visor',
    icon: 'sensors',
    badge: 'Operación Offline',
    description:
      'Instrumento de campo sin internet: semáforo de acidez pH, control térmico de secador solar (< 40 °C) y cola Store & Forward en el colector local.',
    accentClass: 'border-on-tertiary-container/40 bg-tertiary-fixed/60 text-on-tertiary-fixed-variant',
  },
  {
    title: 'Portal de Cooperativa',
    subtitle: 'Estación de Acopio · Cooperativa Dipilto R.L.',
    to: '/cooperativa',
    icon: 'inventory_2',
    badge: 'Acopio & Exportación',
    description:
      'Mesa de recepción de micro-lotes, validación de polígonos EUDR post-2020, estado de catación Q-Lab e impresión de etiquetas QR para exportación.',
    accentClass: 'border-primary/25 bg-surface-container-high text-primary',
  },
]
</script>

<template>
  <main class="mx-auto flex max-w-6xl flex-col gap-8 px-4 py-8 sm:px-6 lg:py-12">
    <section class="cert-corner-corner rounded-xl border border-outline-variant bg-surface-container-low p-6 sm:p-10">
      <div class="flex flex-col gap-6 lg:flex-row lg:items-end lg:justify-between">
        <div class="max-w-2xl">
          <h1 class="font-serif text-3xl font-bold tracking-tight text-primary sm:text-5xl">
            Trazabilidad de Café Especial desde el Patio hasta la Exportación
          </h1>
          <p class="mt-3 text-sm leading-relaxed text-on-surface-variant sm:text-base">
            Prototipo conceptual de <strong>SITRACAFE</strong> (Equipo Lubanic · Nicaragua Innova 2026). Selecciona un
            micro-lote en la barra superior y recorre las tres vistas responsivas del ecosistema.
          </p>
        </div>

        <div class="flex shrink-0 flex-col gap-1.5 rounded-lg border border-outline-variant bg-surface-container-lowest p-4 sm:min-w-[270px]">
          <div class="flex items-center justify-between gap-3">
            <span class="font-mono text-[11px] font-bold text-secondary">LOTE EN DEMOSTRACIÓN</span>
            <span class="rounded bg-secondary-container px-2 py-0.5 font-mono text-[10px] font-bold text-on-secondary-fixed-variant">
              {{ store.selectedLot.eudrStatus }}
            </span>
          </div>
          <p class="font-serif text-xl font-bold text-primary">{{ store.selectedLot.farm }}</p>
          <p class="font-mono text-xs tabular-nums text-on-surface-variant">
            {{ store.selectedLot.id }} · {{ store.selectedLot.variety }} {{ store.selectedLot.process }}
            <template v-if="store.selectedLot.scaScore">· SCA {{ store.selectedLot.scaScore }}</template>
          </p>
        </div>
      </div>
    </section>

    <section class="grid grid-cols-1 gap-5 md:grid-cols-3">
      <RouterLink
        v-for="mod in modules"
        :key="mod.to"
        :to="mod.to"
        class="group flex flex-col justify-between rounded-xl border border-outline-variant bg-surface-container-lowest p-6 transition-all duration-150 hover:-translate-y-0.5 hover:border-primary/50 hover:shadow-md"
      >
        <div>
          <div class="flex items-center justify-between gap-2">
            <span class="rounded border px-2 py-0.5 font-mono text-[10px] font-bold uppercase" :class="mod.accentClass">
              {{ mod.badge }}
            </span>
            <span class="material-symbols-outlined text-2xl text-primary transition-transform duration-150 group-hover:scale-110">
              {{ mod.icon }}
            </span>
          </div>
          <h2 class="mt-4 font-serif text-xl font-bold text-primary">{{ mod.title }}</h2>
          <p class="mt-1 font-mono text-[11px] text-on-surface-variant">{{ mod.subtitle }}</p>
          <p class="mt-3 text-sm leading-relaxed text-on-surface-variant">{{ mod.description }}</p>
        </div>

        <div class="mt-6 flex items-center gap-1.5 font-mono text-xs font-bold text-secondary">
          <span>Abrir vista interactiva</span>
          <span class="material-symbols-outlined text-base transition-transform duration-150 group-hover:translate-x-1">
            arrow_forward
          </span>
        </div>
      </RouterLink>
    </section>

    <footer class="border-t border-outline-variant/60 pt-5 text-center font-mono text-[11px] text-on-surface-variant">
      Equipo Lubanic · Centro Tecnológico Taller Luban (INATEC) · IV Rally Nacional de Innovación "Nicaragua Innova" 2026
    </footer>
  </main>
</template>
