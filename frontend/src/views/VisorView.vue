<script setup lang="ts">
import { ref } from 'vue'
import VisorFermentationCard from '@/components/visor/VisorFermentationCard.vue'
import VisorDryerCard from '@/components/visor/VisorDryerCard.vue'
import VisorDiagnosticsCard from '@/components/visor/VisorDiagnosticsCard.vue'
import MobileBottomNav from '@/components/shared/MobileBottomNav.vue'

const storedReadings = ref(1840)

function refreshLocalReadings() {
  storedReadings.value += 1
}
</script>

<template>
  <div class="flex min-h-screen justify-center bg-background text-on-surface">
    <div class="relative flex min-h-screen w-full max-w-[390px] flex-col overflow-x-hidden border-x border-outline-variant/30 bg-background pb-24">
      <header class="w-full bg-surface-container-low px-4 pt-4 pb-2 shadow-sm">
        <div class="flex w-full items-center justify-between py-1">
          <RouterLink
            to="/"
            aria-label="Volver"
            class="flex items-center justify-center p-1 text-primary transition-transform duration-150 active:scale-95"
          >
            <span class="material-symbols-outlined text-xl text-primary">arrow_back</span>
          </RouterLink>
          <div class="flex flex-col items-center">
            <span class="font-serif text-[20px] font-bold tracking-tight text-primary">SITRACAFE</span>
            <span class="font-mono text-[10px] font-semibold tracking-wider text-on-surface-variant">VISOR LOCAL</span>
          </div>
          <RouterLink
            to="/pasaporte"
            aria-label="Pasaporte Digital"
            class="flex items-center justify-center p-1 text-primary transition-transform duration-150 active:scale-95"
          >
            <span class="material-symbols-outlined text-xl text-primary">qr_code_scanner</span>
          </RouterLink>
        </div>

        <div class="mt-2 pt-1">
          <div class="sunlight-contrast-shadow flex items-center justify-between rounded-lg border border-outline-variant/60 bg-surface-container-lowest p-1 px-2">
            <div class="flex items-center gap-1">
              <span class="relative flex h-2.5 w-2.5">
                <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-secondary opacity-75"></span>
                <span class="relative inline-flex h-2.5 w-2.5 rounded-full bg-secondary"></span>
              </span>
              <span class="flex items-center gap-1 font-mono text-[10px] font-semibold text-secondary">
                <span class="material-symbols-outlined text-sm font-bold">wifi_off</span>
                Red Local Finca (Sin Internet)
              </span>
            </div>
            <span class="rounded border border-secondary/20 bg-secondary/10 px-1.5 py-0.5 font-mono text-[10px] font-bold text-secondary">
              BLE P2P
            </span>
          </div>

          <div class="mt-1 flex items-center justify-between px-1 text-on-surface-variant">
            <p class="flex items-center gap-1 text-[12px] font-semibold text-primary">
              <span class="material-symbols-outlined text-sm text-on-tertiary-container">nature_people</span>
              Finca El Paraíso · Lote #DIP-2026-042
            </p>
            <span class="font-mono text-[10px] font-medium text-outline">1,450 msnm</span>
          </div>
        </div>
      </header>

      <main class="flex-1 space-y-4 px-4 pt-4">
        <VisorFermentationCard :ph="4.3" :temp-c="21.8" />
        <VisorDryerCard :dryer-temp-c="35.4" :moisture-pct="13.5" />
        <VisorDiagnosticsCard :stored-readings="storedReadings" :battery-pct="94" />

        <section class="space-y-2 pt-1">
          <button
            type="button"
            class="flex w-full items-center justify-center gap-2 rounded-lg border border-on-tertiary-container/30 bg-primary-container px-4 py-3 text-[11px] font-bold tracking-widest text-background uppercase shadow-md transition-transform duration-150 active:scale-95"
            @click="refreshLocalReadings"
          >
            <span class="material-symbols-outlined text-lg">sync</span>
            Actualizar Lecturas Locales
          </button>

          <RouterLink
            to="/cooperativa"
            class="flex w-full items-center justify-center gap-2 rounded-lg border-2 border-primary/40 bg-transparent px-4 py-2.5 text-[11px] font-bold tracking-wider text-primary uppercase transition-transform duration-150 hover:bg-surface-container active:scale-95"
          >
            <span class="material-symbols-outlined text-lg">history</span>
            Ver en Portal Cooperativa
          </RouterLink>

          <div class="mt-4 border-t border-outline-variant/50 pt-2 pb-1 text-center">
            <div class="inline-flex items-center gap-1 font-mono text-[10px] text-on-surface-variant">
              <span class="material-symbols-outlined text-sm text-secondary">verified_user</span>
              <span>Operación 100% Local · Soberanía de Datos · Equipo Lubanic</span>
            </div>
            <p class="mt-0.5 font-mono text-[9px] tracking-wider text-outline">
              HASH: 8F3A...E209 · PROTOCOLO SITRA-FIELD v2.4
            </p>
          </div>
        </section>
      </main>

      <MobileBottomNav active-tab="telemetry" />
    </div>
  </div>
</template>
