<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'

defineProps<{
  lot: LotRecord
}>()
</script>

<template>
  <section
    id="origin"
    class="relative overflow-hidden rounded-lg border border-secondary/50 bg-secondary p-4 text-surface shadow-md"
  >
    <div class="pointer-events-none absolute -top-3 -right-3 text-secondary-container/20">
      <span class="material-symbols-outlined text-[90px]">public</span>
    </div>

    <div class="relative z-10 flex flex-col gap-2">
      <div class="flex items-start gap-2.5">
        <div class="mt-0.5 flex h-8 w-8 shrink-0 items-center justify-center rounded border border-surface/20 bg-surface/10">
          <span class="material-symbols-outlined text-[20px] text-secondary-fixed">satellite_alt</span>
        </div>
        <div>
          <span class="mb-0.5 inline-block rounded bg-secondary-fixed px-1.5 py-0.5 font-mono text-[9px] font-bold tracking-wider text-on-secondary-fixed uppercase">
            Regulación EUDR
          </span>
          <h3 class="font-serif text-[14px] leading-snug font-bold text-surface">
            Conforme Normativa Europea EUDR
          </h3>
          <p class="mt-0.5 text-[11px] text-secondary-fixed-dim">
            Parcela satelitalmente auditada · Libre de deforestación post-2020.
          </p>
        </div>
      </div>

      <div class="mt-1 flex items-center justify-between rounded border border-surface/15 bg-primary/20 p-2 backdrop-blur-sm">
        <div class="flex items-center gap-1.5">
          <span class="material-symbols-outlined text-[16px] text-tertiary-fixed">pin_drop</span>
          <div>
            <span class="block font-mono text-[8px] text-surface/70 uppercase">Polígono Registrado</span>
            <span class="font-mono text-[11px] font-semibold text-surface">
              Dipilto ({{ lot.eudrCoordinates }})
            </span>
          </div>
        </div>
        <span class="rounded border border-secondary-fixed/40 px-1.5 py-0.5 font-mono text-[9px] text-secondary-fixed">
          VERIFICADO
        </span>
      </div>
    </div>
  </section>
</template>
