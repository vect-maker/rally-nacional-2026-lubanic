<script setup lang="ts">
import { ref } from 'vue'
import { MOCK_LOTS } from '@/data/mockLots'
import PassportHeaderCard from '@/components/pasaporte/PassportHeaderCard.vue'
import PassportOriginCard from '@/components/pasaporte/PassportOriginCard.vue'
import PassportCuppingCard from '@/components/pasaporte/PassportCuppingCard.vue'
import PassportTelemetryCard from '@/components/pasaporte/PassportTelemetryCard.vue'
import PassportEudrCard from '@/components/pasaporte/PassportEudrCard.vue'
import MobileBottomNav, { type MobileTab } from '@/components/shared/MobileBottomNav.vue'

const featuredLot = MOCK_LOTS[0]!
const activeTab = ref<MobileTab>('passport')
</script>

<template>
  <div class="flex min-h-screen justify-center bg-background text-on-surface">
    <div class="relative flex min-h-screen w-full max-w-[390px] flex-col border-x border-outline-variant bg-background pb-28 shadow-xl">
      <header class="sticky top-0 z-40 flex w-full items-center justify-between border-b border-outline-variant bg-surface px-4 py-2 shadow-sm">
        <RouterLink
          to="/"
          aria-label="Volver"
          class="flex items-center justify-center rounded p-1 text-primary transition-transform duration-150 hover:bg-surface-container active:scale-95"
        >
          <span class="material-symbols-outlined">arrow_back</span>
        </RouterLink>
        <div class="flex flex-col items-center">
          <span class="font-serif text-[20px] font-semibold tracking-tight text-primary">SITRACAFE</span>
          <span class="font-mono text-[9px] tracking-widest text-on-surface-variant uppercase">Verificación Soberana</span>
        </div>
        <RouterLink
          to="/cooperativa"
          aria-label="Portal Cooperativa"
          class="flex items-center justify-center rounded p-1 text-primary transition-transform duration-150 hover:bg-surface-container active:scale-95"
        >
          <span class="material-symbols-outlined">qr_code_scanner</span>
        </RouterLink>
      </header>

      <main class="flex flex-1 flex-col gap-6 px-4 py-4">
        <PassportHeaderCard />
        <PassportOriginCard :lot="featuredLot" />
        <PassportCuppingCard :lot="featuredLot" />
        <PassportTelemetryCard :lot="featuredLot" />
        <PassportEudrCard :lot="featuredLot" />

        <section class="flex flex-col gap-2 pt-1">
          <button
            type="button"
            class="flex w-full items-center justify-center gap-2 rounded border border-primary bg-primary-container px-4 py-3 text-[11px] font-semibold tracking-widest text-surface uppercase shadow-sm transition-transform duration-150 hover:bg-tertiary active:scale-95"
          >
            <span class="material-symbols-outlined text-[18px]">picture_as_pdf</span>
            <span>Descargar Certificado PDF</span>
          </button>
          <button
            type="button"
            class="flex w-full items-center justify-center gap-2 rounded border border-primary/30 bg-transparent px-4 py-2.5 text-[11px] font-semibold tracking-widest text-primary uppercase transition-transform duration-150 hover:bg-surface-container active:scale-95"
          >
            <span class="material-symbols-outlined text-[18px]">share</span>
            <span>Compartir Lote</span>
          </button>

          <footer class="mt-4 flex flex-col items-center gap-1 border-t border-outline-variant/50 pt-3 text-center">
            <div class="flex items-center gap-1.5 text-on-surface-variant/80">
              <span class="material-symbols-outlined text-[14px] text-secondary">verified_user</span>
              <span class="font-mono text-[9px] font-semibold tracking-wider uppercase">Trazabilidad Soberana</span>
            </div>
            <p class="font-mono text-[9px] text-on-surface-variant/70">
              Equipo Lubanic · Taller Luban · Protocolo Cero Alteración
            </p>
            <div class="mt-0.5 font-mono text-[8px] tracking-tight text-outline">
              BLCK-ID: 7c4e-91a2-44df-9002-nic-2026
            </div>
          </footer>
        </section>
      </main>

      <MobileBottomNav :active-tab="activeTab" @select="activeTab = $event" />
    </div>
  </div>
</template>
