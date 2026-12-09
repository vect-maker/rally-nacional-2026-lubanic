<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'
import EudrMap from '@/components/shared/EudrMap.vue'

defineProps<{
  lot: LotRecord
}>()
</script>

<template>
  <section
    id="origin"
    class="relative overflow-hidden rounded-xl border border-secondary/50 bg-secondary p-5 text-surface shadow-sm"
  >
    <div class="relative z-10 flex flex-col gap-3">
      <div class="flex flex-wrap items-start justify-between gap-2">
        <div class="flex items-start gap-2.5">
          <div class="mt-0.5 flex h-9 w-9 shrink-0 items-center justify-center rounded-lg border border-surface/20 bg-surface/10">
            <span class="material-symbols-outlined text-[20px] text-secondary-fixed">satellite_alt</span>
          </div>
          <div>
            <span class="mb-1 inline-block rounded bg-secondary-fixed px-2 py-0.5 font-mono text-[9px] font-bold tracking-wider text-on-secondary-fixed uppercase">
              Regulación EUDR · {{ lot.eudrStatus }}
            </span>
            <h3 class="font-serif text-base leading-snug font-bold text-surface">
              Conforme Normativa Europea EUDR
            </h3>
            <p class="mt-0.5 text-xs text-secondary-fixed-dim">
              Parcela satelitalmente auditada · Libre de deforestación post-2020.
            </p>
          </div>
        </div>
        <span class="rounded border border-secondary-fixed/40 px-2 py-0.5 font-mono text-[10px] font-bold text-secondary-fixed">
          VERIFICADO
        </span>
      </div>

      <EudrMap
        :center="lot.eudrCenter"
        :polygon="lot.eudrPolygon"
        :farm-name="lot.farm"
        :coordinates-label="lot.eudrCoordinates"
        height-class="h-44"
      />
    </div>
  </section>
</template>
