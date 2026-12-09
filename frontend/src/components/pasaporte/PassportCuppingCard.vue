<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'

defineProps<{
  lot: LotRecord
}>()

const noteIcons: Record<string, string> = {
  Jazmín: 'local_florist',
  'Acidez cítrica brillante': 'flare',
  Durazno: 'nutrition',
  'Cuerpo meloso': 'cookie',
}
</script>

<template>
  <section
    id="cupping"
    class="relative rounded-lg border-2 border-primary-container/30 bg-surface-container-lowest p-4 shadow-sm"
  >
    <div class="flex flex-col items-center text-center">
      <div class="relative my-1 flex h-28 w-28 items-center justify-center">
        <svg class="absolute inset-0 h-full w-full text-on-tertiary-container" fill="none" stroke="currentColor" viewBox="0 0 100 100">
          <circle class="opacity-40" cx="50" cy="50" r="44" stroke-dasharray="3 2" stroke-width="1.5" />
          <circle class="opacity-70" cx="50" cy="50" r="41" stroke-width="1" />
          <path class="opacity-80" d="M 22 65 C 18 50, 24 32, 40 22 C 34 26, 30 36, 32 48 C 26 50, 23 58, 22 65 Z" fill="currentColor" />
          <path class="opacity-80" d="M 78 65 C 82 50, 76 32, 60 22 C 66 26, 70 36, 68 48 C 74 50, 77 58, 78 65 Z" fill="currentColor" />
        </svg>

        <div class="relative z-10 flex h-20 w-20 flex-col items-center justify-center rounded-full border border-on-tertiary-container bg-surface-container-low shadow-inner">
          <span class="font-mono text-[9px] font-bold tracking-widest text-on-tertiary-container uppercase">PUNTAJE</span>
          <div class="mt-0.5 font-serif text-[22px] leading-none font-bold text-primary">
            {{ lot.scaScore ?? 'Pend.' }}
          </div>
          <div class="mt-0.5 flex text-[11px] text-on-tertiary-container">
            <span class="material-symbols-outlined fill text-[11px]">star</span>
            <span class="material-symbols-outlined fill text-[11px]">star</span>
            <span class="material-symbols-outlined fill text-[11px]">star</span>
          </div>
          <span class="font-mono text-[8px] font-semibold text-on-surface-variant">SCA GRADE</span>
        </div>
      </div>

      <h3 class="mt-1 font-serif text-[18px] font-bold text-primary">Evaluación Externa Oficial</h3>
      <p class="font-mono text-[11px] text-on-surface-variant">
        {{ lot.scaLab ?? 'Pendiente de catación en laboratorio certificado' }}
      </p>
    </div>

    <div class="mt-4 border-t border-outline-variant/60 pt-3">
      <span class="mb-2 block text-center font-mono text-[9px] font-semibold tracking-widest text-on-surface-variant uppercase">
        Perfil Sensorial Homologado
      </span>
      <div class="flex flex-wrap justify-center gap-1.5">
        <span
          v-for="note in lot.tastingNotes"
          :key="note"
          class="flex items-center gap-1 rounded border border-outline-variant bg-surface-container-high px-2.5 py-1 text-[12px] font-medium text-primary"
        >
          <span class="material-symbols-outlined text-[13px] text-secondary">
            {{ noteIcons[note] ?? 'eco' }}
          </span>
          {{ note }}
        </span>
      </div>
    </div>

    <div class="mt-3 rounded border border-outline-variant/40 bg-surface-container-low p-1.5 text-center">
      <p class="font-mono text-[9px] leading-tight text-on-surface-variant">
        <span class="material-symbols-outlined align-middle text-[10px] text-secondary">check_circle</span>
        Evaluación realizada por catador certificado independiente bajo protocolo SCA.
      </p>
    </div>
  </section>
</template>
