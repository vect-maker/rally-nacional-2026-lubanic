<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps<{
  dryerTempC: number
  moisturePct: number
}>()

const isCritical = computed(() => props.dryerTempC >= 40)
const tempBarPct = computed(() => Math.min(100, Math.round((props.dryerTempC / 45) * 1000) / 10))
</script>

<template>
  <section
    class="sunlight-contrast-shadow flex flex-col justify-between rounded-xl border p-5 transition-colors"
    :class="isCritical ? 'border-error/50 bg-error-container/25' : 'border-outline-variant bg-surface-container-low'"
  >
    <div>
      <div class="mb-4 flex items-start justify-between gap-2">
        <div>
          <h2 class="font-serif text-xl font-bold text-primary">Secador Solar #01</h2>
          <p class="font-mono text-[10px] font-medium text-on-surface-variant">Control Térmico de Pergamino</p>
        </div>
        <div
          class="inline-flex shrink-0 items-center gap-1 rounded-full border px-2.5 py-1 shadow-xs"
          :class="
            isCritical
              ? 'border-error bg-error text-on-error'
              : 'border-secondary bg-surface-container-lowest text-secondary'
          "
        >
          <span class="material-symbols-outlined text-sm font-bold">
            {{ isCritical ? 'warning' : 'wb_sunny' }}
          </span>
          <span class="font-mono text-[10px] font-bold tracking-wider">
            {{ isCritical ? 'ALERTA > 40 °C' : 'Secado Seguro' }}
          </span>
        </div>
      </div>

      <div class="space-y-3">
        <div class="rounded-lg border border-outline-variant bg-surface-container-lowest p-3">
          <div class="mb-1.5 flex items-baseline justify-between">
            <span class="font-mono text-[10px] font-bold text-on-surface-variant uppercase">Temperatura Carpa</span>
            <div class="flex items-baseline gap-1">
              <span
                class="font-serif text-2xl font-bold tabular-nums"
                :class="isCritical ? 'text-error' : 'text-primary'"
              >
                {{ dryerTempC.toFixed(1) }}
              </span>
              <span class="font-mono text-[10px] font-bold text-on-surface-variant">°C</span>
            </div>
          </div>
          <div class="relative my-1.5 h-3 w-full overflow-hidden rounded-full bg-surface-container-high">
            <div
              class="h-full rounded-full transition-all duration-200"
              :class="isCritical ? 'bg-error' : 'bg-on-tertiary-container'"
              :style="{ width: `${tempBarPct}%` }"
            ></div>
            <div class="absolute top-0 bottom-0 z-20 w-0.5 bg-error" style="left: 88.8%"></div>
          </div>
          <div class="flex items-center justify-between pt-1 font-mono text-[10px]">
            <span class="font-medium text-secondary">Zona Segura (&lt; 38 °C)</span>
            <span class="flex items-center gap-0.5 font-bold text-error">
              <span class="material-symbols-outlined text-xs">warning</span>
              Máximo 40 °C
            </span>
          </div>
        </div>

        <div class="flex items-center justify-between rounded-lg border border-outline-variant bg-surface-container-lowest p-3">
          <div>
            <span class="block font-mono text-[10px] font-bold text-on-surface-variant uppercase">Humedad del Grano</span>
            <span class="font-mono text-[11px] text-secondary">Objetivo exportación: 11.0% – 12.0%</span>
          </div>
          <div class="flex items-baseline gap-1">
            <span class="font-serif text-2xl font-bold tabular-nums text-primary">{{ moisturePct.toFixed(1) }}</span>
            <span class="font-mono text-xs font-bold text-on-surface-variant">%</span>
          </div>
        </div>
      </div>
    </div>

    <p
      v-if="isCritical"
      role="alert"
      class="mt-3 rounded-lg border border-error/40 bg-error-container px-3 py-2 font-mono text-[11px] font-semibold text-on-error-container"
    >
      Abrir cortinas laterales del secador solar para evitar daño celular al embrión.
    </p>
  </section>
</template>
