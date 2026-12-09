<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'

defineProps<{
  lot: LotRecord
}>()
</script>

<template>
  <section class="relative overflow-hidden rounded-lg border border-primary-container/25 bg-surface-container-lowest p-4 shadow-sm">
    <div class="pointer-events-none absolute -right-6 -bottom-6 text-primary/[0.03] select-none">
      <span class="material-symbols-outlined text-[140px]">coffee</span>
    </div>

    <div class="relative z-10 flex flex-col gap-2 rounded border border-primary-container/10 p-4">
      <div class="flex items-center justify-between border-b border-dashed border-outline-variant pb-2">
        <div>
          <span class="block font-mono text-[10px] tracking-wider text-on-surface-variant uppercase">
            Identificador de Lote
          </span>
          <span class="font-mono text-sm font-bold tracking-tight text-primary">{{ lot.id }}</span>
        </div>
        <div class="flex items-center gap-1 rounded border border-outline-variant/60 bg-surface-container-high px-2 py-1">
          <span class="material-symbols-outlined text-[16px] text-secondary">psychiatry</span>
          <span class="text-[10px] font-semibold tracking-wider text-primary">MICRO-LOTE</span>
        </div>
      </div>

      <div class="pt-1">
        <div class="flex items-start justify-between">
          <div>
            <h2 class="font-serif text-[20px] font-bold text-primary">{{ lot.farm }}</h2>
            <div class="mt-0.5 flex items-center gap-1 text-on-surface-variant">
              <span class="material-symbols-outlined text-[14px] text-secondary">distance</span>
              <p class="text-[12px]">{{ lot.region }}</p>
            </div>
          </div>
          <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded border border-outline-variant bg-surface-container-low text-primary">
            <span class="material-symbols-outlined text-[20px]">landscape</span>
          </div>
        </div>
      </div>

      <div class="mt-2 grid grid-cols-2 gap-2 border-t border-outline-variant/50 pt-2">
        <div class="rounded border border-primary-container/10 bg-surface-container-low p-2">
          <div class="mb-0.5 flex items-center gap-1 text-on-surface-variant">
            <span class="material-symbols-outlined text-[13px] text-on-tertiary-container">energy_savings_leaf</span>
            <span class="font-mono text-[9px] tracking-wider uppercase">Variedad</span>
          </div>
          <p class="text-[13px] font-bold text-primary">{{ lot.variety }}</p>
        </div>

        <div class="rounded border border-primary-container/10 bg-surface-container-low p-2">
          <div class="mb-0.5 flex items-center gap-1 text-on-surface-variant">
            <span class="material-symbols-outlined text-[13px] text-on-tertiary-container">water_drop</span>
            <span class="font-mono text-[9px] tracking-wider uppercase">Proceso</span>
          </div>
          <p class="text-[13px] font-bold text-primary">{{ lot.process }}</p>
        </div>

        <div class="rounded border border-primary-container/10 bg-surface-container-low p-2">
          <div class="mb-0.5 flex items-center gap-1 text-on-surface-variant">
            <span class="material-symbols-outlined text-[13px] text-on-tertiary-container">height</span>
            <span class="font-mono text-[9px] tracking-wider uppercase">Altura</span>
          </div>
          <p class="text-[13px] font-bold text-primary">{{ lot.altitudeMsnm.toLocaleString('en-US') }} msnm</p>
        </div>

        <div class="rounded border border-primary-container/10 bg-surface-container-low p-2">
          <div class="mb-0.5 flex items-center gap-1 text-on-surface-variant">
            <span class="material-symbols-outlined text-[13px] text-on-tertiary-container">scale</span>
            <span class="font-mono text-[9px] tracking-wider uppercase">Peso Lote</span>
          </div>
          <p class="text-[13px] font-bold text-primary">{{ lot.weightLabel }}</p>
        </div>
      </div>
    </div>
  </section>
</template>
