<script setup lang="ts">
defineProps<{
  series?: string
  status?: string
}>()
</script>

<template>
  <section
    id="passport"
    class="cert-corner-corner relative rounded-lg border border-primary-container/20 bg-surface-container-low p-4 shadow-sm"
  >
    <div class="mb-2 flex items-start justify-between">
      <div class="inline-flex items-center gap-1 rounded border border-secondary/30 bg-surface-container-highest/60 px-1.5 py-0.5">
        <span class="material-symbols-outlined fill text-[14px] text-secondary">verified</span>
        <span class="font-mono text-[9px] font-semibold tracking-wider text-on-secondary-fixed-variant uppercase">
          Hash SHA-256 Verificado
        </span>
      </div>
      <div class="flex items-center gap-1 rounded border border-outline-variant/60 px-1.5 py-0.5 font-mono text-[10px] text-primary/70">
        <span class="material-symbols-outlined text-[13px]">g_translate</span>
        <span>ES · NIO</span>
      </div>
    </div>

    <div class="pt-1 pb-2 text-center">
      <div class="mb-0.5 text-[10px] font-bold tracking-[0.2em] text-on-tertiary-container uppercase">
        Certificado Oficial de Cosecha
      </div>
      <h1 class="font-serif text-[24px] leading-tight font-semibold tracking-tight text-primary">
        PASAPORTE DIGITAL DE LOTE
      </h1>
      <div class="mt-1 flex items-center justify-center gap-2">
        <div class="h-[1px] w-6 bg-outline-variant"></div>
        <p class="font-mono text-[11px] font-medium tracking-wide text-on-surface-variant">
          Nicaragua Innova 2026
        </p>
        <div class="h-[1px] w-6 bg-outline-variant"></div>
      </div>
    </div>

    <div class="guilloche-border my-1 h-[3px] w-full opacity-30"></div>
    <div class="flex items-center justify-between px-1 pt-1 font-mono text-[9px] text-on-surface-variant/80">
      <span>SERIE: {{ series ?? 'NIC-NS-2026' }}</span>
      <span>ESTADO: {{ status ?? 'AUDITADO & LIBERADO' }}</span>
    </div>
  </section>
</template>
