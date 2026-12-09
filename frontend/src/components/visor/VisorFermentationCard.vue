<script setup lang="ts">
import { computed } from 'vue'
import TelemetryChart from '@/components/shared/TelemetryChart.vue'

const props = defineProps<{
  ph: number
  tempC: number
}>()

const phSeries = computed(() => [5.8, 5.4, 5.1, 4.9, 4.65, 4.45, props.ph])
</script>

<template>
  <section class="sunlight-contrast-shadow flex flex-col justify-between rounded-xl border border-outline-variant bg-surface-container-low p-5">
    <div>
      <div class="mb-4 flex items-start justify-between gap-2">
        <div>
          <h2 class="font-serif text-xl font-bold text-primary">Pila de Fermentación #02</h2>
          <p class="font-mono text-[10px] font-medium text-on-surface-variant">Sonda pH + Termopar Masa</p>
        </div>
        <div class="inline-flex shrink-0 items-center gap-1 rounded-full bg-secondary px-2.5 py-1 text-on-secondary shadow-xs">
          <span class="material-symbols-outlined fill text-sm font-bold">check_circle</span>
          <span class="font-mono text-[10px] font-bold tracking-wider">ÓPTIMO</span>
        </div>
      </div>

      <div class="grid grid-cols-2 gap-3">
        <div class="flex flex-col justify-between rounded-lg border border-primary/20 bg-surface-container-lowest p-3">
          <div class="mb-1 flex items-center justify-between text-on-surface-variant">
            <span class="font-mono text-[10px] font-bold tracking-wide uppercase">Acidez pH</span>
            <span class="material-symbols-outlined text-sm text-secondary">science</span>
          </div>
          <div class="my-1 flex items-baseline gap-1">
            <span class="font-serif text-3xl font-extrabold tracking-tight tabular-nums text-primary sm:text-4xl">
              {{ ph.toFixed(2) }}
            </span>
            <span class="font-mono text-[10px] font-bold text-secondary">pH</span>
          </div>
          <div class="flex items-center gap-0.5 font-mono text-xs font-semibold text-secondary">
            <span class="material-symbols-outlined text-xs">arrow_drop_down</span>
            -0.15 / 4h
          </div>
        </div>

        <div class="flex flex-col justify-between rounded-lg border border-outline-variant bg-surface-container-lowest p-3">
          <div class="mb-1 flex items-center justify-between text-on-surface-variant">
            <span class="font-mono text-[10px] font-bold tracking-wide uppercase">Temp Masa</span>
            <span class="material-symbols-outlined text-sm text-on-tertiary-container">device_thermostat</span>
          </div>
          <div class="my-1 flex items-baseline gap-1">
            <span class="font-serif text-3xl font-extrabold tracking-tight tabular-nums text-primary sm:text-4xl">
              {{ tempC.toFixed(1) }}
            </span>
            <span class="font-mono text-[10px] font-bold text-on-surface-variant">°C</span>
          </div>
          <div class="flex items-center gap-0.5 font-mono text-xs font-medium text-on-surface-variant">
            <span class="material-symbols-outlined text-xs">trending_flat</span>
            Estable
          </div>
        </div>
      </div>
    </div>

    <div class="mt-4 rounded-lg border border-outline-variant bg-surface-container-lowest p-3">
      <div class="mb-1 flex items-center justify-between font-mono text-[10px]">
        <span class="font-semibold text-on-surface-variant uppercase">Curva pH (Ventana 4.2 – 4.5)</span>
        <span class="font-bold text-secondary">{{ ph.toFixed(2) }} pH</span>
      </div>
      <TelemetryChart :ph-series="phSeries" :show-temp="false" height-class="h-28" />
    </div>
  </section>
</template>
