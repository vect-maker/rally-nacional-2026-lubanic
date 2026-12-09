<script setup lang="ts">
import { useSitracafeStore } from '@/stores/sitracafe'
import VisorFermentationCard from '@/components/visor/VisorFermentationCard.vue'
import VisorDryerCard from '@/components/visor/VisorDryerCard.vue'
import VisorDiagnosticsCard from '@/components/visor/VisorDiagnosticsCard.vue'

const store = useSitracafeStore()
</script>

<template>
  <main class="mx-auto flex max-w-7xl flex-col gap-6 px-4 py-6 sm:px-6 lg:py-8">
    <section class="sunlight-contrast-shadow flex flex-col gap-4 rounded-xl border border-outline-variant bg-surface-container-low p-5 lg:flex-row lg:items-center lg:justify-between">
      <div>
        <div class="flex flex-wrap items-center gap-2.5">
          <h1 class="font-serif text-2xl font-bold text-primary sm:text-3xl">Visor Local del Productor</h1>
          <span
            class="inline-flex items-center gap-1.5 rounded border px-2 py-0.5 font-mono text-[10px] font-bold uppercase"
            :class="
              store.isWanOnline
                ? 'border-secondary/40 bg-secondary-container text-on-secondary-fixed-variant'
                : 'border-on-tertiary-container/40 bg-tertiary-fixed/60 text-on-tertiary-fixed-variant'
            "
          >
            <span class="material-symbols-outlined text-[13px]">
              {{ store.isWanOnline ? 'cloud_done' : 'wifi_off' }}
            </span>
            {{ store.isWanOnline ? 'Enlace WAN Disponible' : 'Red Local BLE P2P (Sin Internet)' }}
          </span>
        </div>
        <p class="mt-1 font-mono text-xs text-on-surface-variant">
          {{ store.selectedLot.farm }} · {{ store.selectedLot.id }} · {{ store.selectedLot.altitudeMsnm.toLocaleString('en-US') }} msnm · {{ store.selectedLot.telemetry.collectorId }}
        </p>
      </div>

      <div class="flex flex-wrap items-center gap-2">
        <button
          type="button"
          class="flex items-center gap-1.5 rounded border border-outline-variant bg-surface-container-lowest px-3 py-2 font-mono text-[11px] font-semibold text-primary transition-colors hover:bg-surface-container"
          @click="store.toggleWanConnection()"
        >
          <span class="material-symbols-outlined text-[16px]">
            {{ store.isWanOnline ? 'wifi_off' : 'cell_tower' }}
          </span>
          <span>{{ store.isWanOnline ? 'Simular Sin Internet' : 'Simular Señal WAN' }}</span>
        </button>

        <button
          type="button"
          class="flex items-center gap-1.5 rounded border px-3 py-2 font-mono text-[11px] font-semibold transition-colors"
          :class="
            store.thermalAlertSimulated
              ? 'border-secondary/40 bg-secondary-container/70 text-on-secondary-fixed-variant'
              : 'border-error/40 bg-error-container/50 text-on-error-container'
          "
          @click="store.toggleThermalAlert()"
        >
          <span class="material-symbols-outlined text-[16px]">
            {{ store.thermalAlertSimulated ? 'thermostat' : 'warning' }}
          </span>
          <span>{{ store.thermalAlertSimulated ? 'Restaurar Secado' : 'Simular Alerta > 40 °C' }}</span>
        </button>
      </div>
    </section>

    <section class="grid grid-cols-1 gap-5 lg:grid-cols-12">
      <div class="lg:col-span-4">
        <VisorFermentationCard :ph="store.activePh" :temp-c="21.8" />
      </div>
      <div class="lg:col-span-4">
        <VisorDryerCard :dryer-temp-c="store.activeDryerTempC" :moisture-pct="store.activeMoisturePct" />
      </div>
      <div class="flex flex-col gap-4 lg:col-span-4">
        <VisorDiagnosticsCard :stored-readings="store.bufferedReadings" :battery-pct="94" />

        <div class="rounded-xl border border-outline-variant bg-surface-container-low p-4">
          <div class="mb-3 flex items-center justify-between font-mono text-[11px]">
            <span class="font-bold text-primary uppercase">Cola Store &amp; Forward</span>
            <span
              class="rounded px-2 py-0.5 font-bold tabular-nums"
              :class="
                store.pendingSyncCount === 0
                  ? 'bg-secondary-container text-on-secondary-fixed-variant'
                  : 'bg-tertiary-fixed text-on-tertiary-fixed-variant'
              "
            >
              {{ store.pendingSyncCount }} pendientes
            </span>
          </div>
          <p class="mb-3 font-mono text-[11px] text-on-surface-variant">{{ store.lastSyncLabel }}</p>

          <div class="flex flex-col gap-2 sm:flex-row lg:flex-col">
            <button
              type="button"
              class="flex flex-1 items-center justify-center gap-2 rounded-lg border border-primary bg-primary-container px-4 py-2.5 font-mono text-[11px] font-bold tracking-wider text-surface uppercase shadow-sm transition-all duration-150 hover:bg-primary active:scale-[0.98]"
              @click="store.captureLocalReading()"
            >
              <span class="material-symbols-outlined text-[18px]">sensors</span>
              <span>Capturar Lectura Local</span>
            </button>

            <button
              type="button"
              :disabled="!store.isWanOnline || store.pendingSyncCount === 0"
              class="flex flex-1 items-center justify-center gap-2 rounded-lg border px-4 py-2.5 font-mono text-[11px] font-bold tracking-wider uppercase transition-all duration-150"
              :class="
                store.isWanOnline && store.pendingSyncCount > 0
                  ? 'border-secondary bg-secondary text-on-secondary hover:bg-on-secondary-fixed-variant active:scale-[0.98]'
                  : 'cursor-not-allowed border-outline-variant bg-surface-container text-outline'
              "
              @click="store.dispatchStoreAndForward()"
            >
              <span class="material-symbols-outlined text-[18px]">cloud_upload</span>
              <span>Despachar Lote a Nube</span>
            </button>
          </div>
        </div>
      </div>
    </section>
  </main>
</template>
