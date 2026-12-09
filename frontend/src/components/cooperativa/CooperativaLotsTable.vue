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
  <div class="col-span-12 flex flex-col overflow-hidden rounded-lg border border-outline-variant/40 bg-surface-container-lowest shadow-[0_4px_20px_-2px_rgba(62,39,18,0.04)] xl:col-span-8">
    <div class="flex flex-wrap items-center justify-between gap-3 border-b border-outline-variant/30 bg-surface-container-low px-5 py-4">
      <div>
        <h2 class="font-serif text-[20px] font-semibold tracking-tight text-primary">
          Micro-lotes Recibidos - Trazabilidad y Calidad
        </h2>
        <p class="mt-0.5 text-[12px] text-on-surface-variant">
          Control de origen, sensores de fermentación y acreditación oficial
        </p>
      </div>
      <div class="flex items-center gap-2">
        <div class="inline-flex rounded border border-outline-variant/40 bg-surface p-0.5">
          <button
            type="button"
            class="rounded px-2.5 py-1 font-mono text-[10px]"
            :class="
              activeFilter === 'all'
                ? 'bg-surface-container-high font-semibold text-primary shadow-xs'
                : 'text-on-surface-variant hover:text-on-surface'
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
                ? 'bg-surface-container-high font-semibold text-primary shadow-xs'
                : 'text-on-surface-variant hover:text-on-surface'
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
                ? 'bg-surface-container-high font-semibold text-primary shadow-xs'
                : 'text-on-surface-variant hover:text-on-surface'
            "
            @click="$emit('changeFilter', 'pending')"
          >
            Por Catación
          </button>
        </div>
        <button
          type="button"
          class="rounded border border-outline-variant/40 p-1.5 text-on-surface-variant transition-colors hover:bg-surface-container hover:text-primary"
          title="Exportar CSV"
        >
          <span class="material-symbols-outlined text-[18px]">file_download</span>
        </button>
      </div>
    </div>

    <div class="overflow-x-auto">
      <table class="w-full border-collapse text-left">
        <thead>
          <tr class="border-b border-outline-variant/30 bg-surface-container-high/60 text-[11px] font-semibold tracking-wider text-on-surface-variant uppercase">
            <th class="px-4 py-3">Lote &amp; Productor</th>
            <th class="px-4 py-3">Variedad / Altura</th>
            <th class="px-4 py-3">Telemetría IoT</th>
            <th class="px-4 py-3">EUDR</th>
            <th class="px-4 py-3">Puntaje Q</th>
            <th class="px-4 py-3 text-right">Acción</th>
          </tr>
        </thead>
        <tbody class="divide-y divide-outline-variant/20 text-[12px]">
          <tr
            v-for="lot in lots"
            :key="lot.id"
            class="cursor-pointer transition-colors"
            :class="
              lot.id === selectedLotId
                ? 'border-l-4 border-l-secondary bg-surface-container-high/30 hover:bg-surface-container-high/50'
                : 'hover:bg-surface-container-low'
            "
            @click="$emit('selectLot', lot.id)"
          >
            <td class="px-4 py-3.5">
              <div class="flex flex-col">
                <div class="flex items-center gap-2">
                  <span class="font-mono text-[12px] font-bold text-primary">{{ lot.id }}</span>
                  <span v-if="lot.id === selectedLotId" class="h-1.5 w-1.5 rounded-full bg-secondary"></span>
                </div>
                <span class="mt-0.5 text-[14px] font-semibold text-primary">{{ lot.producer }}</span>
                <span class="font-mono text-[10px] text-on-surface-variant">{{ lot.farm }}</span>
              </div>
            </td>
            <td class="px-4 py-3.5">
              <div class="flex flex-col">
                <span class="text-[14px] font-medium text-primary">{{ lot.variety }} · {{ lot.process }}</span>
                <span class="mt-0.5 font-mono text-[10px] text-on-surface-variant">
                  {{ lot.altitudeMsnm.toLocaleString('en-US') }} msnm (Dipilto)
                </span>
              </div>
            </td>
            <td class="px-4 py-3.5">
              <div class="flex flex-col gap-1">
                <div class="inline-block w-fit rounded border border-outline-variant/30 bg-surface-container px-2 py-1 font-mono text-[12px] text-on-surface">
                  pH {{ lot.telemetry.ph }} <span class="text-outline-variant">|</span> {{ lot.telemetry.maxTempC }}°C
                  <span class="text-outline-variant">|</span> Hum {{ lot.telemetry.humidityPct }}%
                </div>
                <span class="flex items-center gap-1 font-mono text-[10px] font-semibold text-secondary">
                  <span v-if="lot.id === selectedLotId" class="material-symbols-outlined text-[13px]">check_circle</span>
                  {{ lot.telemetry.telemetryStatus }}
                </span>
              </div>
            </td>
            <td class="px-4 py-3.5">
              <span class="inline-flex items-center gap-1 rounded bg-secondary-fixed px-2 py-0.5 font-mono text-[10px] font-semibold text-on-secondary-fixed">
                <span class="material-symbols-outlined text-[13px]">verified</span>
                {{ lot.eudrStatus }}
              </span>
            </td>
            <td class="px-4 py-3.5">
              <div v-if="lot.scaScore !== null" class="flex items-center gap-1.5">
                <div
                  class="flex h-7 w-7 items-center justify-center rounded border font-mono text-[12px] font-bold"
                  :class="
                    lot.scaScore >= 88
                      ? 'border-tertiary-container/30 bg-tertiary-fixed text-tertiary'
                      : 'border-outline-variant/40 bg-surface-container text-primary'
                  "
                >
                  {{ lot.scaScore }}
                </div>
                <span class="font-mono text-[10px] text-on-surface-variant">
                  {{ lot.scaScore >= 88 ? 'Q-Lab' : 'SCA' }}
                </span>
              </div>
              <span
                v-else
                class="inline-flex items-center rounded bg-surface-container px-2 py-0.5 font-mono text-[10px] text-on-surface-variant"
              >
                Pendiente
              </span>
            </td>
            <td class="px-4 py-3.5 text-right">
              <div class="flex items-center justify-end gap-1.5">
                <RouterLink
                  to="/visor"
                  class="rounded border border-outline-variant/40 px-2 py-1 font-mono text-[10px] text-primary hover:bg-surface-container"
                  title="Ver Curva IoT"
                  @click.stop
                >
                  Curva
                </RouterLink>
                <RouterLink
                  to="/pasaporte"
                  class="flex items-center gap-1 rounded px-2 py-1 font-mono text-[10px]"
                  :class="
                    lot.qrReady
                      ? 'bg-secondary text-surface shadow-xs'
                      : 'border border-outline-variant/40 bg-surface-container-high text-primary hover:bg-surface-container-highest'
                  "
                  @click.stop
                >
                  <span class="material-symbols-outlined text-[13px]">{{ lot.qrReady ? 'qr_code_2' : 'sync' }}</span>
                  {{ lot.qrReady ? 'QR Listo' : 'Generar QR' }}
                </RouterLink>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <div class="flex items-center justify-between border-t border-dashed border-outline-variant/60 bg-surface-container px-4 py-3 font-mono text-[10px] text-on-surface-variant">
      <div class="flex items-center gap-2">
        <span class="material-symbols-outlined text-[16px] text-secondary">lock</span>
        <span>Ledger SHA-256: 8f4e...29c1 · Timestamp Gateway: 2026-03-29 10:42:18 CST</span>
      </div>
      <div class="flex items-center gap-3">
        <span>Mostrando {{ lots.length }} de {{ totalCount }} lotes</span>
      </div>
    </div>
  </div>
</template>
