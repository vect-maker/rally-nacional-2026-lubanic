<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'
import QrPreviewSvg from '@/components/shared/QrPreviewSvg.vue'

defineProps<{
  lot: LotRecord
}>()
</script>

<template>
  <div class="col-span-12 flex flex-col gap-4 xl:col-span-4">
    <div class="relative rounded-lg border-2 border-primary/20 bg-surface-container-low p-5 shadow-[0_4px_20px_-2px_rgba(62,39,18,0.08)]">
      <div class="rounded border border-outline-variant/40 bg-surface p-4">
        <div class="flex items-start justify-between border-b border-outline-variant/40 pb-3">
          <div>
            <span class="text-[11px] font-bold tracking-wider text-secondary uppercase">Pasaporte Digital de Lote</span>
            <h3 class="mt-0.5 font-serif text-[24px] font-bold text-primary">{{ lot.id }}</h3>
            <p class="font-mono text-[12px] text-on-surface-variant">{{ lot.packaging }}</p>
          </div>
          <div class="flex flex-col items-center rounded-lg border border-tertiary-container/30 bg-tertiary-fixed px-3 py-1.5 text-primary shadow-xs">
            <span class="font-serif text-[20px] leading-none font-bold">{{ lot.scaScore ?? 'Pend.' }}</span>
            <span class="font-mono text-[10px] font-bold tracking-wider text-tertiary uppercase">SCA Q-Grade</span>
          </div>
        </div>

        <div class="grid grid-cols-2 gap-2 border-b border-outline-variant/30 py-3 text-[12px] text-on-surface">
          <div>
            <span class="text-[11px] font-semibold text-on-surface-variant uppercase">Productor</span>
            <p class="font-semibold text-primary">{{ lot.producer }}</p>
            <p class="text-[11px] text-on-surface-variant">{{ lot.farm }}</p>
          </div>
          <div>
            <span class="text-[11px] font-semibold text-on-surface-variant uppercase">Variedad &amp; Proceso</span>
            <p class="font-semibold text-primary">{{ lot.variety }} · {{ lot.process }}</p>
            <p class="text-[11px] text-on-surface-variant">
              Dipilto, {{ lot.altitudeMsnm.toLocaleString('en-US') }} msnm
            </p>
          </div>
        </div>

        <div class="my-3 flex flex-col items-center justify-center rounded border border-outline-variant/30 bg-surface-container-low py-4">
          <QrPreviewSvg :code-label="`ID-${lot.id.replace('#', '')}-GP69`" />
          <span class="mt-2 text-[10px] tracking-wider text-on-surface-variant uppercase">
            Escaneo móvil: Historial &amp; Telemetría Finca
          </span>
        </div>

        <div class="flex flex-col gap-2 rounded border border-outline-variant/30 bg-surface-container p-3">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-1.5">
              <span class="material-symbols-outlined text-[16px] text-secondary">travel_explore</span>
              <span class="text-[11px] font-bold text-on-surface uppercase">Polígono GIS (EUDR)</span>
            </div>
            <span class="font-mono text-[10px] font-semibold text-secondary">100% Cero-Deforestación</span>
          </div>

          <div class="relative h-20 w-full overflow-hidden rounded border border-outline-variant/40 bg-secondary-container/30">
            <svg class="h-full w-full" viewBox="0 0 320 80" preserveAspectRatio="none">
              <path d="M0 60 Q80 35 160 50 T320 30 L320 80 L0 80 Z" fill="#99d4a4" fill-opacity="0.35" />
              <polygon
                points="90,18 185,12 230,42 175,65 80,55"
                fill="#326942"
                fill-opacity="0.22"
                stroke="#18512c"
                stroke-width="2"
                stroke-dasharray="4 2"
              />
            </svg>
            <div class="absolute bottom-1.5 left-1.5 flex items-center gap-1 rounded bg-primary-container/90 px-2 py-0.5 font-mono text-[9px] tracking-wider text-surface">
              <span class="material-symbols-outlined text-[11px] text-tertiary-fixed">pin_drop</span>
              {{ lot.eudrCoordinates }}
            </div>
          </div>
        </div>

        <div class="mt-4 flex flex-col gap-2">
          <button
            type="button"
            class="flex w-full items-center justify-center gap-2 rounded bg-primary px-3 py-2.5 text-[11px] font-semibold tracking-wider text-surface uppercase shadow-sm transition-all hover:bg-primary-container active:scale-[0.98]"
          >
            <span class="material-symbols-outlined text-[18px] text-tertiary-fixed">print</span>
            <span>Imprimir Etiqueta Térmica para Saco (ZPL)</span>
          </button>
          <div class="flex gap-2">
            <RouterLink
              to="/pasaporte"
              class="flex flex-1 items-center justify-center gap-1 rounded border border-outline-variant/60 py-1.5 text-[10px] font-semibold tracking-wider text-primary uppercase hover:bg-surface-container"
            >
              <span class="material-symbols-outlined text-[14px]">verified</span>
              Pasaporte
            </RouterLink>
            <RouterLink
              to="/visor"
              class="flex flex-1 items-center justify-center gap-1 rounded border border-outline-variant/60 py-1.5 text-[10px] font-semibold tracking-wider text-primary uppercase hover:bg-surface-container"
            >
              <span class="material-symbols-outlined text-[14px]">sensors</span>
              Telemetría
            </RouterLink>
          </div>
        </div>
      </div>
    </div>

    <div class="flex flex-col gap-2.5 rounded-lg border border-outline-variant/30 bg-surface-container-low p-4">
      <div class="flex items-center justify-between">
        <span class="text-[11px] font-bold tracking-wider text-primary uppercase">Sensores de Fermentación IoT</span>
        <span class="font-mono text-[12px] text-secondary">Activo</span>
      </div>
      <div class="grid grid-cols-3 gap-2 text-center">
        <div class="rounded border border-outline-variant/30 bg-surface p-2">
          <span class="block text-[9px] text-on-surface-variant uppercase">pH Promedio</span>
          <span class="font-mono text-[12px] font-bold text-primary">{{ lot.telemetry.ph }}</span>
          <span class="block font-mono text-[9px] font-medium text-secondary">{{ lot.telemetry.phStatus }}</span>
        </div>
        <div class="rounded border border-outline-variant/30 bg-surface p-2">
          <span class="block text-[9px] text-on-surface-variant uppercase">Temp Máx</span>
          <span class="font-mono text-[12px] font-bold text-primary">{{ lot.telemetry.maxTempC }} °C</span>
          <span class="block font-mono text-[9px] text-on-surface-variant">&lt; 40 °C</span>
        </div>
        <div class="rounded border border-outline-variant/30 bg-surface p-2">
          <span class="block text-[9px] text-on-surface-variant uppercase">Humedad Grano</span>
          <span class="font-mono text-[12px] font-bold text-primary">{{ lot.telemetry.humidityPct }}%</span>
          <span class="block font-mono text-[9px] font-medium text-secondary">Exportable</span>
        </div>
      </div>
    </div>
  </div>
</template>
