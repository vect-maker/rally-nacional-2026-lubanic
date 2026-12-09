<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'
import QrPreviewSvg from '@/components/shared/QrPreviewSvg.vue'
import EudrMap from '@/components/shared/EudrMap.vue'

defineProps<{
  lot: LotRecord
}>()

defineEmits<{
  printLabel: [lotId: string]
}>()
</script>

<template>
  <div class="cert-corner-corner rounded-xl border border-outline-variant bg-surface-container-lowest p-5">
    <div class="flex items-start justify-between gap-3 border-b border-outline-variant/40 pb-3">
      <div>
        <span class="font-mono text-[10px] font-bold tracking-wider text-secondary uppercase">
          Inspector de Lote
        </span>
        <h3 class="mt-0.5 whitespace-nowrap font-serif text-xl font-bold text-primary sm:text-2xl">{{ lot.id }}</h3>
        <p class="font-mono text-[11px] text-on-surface-variant">{{ lot.packaging }}</p>
      </div>
      <div class="flex shrink-0 flex-col items-center rounded-lg border border-tertiary-container/30 bg-tertiary-fixed px-3 py-1.5 text-primary">
        <span class="font-serif text-xl leading-none font-bold tabular-nums">{{ lot.scaScore ?? 'Pend.' }}</span>
        <span class="font-mono text-[9px] font-bold tracking-wider text-on-tertiary-fixed-variant uppercase">
          SCA Q-Grade
        </span>
      </div>
    </div>

    <div class="grid grid-cols-2 gap-3 border-b border-outline-variant/30 py-3 text-xs text-on-surface">
      <div>
        <span class="font-mono text-[10px] font-semibold text-on-surface-variant uppercase">Productor</span>
        <p class="font-semibold text-primary">{{ lot.producer }}</p>
        <p class="text-[11px] text-on-surface-variant">{{ lot.farm }}</p>
      </div>
      <div>
        <span class="font-mono text-[10px] font-semibold text-on-surface-variant uppercase">Variedad &amp; Proceso</span>
        <p class="font-semibold text-primary">{{ lot.variety }} · {{ lot.process }}</p>
        <p class="font-mono text-[11px] tabular-nums text-on-surface-variant">
          {{ lot.altitudeMsnm.toLocaleString('en-US') }} msnm
        </p>
      </div>
    </div>

    <div class="my-3 flex flex-col items-center justify-center rounded-lg border border-outline-variant/40 bg-surface-container-low py-4">
      <QrPreviewSvg :code-label="`ID-${lot.id.replace('#', '')}-GP69`" />
      <span class="mt-2 font-mono text-[10px] tracking-wider text-on-surface-variant uppercase">
        Escaneo móvil: Pasaporte &amp; Telemetría
      </span>
    </div>

    <div class="flex flex-col gap-2 rounded-lg border border-outline-variant/40 bg-surface-container p-3">
      <div class="flex items-center justify-between gap-2">
        <div class="flex items-center gap-1.5">
          <span class="material-symbols-outlined text-[16px] text-secondary">travel_explore</span>
          <span class="font-mono text-[10px] font-bold text-on-surface uppercase">Polígono EUDR</span>
        </div>
        <span class="font-mono text-[10px] font-semibold text-secondary">Cero Deforestación</span>
      </div>

      <EudrMap
        :center="lot.eudrCenter"
        :polygon="lot.eudrPolygon"
        :farm-name="lot.farm"
        :coordinates-label="lot.eudrCoordinates"
        height-class="h-28"
        :interactive="false"
      />
    </div>

    <div class="mt-4 flex flex-col gap-2">
      <button
        type="button"
        class="flex w-full items-center justify-center gap-2 rounded bg-primary-container px-3 py-2.5 font-mono text-[11px] font-semibold tracking-wider text-surface uppercase shadow-sm transition-all hover:bg-primary active:scale-[0.98]"
        @click="$emit('printLabel', lot.id)"
      >
        <span class="material-symbols-outlined text-[18px] text-tertiary-fixed">print</span>
        <span>Imprimir Etiqueta Térmica (ZPL)</span>
      </button>
      <div class="flex gap-2">
        <RouterLink
          to="/pasaporte"
          class="flex flex-1 items-center justify-center gap-1 rounded border border-outline-variant py-2 font-mono text-[10px] font-semibold tracking-wider text-primary uppercase hover:bg-surface-container"
        >
          <span class="material-symbols-outlined text-[14px]">verified</span>
          Pasaporte
        </RouterLink>
        <RouterLink
          to="/visor"
          class="flex flex-1 items-center justify-center gap-1 rounded border border-outline-variant py-2 font-mono text-[10px] font-semibold tracking-wider text-primary uppercase hover:bg-surface-container"
        >
          <span class="material-symbols-outlined text-[14px]">sensors</span>
          Visor Finca
        </RouterLink>
      </div>
    </div>
  </div>
</template>
