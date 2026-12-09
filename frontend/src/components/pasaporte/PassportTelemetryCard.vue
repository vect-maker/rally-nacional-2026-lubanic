<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'
import TelemetryChart from '@/components/shared/TelemetryChart.vue'

defineProps<{
  lot: LotRecord
}>()
</script>

<template>
  <section class="rounded-xl border border-outline-variant bg-surface-container-lowest p-5 shadow-xs">
    <div class="mb-3 flex items-center justify-between gap-2">
      <div class="flex items-center gap-1.5">
        <span class="material-symbols-outlined text-[18px] text-secondary">sensors</span>
        <h3 class="font-mono text-[11px] font-bold tracking-wider text-primary uppercase">Telemetría en Finca</h3>
      </div>
      <div class="flex items-center gap-1.5 rounded-full border border-secondary/30 bg-secondary-container/50 px-2.5 py-0.5">
        <span class="relative flex h-2 w-2">
          <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-secondary opacity-75"></span>
          <span class="relative inline-flex h-2 w-2 rounded-full bg-secondary"></span>
        </span>
        <span class="font-mono text-[9px] font-bold text-on-secondary-fixed-variant">IoT ACTIVO</span>
      </div>
    </div>

    <div class="mb-4 grid grid-cols-3 gap-2">
      <div class="rounded-lg border border-outline-variant/60 bg-surface-container-low p-2.5 text-center">
        <span class="block font-mono text-[9px] tracking-wider text-on-surface-variant uppercase">pH Ferment.</span>
        <span class="mt-0.5 block font-mono text-sm font-bold tabular-nums text-primary">{{ lot.telemetry.ph }}</span>
        <span class="font-mono text-[9px] font-semibold text-secondary">{{ lot.telemetry.phStatus }}</span>
      </div>
      <div class="rounded-lg border border-outline-variant/60 bg-surface-container-low p-2.5 text-center">
        <span class="block font-mono text-[9px] tracking-wider text-on-surface-variant uppercase">Temp. Máx.</span>
        <span class="mt-0.5 block font-mono text-sm font-bold tabular-nums text-primary">
          {{ lot.telemetry.maxTempC }} °C
        </span>
        <span class="font-mono text-[9px] text-on-surface-variant">&lt; 40 °C</span>
      </div>
      <div class="rounded-lg border border-outline-variant/60 bg-surface-container-low p-2.5 text-center">
        <span class="block font-mono text-[9px] tracking-wider text-on-surface-variant uppercase">Humedad</span>
        <span class="mt-0.5 block font-mono text-sm font-bold tabular-nums text-primary">
          {{ lot.telemetry.humidityPct }}%
        </span>
        <span class="font-mono text-[9px] font-semibold text-secondary">Grano Oro</span>
      </div>
    </div>

    <div class="rounded-lg border border-outline-variant/70 bg-surface-container-low p-3">
      <div class="mb-2 flex items-center justify-between font-mono text-[10px] text-on-surface-variant">
        <span>Curva pH y Temperatura (48h Auditadas)</span>
        <span class="font-bold text-secondary">{{ lot.telemetry.telemetryStatus }}</span>
      </div>
      <TelemetryChart :ph-series="lot.telemetry.phSeries" :temp-series="lot.telemetry.tempSeries" height-class="h-44" />
    </div>

    <div class="mt-3 flex items-center justify-between px-1 font-mono text-[10px] text-on-surface-variant">
      <span>Firmado: {{ lot.telemetry.collectorId }}</span>
      <span>Hash: {{ lot.telemetry.hashShort }}</span>
    </div>
  </section>
</template>
