<script setup lang="ts">
defineProps<{
  storedReadings: number
  batteryPct: number
}>()
</script>

<template>
  <section class="sunlight-contrast-shadow rounded-lg border border-outline bg-surface-container p-4">
    <div class="flex items-center justify-between border-b border-outline-variant pb-1">
      <div class="flex items-center gap-1.5">
        <span class="material-symbols-outlined text-base text-primary">dns</span>
        <span class="text-[10px] font-bold tracking-wider text-primary uppercase">DIAGNÓSTICO LOCAL HUB</span>
      </div>
      <span class="rounded border border-outline-variant bg-surface-container-lowest px-1.5 py-0.5 font-mono text-[10px] font-bold text-primary">
        STORE &amp; FORWARD
      </span>
    </div>

    <div class="mt-2 space-y-1 font-mono text-[10px]">
      <div class="flex items-center justify-between border-b border-outline-variant/40 py-1">
        <span class="text-on-surface-variant">Dispositivo:</span>
        <span class="font-semibold text-primary">Colector Local Hub #04</span>
      </div>
      <div class="flex items-center justify-between border-b border-outline-variant/40 py-1">
        <span class="text-on-surface-variant">Memoria local:</span>
        <span class="rounded bg-primary-fixed/30 px-1 py-0.5 font-bold text-primary">
          {{ storedReadings.toLocaleString('en-US') }} lecturas guardadas en frío
        </span>
      </div>
      <div class="flex items-center justify-between border-b border-outline-variant/40 py-1">
        <span class="text-on-surface-variant">Estado enlace Gateway:</span>
        <span class="flex items-center gap-1 font-semibold text-on-tertiary-container">
          <span class="material-symbols-outlined text-xs">hourglass_top</span>
          Sincronización en cola (asíncrona)
        </span>
      </div>
      <div class="flex items-center justify-between py-1">
        <span class="text-on-surface-variant">Batería sensores:</span>
        <span class="flex items-center gap-1 font-bold text-secondary">
          <span class="material-symbols-outlined text-sm font-bold text-secondary">solar_power</span>
          <span class="material-symbols-outlined text-sm font-bold text-secondary">battery_charging_full</span>
          {{ batteryPct }}% (Panel Solar)
        </span>
      </div>
    </div>
  </section>
</template>
