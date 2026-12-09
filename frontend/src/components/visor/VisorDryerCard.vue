<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps<{
  dryerTempC: number
  moisturePct: number
}>()

const tempBarPct = computed(() => Math.min(100, Math.round((props.dryerTempC / 45) * 1000) / 10))
</script>

<template>
  <section class="sunlight-contrast-shadow relative rounded-xl border border-primary/20 bg-surface-container-low p-4">
    <div class="pointer-events-none absolute inset-1 rounded-lg border border-primary/10"></div>

    <div class="relative z-10 mb-2 flex items-start justify-between">
      <div>
        <span class="block font-mono text-[10px] font-bold tracking-widest text-on-tertiary-container uppercase">
          Monitoreo de Secado
        </span>
        <h2 class="font-serif text-[20px] font-bold text-primary">Secador Solar #01</h2>
      </div>
      <div class="inline-flex items-center gap-1 rounded-full border border-secondary bg-surface-container-lowest px-2 py-1 text-secondary shadow-sm">
        <span class="material-symbols-outlined text-sm font-bold">wb_sunny</span>
        <span class="text-[10px] font-bold tracking-wider">Secado Seguro</span>
      </div>
    </div>

    <div class="relative z-10 space-y-4">
      <div class="rounded-lg border border-outline-variant bg-surface-container-lowest p-2">
        <div class="mb-1 flex items-baseline justify-between">
          <span class="text-[10px] font-bold text-on-surface-variant uppercase">Temperatura Carpa Solar</span>
          <div class="flex items-baseline gap-1">
            <span class="font-serif text-2xl font-bold text-primary">{{ dryerTempC.toFixed(1) }}</span>
            <span class="font-mono text-[10px] font-bold text-on-surface-variant">°C</span>
          </div>
        </div>
        <div class="relative my-1 h-3 w-full overflow-hidden rounded-full bg-surface-container-high">
          <div class="h-full rounded-full bg-on-tertiary-container" :style="{ width: `${tempBarPct}%` }"></div>
          <div class="absolute top-0 bottom-0 z-20 w-0.5 bg-error" style="left: 88.8%"></div>
        </div>
        <div class="flex items-center justify-between pt-1 font-mono text-[10px]">
          <span class="font-medium text-secondary">Zona Segura (&lt; 38°C)</span>
          <span class="flex items-center gap-0.5 font-bold text-error">
            <span class="material-symbols-outlined text-xs">warning</span>
            Máximo 40 °C (Crítico)
          </span>
        </div>
      </div>

      <div class="rounded-lg border border-outline-variant bg-surface-container-lowest p-2">
        <div class="mb-1 flex items-baseline justify-between">
          <span class="text-[10px] font-bold text-on-surface-variant uppercase">Humedad en Grano Pergamino</span>
          <span class="font-mono text-[12px] font-bold text-primary">{{ moisturePct.toFixed(1) }}%</span>
        </div>
        <div class="relative my-1 h-3 w-full overflow-hidden rounded-full bg-surface-container-high">
          <div class="h-full rounded-full bg-secondary" style="width: 68%"></div>
        </div>
        <div class="flex items-center justify-between pt-1 font-mono text-[10px]">
          <span class="text-on-surface-variant">
            Humedad actual: <strong>{{ moisturePct.toFixed(1) }}%</strong>
          </span>
          <span class="rounded bg-secondary/10 px-1 font-bold text-secondary">Meta: 11 - 12%</span>
        </div>
        <p class="mt-1 text-[10px] italic text-outline">
          Aprox. 6-8 horas adicionales de insolación indirecta restantes.
        </p>
      </div>
    </div>
  </section>
</template>
