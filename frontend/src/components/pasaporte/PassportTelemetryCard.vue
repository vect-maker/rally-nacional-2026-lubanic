<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'

defineProps<{
  lot: LotRecord
}>()
</script>

<template>
  <section class="rounded-lg border border-primary-container/20 bg-surface-container-lowest p-4 shadow-sm">
    <div class="mb-3 flex items-center justify-between">
      <div class="flex items-center gap-1.5">
        <span class="material-symbols-outlined text-[18px] text-secondary">sensors</span>
        <h3 class="text-[11px] font-bold tracking-normal text-primary uppercase">Telemetría en Finca</h3>
      </div>
      <div class="flex items-center gap-1.5 rounded-full border border-secondary/30 bg-secondary-container/40 px-2 py-0.5">
        <span class="relative flex h-2 w-2">
          <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-secondary opacity-75"></span>
          <span class="relative inline-flex h-2 w-2 rounded-full bg-secondary"></span>
        </span>
        <span class="font-mono text-[9px] font-bold text-on-secondary-fixed-variant">IoT ACTIVO</span>
      </div>
    </div>

    <div class="mb-3 grid grid-cols-3 gap-1.5">
      <div class="rounded border border-outline-variant/50 bg-surface-container-low p-2 text-center">
        <span class="block font-mono text-[8px] tracking-wider text-on-surface-variant uppercase">pH Ferment.</span>
        <span class="mt-0.5 block font-mono text-sm font-bold text-primary">{{ lot.telemetry.ph }}</span>
        <span class="font-mono text-[8px] font-semibold text-secondary">{{ lot.telemetry.phStatus }}</span>
      </div>
      <div class="rounded border border-outline-variant/50 bg-surface-container-low p-2 text-center">
        <span class="block font-mono text-[8px] tracking-wider text-on-surface-variant uppercase">Temp. Máx.</span>
        <span class="mt-0.5 block font-mono text-sm font-bold text-primary">{{ lot.telemetry.maxTempC }} °C</span>
        <span class="font-mono text-[8px] text-on-surface-variant">&lt; 40 °C</span>
      </div>
      <div class="rounded border border-outline-variant/50 bg-surface-container-low p-2 text-center">
        <span class="block font-mono text-[8px] tracking-wider text-on-surface-variant uppercase">Humedad</span>
        <span class="mt-0.5 block font-mono text-sm font-bold text-primary">{{ lot.telemetry.humidityPct }}%</span>
        <span class="font-mono text-[8px] font-semibold text-secondary">Grano Oro</span>
      </div>
    </div>

    <div class="rounded border border-outline-variant/60 bg-surface-container-low p-2.5">
      <div class="mb-1 flex items-center justify-between font-mono text-[9px] text-on-surface-variant">
        <span>Curva de Descenso pH (Tanque 02)</span>
        <span class="font-bold text-secondary">48 Horas Auditadas</span>
      </div>
      <div class="relative h-20 w-full pt-1">
        <svg class="h-full w-full overflow-visible" preserveAspectRatio="none" viewBox="0 0 300 70">
          <line stroke="#d3c4ba" stroke-dasharray="2 3" stroke-width="0.7" x1="0" x2="300" y1="10" y2="10" />
          <line stroke="#d3c4ba" stroke-dasharray="2 3" stroke-width="0.7" x1="0" x2="300" y1="35" y2="35" />
          <line stroke="#d3c4ba" stroke-dasharray="2 3" stroke-width="0.7" x1="0" x2="300" y1="60" y2="60" />
          <path d="M 0 15 Q 75 18, 150 32 T 300 52 L 300 70 L 0 70 Z" fill="#326942" fill-opacity="0.08" />
          <path d="M 0 15 Q 75 18, 150 32 T 300 52" fill="none" stroke="#326942" stroke-linecap="round" stroke-width="2.5" />
          <circle cx="0" cy="15" fill="#261302" r="3" stroke="#FAF8F5" stroke-width="1.5" />
          <circle cx="150" cy="32" fill="#326942" r="3.5" stroke="#FAF8F5" stroke-width="1.5" />
          <circle cx="298" cy="52" fill="#C88A2C" r="4" stroke="#FAF8F5" stroke-width="1.5" />
        </svg>
      </div>
      <div class="mt-1 flex items-center justify-between font-mono text-[9px] text-on-surface-variant/80">
        <span>0h (pH 5.8)</span>
        <span>24h (pH 4.9)</span>
        <span class="font-bold text-primary">48h (pH {{ lot.telemetry.ph }} Fin)</span>
      </div>
    </div>

    <div class="mt-2 flex items-center justify-between px-1 font-mono text-[9px] text-on-surface-variant/70">
      <span>Firmado: {{ lot.telemetry.collectorId }}</span>
      <span>Hash: {{ lot.telemetry.hashShort }}</span>
    </div>
  </section>
</template>
