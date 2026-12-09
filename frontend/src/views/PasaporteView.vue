<script setup lang="ts">
import { ref } from 'vue'
import { useSitracafeStore } from '@/stores/sitracafe'
import PassportHeaderCard from '@/components/pasaporte/PassportHeaderCard.vue'
import PassportOriginCard from '@/components/pasaporte/PassportOriginCard.vue'
import PassportCuppingCard from '@/components/pasaporte/PassportCuppingCard.vue'
import PassportTelemetryCard from '@/components/pasaporte/PassportTelemetryCard.vue'
import PassportEudrCard from '@/components/pasaporte/PassportEudrCard.vue'

const store = useSitracafeStore()
const actionFeedback = ref<string | null>(null)

function triggerFeedback(message: string) {
  actionFeedback.value = message
  setTimeout(() => {
    actionFeedback.value = null
  }, 3200)
}
</script>

<template>
  <main class="mx-auto max-w-7xl px-4 py-6 sm:px-6 lg:py-8">
    <div class="grid grid-cols-1 gap-6 lg:grid-cols-12 lg:items-start">
      <div class="flex flex-col gap-5 lg:col-span-5">
        <PassportHeaderCard
          :hash-short="store.selectedLot.telemetry.hashShort"
          :status="store.selectedLot.qrReady ? 'AUDITADO & LIBERADO' : 'EN CATACIÓN'"
        />
        <PassportOriginCard :lot="store.selectedLot" />

        <section class="flex flex-col gap-2.5 sm:flex-row lg:flex-col">
          <button
            type="button"
            class="flex flex-1 items-center justify-center gap-2 rounded border border-primary bg-primary-container px-4 py-3 font-mono text-[11px] font-semibold tracking-widest text-surface uppercase shadow-sm transition-all duration-150 hover:bg-primary active:scale-[0.98]"
            @click="triggerFeedback(`Ficha técnica PDF generada para ${store.selectedLot.id}`)"
          >
            <span class="material-symbols-outlined text-[18px]">picture_as_pdf</span>
            <span>Descargar Certificado PDF</span>
          </button>
          <button
            type="button"
            class="flex flex-1 items-center justify-center gap-2 rounded border border-outline-variant bg-surface-container-low px-4 py-2.5 font-mono text-[11px] font-semibold tracking-widest text-primary uppercase transition-all duration-150 hover:bg-surface-container active:scale-[0.98]"
            @click="triggerFeedback(`Enlace público de ${store.selectedLot.id} listo para compartir`)"
          >
            <span class="material-symbols-outlined text-[18px]">share</span>
            <span>Compartir Lote</span>
          </button>
        </section>

        <div
          v-if="actionFeedback"
          role="status"
          class="flex items-center gap-2 rounded-lg border border-secondary/35 bg-secondary-container/70 px-3.5 py-2.5 font-mono text-xs font-semibold text-on-secondary-fixed-variant"
        >
          <span class="material-symbols-outlined text-[16px]">check_circle</span>
          <span>{{ actionFeedback }}</span>
        </div>
      </div>

      <div class="flex flex-col gap-5 lg:col-span-7">
        <PassportCuppingCard :lot="store.selectedLot" />
        <PassportTelemetryCard :lot="store.selectedLot" />
        <PassportEudrCard :lot="store.selectedLot" />

        <footer class="flex flex-col items-center justify-between gap-2 rounded-lg border border-outline-variant/60 bg-surface-container-low px-4 py-3 text-center sm:flex-row sm:text-left">
          <div class="flex items-center gap-2 text-on-surface-variant">
            <span class="material-symbols-outlined text-[16px] text-secondary">verified_user</span>
            <span class="font-mono text-[10px] font-semibold tracking-wider uppercase">
              Trazabilidad Soberana · Protocolo Cero Alteración
            </span>
          </div>
          <span class="font-mono text-[10px] text-outline">
            BLCK-ID: 7c4e-91a2-44df-9002-nic-2026
          </span>
        </footer>
      </div>
    </div>
  </main>
</template>
