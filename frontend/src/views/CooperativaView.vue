<script setup lang="ts">
import { computed, ref } from 'vue'
import { MOCK_LOTS } from '@/data/mockLots'
import CooperativaSidebar, { type CoopSection } from '@/components/cooperativa/CooperativaSidebar.vue'
import CooperativaKpiRow from '@/components/cooperativa/CooperativaKpiRow.vue'
import CooperativaLotsTable, { type LotFilter } from '@/components/cooperativa/CooperativaLotsTable.vue'
import CooperativaLotInspector from '@/components/cooperativa/CooperativaLotInspector.vue'

const activeSection = ref<CoopSection>('recepcion')
const searchQuery = ref('')
const activeFilter = ref<LotFilter>('all')
const selectedLotId = ref(MOCK_LOTS[0]!.id)

const filteredLots = computed(() => {
  const q = searchQuery.value.trim().toLowerCase()
  return MOCK_LOTS.filter((lot) => {
    const matchesFilter =
      activeFilter.value === 'all' ||
      (activeFilter.value === 'qgrade85' && lot.scaScore !== null && lot.scaScore > 85) ||
      (activeFilter.value === 'pending' && lot.scaScore === null)
    if (!matchesFilter) return false
    if (!q) return true
    return (
      lot.id.toLowerCase().includes(q) ||
      lot.producer.toLowerCase().includes(q) ||
      lot.farm.toLowerCase().includes(q)
    )
  })
})

const selectedLot = computed(
  () => MOCK_LOTS.find((l) => l.id === selectedLotId.value) ?? filteredLots.value[0] ?? MOCK_LOTS[0]!,
)
</script>

<template>
  <div class="flex h-screen flex-row overflow-hidden bg-background text-[14px] text-on-surface">
    <CooperativaSidebar :active-section="activeSection" @select-section="activeSection = $event" />

    <div class="ml-64 flex h-screen flex-1 flex-col overflow-hidden bg-background">
      <header class="z-30 flex h-16 w-full items-center justify-between border-b border-outline-variant/30 bg-surface px-8 shadow-[0_1px_3px_0_rgba(62,39,18,0.04)]">
        <div class="flex max-w-xl flex-1 items-center gap-4">
          <div class="relative w-full">
            <span class="material-symbols-outlined absolute top-1/2 left-3 -translate-y-1/2 text-outline">search</span>
            <input
              v-model="searchQuery"
              type="text"
              placeholder="Buscar por ID de Lote, Productor o Parcela..."
              class="w-full rounded border border-outline-variant/50 bg-surface-container-low py-1.5 pr-4 pl-10 text-[12px] text-on-surface placeholder:text-outline-variant focus:border-primary focus:ring-1 focus:ring-primary focus:outline-none"
            />
          </div>
          <div class="flex shrink-0 items-center gap-2 rounded border border-outline-variant/40 bg-surface-container px-3 py-1.5">
            <span class="material-symbols-outlined text-[18px] text-on-surface-variant">calendar_month</span>
            <span class="text-[11px] font-semibold tracking-wider text-on-surface uppercase">Cosecha 2025/2026</span>
            <span class="material-symbols-outlined text-[16px] text-outline">expand_more</span>
          </div>
        </div>

        <div class="flex items-center gap-3">
          <button
            type="button"
            class="flex items-center gap-2 rounded border border-outline-variant/60 bg-surface-container-low px-3.5 py-2 text-[11px] font-semibold tracking-wider text-primary uppercase transition-all hover:bg-surface-container active:scale-[0.98]"
          >
            <span class="material-symbols-outlined text-[18px] text-primary">print</span>
            <span>Imprimir Lote de QRs</span>
          </button>
          <button
            type="button"
            class="flex items-center gap-2 rounded bg-primary-container px-4 py-2 text-[11px] font-semibold tracking-wider text-surface uppercase shadow-sm transition-all hover:bg-primary active:scale-[0.98]"
          >
            <span class="material-symbols-outlined text-[18px] text-tertiary-fixed">add</span>
            <span>+ Registrar Lote</span>
          </button>
          <div class="mx-1 h-6 w-px bg-outline-variant/40"></div>
          <button
            type="button"
            class="rounded p-2 text-on-surface-variant transition-colors hover:bg-surface-container-high hover:text-primary"
            title="Notificaciones"
          >
            <span class="material-symbols-outlined">notifications</span>
          </button>
          <button
            type="button"
            class="rounded p-2 text-on-surface-variant transition-colors hover:bg-surface-container-high hover:text-primary"
            title="Ajustes de Báscula"
          >
            <span class="material-symbols-outlined">tune</span>
          </button>
        </div>
      </header>

      <main class="flex flex-1 flex-col gap-6 overflow-y-auto px-8 py-6">
        <CooperativaKpiRow />

        <div class="grid flex-1 grid-cols-12 items-start gap-6">
          <CooperativaLotsTable
            :lots="filteredLots"
            :selected-lot-id="selectedLot.id"
            :active-filter="activeFilter"
            :total-count="MOCK_LOTS.length"
            @select-lot="selectedLotId = $event"
            @change-filter="activeFilter = $event"
          />
          <CooperativaLotInspector :lot="selectedLot" />
        </div>
      </main>
    </div>
  </div>
</template>
