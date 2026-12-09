<script setup lang="ts">
import { computed, ref } from 'vue'
import { useSitracafeStore } from '@/stores/sitracafe'
import CooperativaSidebar, { type CoopSection } from '@/components/cooperativa/CooperativaSidebar.vue'
import CooperativaKpiRow from '@/components/cooperativa/CooperativaKpiRow.vue'
import CooperativaLotsTable, { type LotFilter } from '@/components/cooperativa/CooperativaLotsTable.vue'
import CooperativaLotInspector from '@/components/cooperativa/CooperativaLotInspector.vue'

const store = useSitracafeStore()
const activeSection = ref<CoopSection>('recepcion')
const mobileDrawerOpen = ref(false)
const searchQuery = ref('')
const activeFilter = ref<LotFilter>('all')
const toastMessage = ref<string | null>(null)

const filteredLots = computed(() => {
  const q = searchQuery.value.trim().toLowerCase()
  return store.lots.filter((lot) => {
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

function showToast(msg: string) {
  toastMessage.value = msg
  setTimeout(() => {
    toastMessage.value = null
  }, 3200)
}
</script>

<template>
  <div class="mx-auto flex min-h-[calc(100vh-60px)] max-w-7xl flex-row bg-background text-on-surface">
    <CooperativaSidebar
      :active-section="activeSection"
      :mobile-open="mobileDrawerOpen"
      @select-section="activeSection = $event"
      @close="mobileDrawerOpen = false"
    />

    <div class="flex min-w-0 flex-1 flex-col">
      <div class="flex flex-col gap-2.5 border-b border-outline-variant/40 bg-surface px-4 py-3 sm:flex-row sm:items-center sm:justify-between sm:px-6">
        <div class="flex min-w-0 flex-1 items-center gap-2.5">
          <button
            type="button"
            aria-label="Abrir menú de cooperativa"
            class="flex shrink-0 items-center justify-center rounded border border-outline-variant bg-surface-container-low p-2 text-primary hover:bg-surface-container lg:hidden"
            @click="mobileDrawerOpen = true"
          >
            <span class="material-symbols-outlined text-[20px]">menu</span>
          </button>

          <div class="relative min-w-0 flex-1 max-w-md">
            <span class="material-symbols-outlined absolute top-1/2 left-3 -translate-y-1/2 text-[18px] text-outline">
              search
            </span>
            <input
              v-model="searchQuery"
              type="text"
              placeholder="Buscar lote, productor o finca..."
              class="w-full rounded border border-outline-variant/70 bg-surface-container-low py-1.5 pr-3 pl-9 text-xs text-on-surface placeholder:text-outline focus:border-primary focus:ring-1 focus:ring-primary focus:outline-none"
            />
          </div>
        </div>

        <div class="flex flex-wrap items-center gap-2">
          <button
            type="button"
            class="flex items-center gap-1.5 rounded border border-outline-variant bg-surface-container-low px-3 py-2 font-mono text-[11px] font-semibold text-primary uppercase transition-colors hover:bg-surface-container"
            @click="showToast(`Cola de impresión ZPL enviada (${filteredLots.length} etiquetas)`)"
          >
            <span class="material-symbols-outlined text-[16px]">print</span>
            <span class="hidden sm:inline">Imprimir QRs</span>
          </button>
          <button
            type="button"
            class="flex items-center gap-1.5 rounded bg-primary-container px-3.5 py-2 font-mono text-[11px] font-semibold text-surface uppercase shadow-xs transition-colors hover:bg-primary"
            @click="showToast('Formulario de nuevo micro-lote listo en estación WH-04')"
          >
            <span class="material-symbols-outlined text-[16px] text-tertiary-fixed">add</span>
            <span>Registrar Lote</span>
          </button>
        </div>
      </div>

      <main class="flex flex-col gap-5 px-4 py-5 sm:px-6">
        <div
          v-if="toastMessage"
          role="status"
          class="flex items-center gap-2 rounded-lg border border-secondary/35 bg-secondary-container/70 px-3.5 py-2.5 font-mono text-xs font-semibold text-on-secondary-fixed-variant"
        >
          <span class="material-symbols-outlined text-[16px]">check_circle</span>
          <span>{{ toastMessage }}</span>
        </div>

        <CooperativaKpiRow />

        <div class="grid grid-cols-1 gap-5 xl:grid-cols-12 xl:items-start">
          <div class="xl:col-span-8">
            <CooperativaLotsTable
              :lots="filteredLots"
              :selected-lot-id="store.selectedLotId"
              :active-filter="activeFilter"
              :total-count="store.lots.length"
              @select-lot="store.selectLot($event)"
              @change-filter="activeFilter = $event"
            />
          </div>
          <div class="xl:col-span-4">
            <CooperativaLotInspector
              :lot="store.selectedLot"
              @print-label="(id) => showToast(`Etiqueta térmica ZPL generada para ${id}`)"
            />
          </div>
        </div>
      </main>
    </div>
  </div>
</template>
