<script setup lang="ts"></script>

<template>
  <section class="grid grid-cols-1 gap-5 sm:grid-cols-2 xl:grid-cols-4">
    <div class="relative flex flex-col justify-between overflow-hidden rounded border border-outline-variant/30 bg-surface-container-low p-4 shadow-[0_2px_8px_rgba(62,39,18,0.03)]">
      <div class="flex items-start justify-between">
        <span class="text-[11px] font-semibold tracking-wider text-on-surface-variant uppercase">Total Acopiado</span>
        <span class="rounded bg-surface-container p-1.5 text-primary">
          <span class="material-symbols-outlined text-[20px]">scale</span>
        </span>
      </div>
      <div class="mt-2">
        <div class="flex items-baseline gap-2">
          <span class="font-serif text-[24px] font-bold text-primary">485.6</span>
          <span class="font-mono text-[12px] text-on-surface-variant">Quintales</span>
        </div>
        <p class="mt-1 flex items-center gap-1 font-mono text-[10px] font-medium text-secondary">
          <span class="material-symbols-outlined text-[14px]">trending_up</span>
          Micro-lotes especiales en bodega
        </p>
      </div>
    </div>

    <div class="relative flex flex-col justify-between overflow-hidden rounded border border-outline-variant/30 bg-surface-container-low p-4 shadow-[0_2px_8px_rgba(62,39,18,0.03)]">
      <div class="flex items-start justify-between">
        <span class="text-[11px] font-semibold tracking-wider text-on-surface-variant uppercase">Consistencia IoT</span>
        <span class="rounded bg-secondary-fixed p-1.5 text-on-secondary-fixed">
          <span class="material-symbols-outlined text-[20px]">sensors</span>
        </span>
      </div>
      <div class="mt-2">
        <div class="flex items-baseline gap-2">
          <span class="font-serif text-[24px] font-bold text-secondary">94.8%</span>
          <span class="font-mono text-[10px] text-on-surface-variant">Estabilidad</span>
        </div>
        <p class="mt-1 font-mono text-[10px] text-on-surface-variant">pH y secado en rango óptimo</p>
      </div>
    </div>

    <div class="relative flex flex-col justify-between overflow-hidden rounded border border-outline-variant/30 bg-surface-container-low p-4 shadow-[0_2px_8px_rgba(62,39,18,0.03)]">
      <div class="flex items-start justify-between">
        <span class="text-[11px] font-semibold tracking-wider text-on-surface-variant uppercase">Cumplimiento EUDR</span>
        <span class="rounded bg-secondary-fixed p-1.5 text-on-secondary-fixed">
          <span class="material-symbols-outlined text-[20px]">verified_user</span>
        </span>
      </div>
      <div class="mt-2">
        <div class="flex items-baseline gap-2">
          <span class="font-serif text-[24px] font-bold text-secondary">100%</span>
          <span class="font-mono text-[10px] font-medium text-secondary">Conformidad</span>
        </div>
        <p class="mt-1 font-mono text-[10px] text-on-surface-variant">Polígono satelital verificado</p>
      </div>
    </div>

    <div class="relative flex flex-col justify-between overflow-hidden rounded border border-outline-variant/30 bg-surface-container-low p-4 shadow-[0_2px_8px_rgba(62,39,18,0.03)]">
      <div class="flex items-start justify-between">
        <span class="text-[11px] font-semibold tracking-wider text-on-surface-variant uppercase">Esperando Catación Q</span>
        <span class="rounded bg-tertiary-fixed p-1.5 text-on-tertiary-fixed">
          <span class="material-symbols-outlined text-[20px]">lab_profile</span>
        </span>
      </div>
      <div class="mt-2">
        <div class="flex items-baseline gap-2">
          <span class="font-serif text-[24px] font-bold text-primary">6</span>
          <span class="font-mono text-[12px] text-on-surface-variant">Lotes Listos</span>
        </div>
        <p class="mt-1 font-mono text-[10px] font-medium text-tertiary-container">
          Programados para laboratorio externo
        </p>
      </div>
    </div>
  </section>
</template>
