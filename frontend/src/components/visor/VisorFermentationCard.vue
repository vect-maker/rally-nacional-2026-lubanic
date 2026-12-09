<script setup lang="ts">
defineProps<{
  ph: number
  tempC: number
}>()
</script>

<template>
  <section class="sunlight-contrast-shadow relative overflow-hidden rounded-xl border border-primary/20 bg-surface-container-low p-4">
    <div class="pointer-events-none absolute inset-1 rounded-lg border border-primary/10"></div>

    <div class="relative z-10 mb-2 flex items-start justify-between">
      <div>
        <span class="block font-mono text-[10px] font-bold tracking-widest text-on-tertiary-container uppercase">
          Módulo Fermentación
        </span>
        <h2 class="font-serif text-[20px] font-bold text-primary">Pila de Fermentación #02</h2>
      </div>
      <div class="inline-flex items-center gap-1 rounded-full bg-secondary px-2 py-1 text-on-secondary shadow-sm">
        <span class="material-symbols-outlined fill text-sm font-bold">check_circle</span>
        <span class="text-[10px] font-bold tracking-wider">ESTADO ÓPTIMO</span>
      </div>
    </div>

    <div class="relative z-10 my-2 grid grid-cols-2 gap-2">
      <div class="flex flex-col justify-between rounded-lg border-2 border-primary/20 bg-surface-container-lowest p-2">
        <div class="mb-1 flex items-center justify-between text-on-surface-variant">
          <span class="text-[10px] font-bold tracking-wide uppercase">Acidez pH</span>
          <span class="material-symbols-outlined text-sm text-secondary">science</span>
        </div>
        <div class="my-1 flex items-baseline gap-1">
          <span class="font-serif text-4xl font-extrabold tracking-tight text-primary">{{ ph.toFixed(1) }}</span>
          <span class="font-mono text-[10px] font-bold text-secondary">pH</span>
        </div>
        <div class="flex items-center gap-0.5 font-mono text-xs font-semibold text-secondary">
          <span class="material-symbols-outlined text-xs">arrow_drop_down</span>
          -0.15 / 4h
        </div>
      </div>

      <div class="flex flex-col justify-between rounded-lg border border-outline-variant bg-surface-container-lowest p-2">
        <div class="mb-1 flex items-center justify-between text-on-surface-variant">
          <span class="text-[10px] font-bold tracking-wide uppercase">Temp Masa</span>
          <span class="material-symbols-outlined text-sm text-on-tertiary-container">device_thermostat</span>
        </div>
        <div class="my-1 flex items-baseline gap-1">
          <span class="font-serif text-4xl font-extrabold tracking-tight text-primary">{{ tempC.toFixed(1) }}</span>
          <span class="font-mono text-[10px] font-bold text-on-surface-variant">°C</span>
        </div>
        <div class="flex items-center gap-0.5 font-mono text-xs font-medium text-on-surface-variant">
          <span class="material-symbols-outlined text-xs text-secondary">horizontal_rule</span>
          Estable ±0.3°C
        </div>
      </div>
    </div>

    <div class="relative z-10 mb-2 rounded-r-lg border-l-4 border-secondary bg-secondary/10 p-2">
      <div class="flex items-start gap-1">
        <span class="material-symbols-outlined mt-0.5 shrink-0 text-base text-secondary">eco</span>
        <p class="text-[12px] font-medium text-primary">
          <strong class="font-semibold text-secondary">Rango óptimo para lavado alcanzado (4.2 - 4.5).</strong>
          Listo para lavar sin sobrefermentación.
        </p>
      </div>
    </div>

    <div class="relative z-10 rounded-lg border border-outline-variant/80 bg-surface-container-lowest p-2">
      <div class="mb-2 flex items-center justify-between">
        <span class="flex items-center gap-1 font-mono text-[10px] font-bold text-primary">
          <span class="material-symbols-outlined text-xs text-primary">timeline</span>
          CURVA DE CINÉTICA pH (ÚLTIMAS 36h)
        </span>
        <span class="font-mono text-[10px] text-outline">Pila Anaeróbica</span>
      </div>
      <div class="h-24 w-full pt-1 pb-2">
        <svg class="h-full w-full overflow-visible" preserveAspectRatio="none" viewBox="0 0 320 80">
          <defs>
            <linearGradient id="visorGradientPh" x1="0%" x2="0%" y1="0%" y2="100%">
              <stop offset="0%" stop-color="#326942" stop-opacity="0.35" />
              <stop offset="100%" stop-color="#326942" stop-opacity="0.0" />
            </linearGradient>
          </defs>
          <rect fill="#b2eebc" fill-opacity="0.28" height="18" rx="2" width="320" x="0" y="48" />
          <line opacity="0.6" stroke="#326942" stroke-dasharray="3,3" stroke-width="0.8" x1="0" x2="320" y1="48" y2="48" />
          <line opacity="0.6" stroke="#326942" stroke-dasharray="3,3" stroke-width="0.8" x1="0" x2="320" y1="66" y2="66" />
          <line stroke="#d3c4ba" stroke-dasharray="2,2" stroke-width="0.75" x1="0" x2="320" y1="10" y2="10" />
          <line stroke="#d3c4ba" stroke-dasharray="2,2" stroke-width="0.75" x1="0" x2="320" y1="35" y2="35" />
          <polygon fill="url(#visorGradientPh)" points="10,12 60,18 120,32 180,44 240,55 310,61 310,75 10,75" />
          <polyline
            fill="none"
            points="10,12 60,18 120,32 180,44 240,55 310,61"
            stroke="#261302"
            stroke-linecap="round"
            stroke-linejoin="round"
            stroke-width="2.5"
          />
          <circle cx="10" cy="12" fill="#261302" r="3" stroke="#ffffff" stroke-width="1.5" />
          <circle cx="120" cy="32" fill="#261302" r="2.5" stroke="#ffffff" stroke-width="1" />
          <circle cx="240" cy="55" fill="#261302" r="2.5" stroke="#ffffff" stroke-width="1" />
          <circle cx="310" cy="61" fill="#326942" r="4.5" stroke="#ffffff" stroke-width="2" />
        </svg>
      </div>
      <div class="flex items-center justify-between border-t border-outline-variant/60 pt-1 font-mono text-[10px] text-outline">
        <span>0h (pH 5.8)</span>
        <span>12h</span>
        <span>24h</span>
        <span class="font-bold text-secondary">36h Ahora (pH {{ ph.toFixed(1) }})</span>
      </div>
    </div>
  </section>
</template>
