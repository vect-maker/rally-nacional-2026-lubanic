<script setup lang="ts">
defineProps<{
  series?: string
  status?: string
  hashShort?: string
}>()
</script>

<template>
  <section
    id="passport"
    class="cert-corner-corner rounded-xl border border-outline-variant bg-surface-container-low p-5"
  >
    <div class="mb-3 flex flex-wrap items-center justify-between gap-2">
      <div class="inline-flex items-center gap-1.5 rounded border border-secondary/30 bg-secondary-container/60 px-2 py-0.5">
        <span class="material-symbols-outlined fill text-[14px] text-secondary">verified</span>
        <span class="font-mono text-[10px] font-bold tracking-wider text-on-secondary-fixed-variant uppercase">
          Hash SHA-256 Verificado
        </span>
      </div>
      <span class="font-mono text-[10px] font-medium text-on-surface-variant">
        {{ hashShort ?? '0x9f3b...d28a' }}
      </span>
    </div>

    <div class="py-1 text-center sm:text-left">
      <h1 class="font-serif text-2xl leading-tight font-bold tracking-tight text-primary sm:text-3xl">
        Pasaporte Digital de Lote
      </h1>
      <p class="mt-1 font-mono text-[11px] font-medium tracking-wide text-on-surface-variant">
        Certificado Oficial de Cosecha · Nicaragua Innova 2026
      </p>
    </div>

    <div class="guilloche-border my-3 h-[3px] w-full opacity-30"></div>

    <div class="flex flex-wrap items-center justify-between gap-2 font-mono text-[10px] text-on-surface-variant">
      <span>SERIE: {{ series ?? 'NIC-NS-2026' }}</span>
      <span class="font-semibold text-secondary">ESTADO: {{ status ?? 'AUDITADO & LIBERADO' }}</span>
    </div>
  </section>
</template>
