<script setup lang="ts">
import type { LotRecord } from '@/data/mockLots'

export type LotFilter = 'all' | 'qgrade85' | 'pending'

defineProps<{
  lots: LotRecord[]
  selectedLotId: string
  activeFilter: LotFilter
  totalCount: number
}>()

defineEmits<{
  selectLot: [id: string]
  changeFilter: [filter: LotFilter]
}>()
</script>

<template>
  <div class="flex flex-col overflow-hidden rounded-xl border border-outline-variant bg-surface-container-lowest">
    <div class="flex flex-wrap items-center justify-between gap-3 border-b border-outline-variant/50 bg-surface-container-low px-4 py-4 sm:px-5">
      <div>
        <h2 class="font-serif text-xl font-semibold tracking-tight text-primary">
          Micro-lotes Recibidos
        </h2>
        <p class="mt-0.5 text-xs text-on-surface-variant">
          Control de origen, sensores de fermentación y acreditación oficial
        </p>
      </div>
      <div class="inline-flex rounded border border-outline-variant/60 bg-surface p-0.5">
        <button
          type="button"
          class="rounded px-2.5 py-1 font-mono text-[10px]"
          :class="
            activeFilter === 'all'
              ? 'bg-primary-container font-semibold text-surface'
              : 'text-on-surface-variant hover:text-primary'
          "
          @click="$emit('changeFilter', 'all')"
        >
          Todos ({{ totalCount }})
        </button>
        <button
          type="button"
          class="rounded px-2.5 py-1 font-mono text-[10px]"
          :class="
            activeFilter === 'qgrade85'
              ? 'bg-primary-container font-semibold text-surface'
              : 'text-on-surface-variant hover:text-primary'
          "
          @click="$emit('changeFilter', 'qgrade85')"
        >
          Q-Grade &gt;85
        </button>
        <button
          type="button"
          class="rounded px-2.5 py-1 font-mono text-[10px]"
          :class="
            activeFilter === 'pending'
              ? 'bg-primary-container font-semibold text-surface'
              : 'text-on-surface-variant hover:text-primary'
          "
          @click="$emit('changeFilter', 'pending')"
        >
          Por Catación
        </button>
      </div>
    </div>

    <div v-if="lots.length === 0" class="p-8 text-center">
      <p class="font-serif text-base font-semibold text-primary">Sin micro-lotes para este filtro</p>
      <p class="mt-1 font-mono text-xs text-on-surface-variant">Prueba limpiando la búsqueda o cambiando la pestaña.</p>
    </div>

    <!-- Mobile card list (< md) -->
    <div v-else class="divide-y divide-outline-variant/40 md:hidden">
      <button
        v-for="lot in lots"
        :key="lot.id"
        type="button"
        class="flex w-full flex-col gap-2 p-4 text-left transition-colors"
        :class="selectedLotId === lot.id ? 'bg-surface-container-low' : 'hover:bg-surface-container-low/60'"
        @click="$emit('selectLot', lot.id)"
      >
        <div class="flex items-start justify-between gap-2">
          <div>
            <span class="font-mono text-xs font-bold text-primary">{{ lot.id }}</span>
            <p class="font-serif text-base font-bold text-primary">{{ lot.farm }}</p>
            <p class="text-xs text-on-surface-variant">{{ lot.producer }} · {{ lot.variety }} {{ lot.process }}</p>
          </div>
          <span
            class="rounded px-2 py-0.5 font-mono text-[11px] font-bold tabular-nums"
            :class="
              lot.scaScore !== null
                ? 'bg-tertiary-fixed text-on-tertiary-fixed-variant'
                : 'bg-surface-container-high text-on-surface-variant'
            "
          >
            {{ lot.scaScore !== null ? `SCA ${lot.scaScore}` : 'Pendiente' }}
          </span>
        </div>
        <div class="flex flex-wrap items-center justify-between gap-2 font-mono text-[11px] text-on-surface-variant tabular-nums">
          <span>pH {{ lot.telemetry.ph }} · {{ lot.telemetry.maxTempC }} °C</span>
          <span class="text-secondary font-semibold">EUDR {{ lot.eudrStatus }}</span>
        </div>
      </button>
    </div>

    <!-- Desktop/Tablet data table (md+) -->
    <div v-if="lots.length > 0" class="hidden overflow-x-auto md:block">
      <table class="w-full border-collapse text-left">
        <thead>
          <tr class="border-b border-outline-variant/40 bg-surface-container-high/60 font-mono text-[10px] font-semibold tracking-wider text-on-surface-variant uppercase">
            <th class="px-4 py-3">Lote &amp; Productor</th>
            <th class="px-4 py-3">Variedad / Altura</th>
            <th class="px-4 py-3">Telemetría IoT</th>
            <th class="px-4 py-3">EUDR</th>
            <th class="px-4 py-3">Puntaje Q</th>
          </tr>
        </thead>
        <tbody class="divide-y divide-outline-variant/40 text-xs">
          <tr
            v-for="lot in lots"
            :key="lot.id"
            class="cursor-pointer transition-colors"
            :class="selectedLotId === lot.id ? 'bg-surface-container-low' : 'hover:bg-surface-container-low/50'"
            @click="$emit('selectLot', lot.id)"
          >
            <td class="px-4 py-3">
              <div class="font-mono font-bold text-primary">{{ lot.id }}</div>
              <div class="font-medium text-on-surface">{{ lot.producer }}</div>
              <div class="text-[11px] text-on-surface-variant">{{ lot.farm }}</div>
            </td>
            <td class="px-4 py-3">
              <div class="font-semibold text-primary">{{ lot.variety }} · {{ lot.process }}</div>
              <div class="font-mono text-[11px] tabular-nums text-on-surface-variant">
                {{ lot.altitudeMsnm.toLocaleString('en-US') }} msnm
              </div>
            </td>
            <td class="px-4 py-3 font-mono text-[11px] tabular-nums">
              <div class="font-semibold text-secondary">{{ lot.telemetry.telemetryStatus }}</div>
              <div class="text-on-surface-variant">
                pH {{ lot.telemetry.ph }} · {{ lot.telemetry.maxTempC }} °C
              </div>
            </td>
            <td class="px-4 py-3">
              <span class="inline-flex rounded border border-secondary/30 bg-secondary-container/60 px-2 py-0.5 font-mono text-[10px] font-bold text-on-secondary-fixed-variant">
                {{ lot.eudrStatus }}
              </span>
            </td>
            <td class="px-4 py-3 font-mono font-bold tabular-nums">
              <span v-if="lot.scaScore !== null" class="text-on-tertiary-fixed-variant">
                {{ lot.scaScore }} SCA
              </span>
              <span v-else class="text-outline">Por catación</span>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>
