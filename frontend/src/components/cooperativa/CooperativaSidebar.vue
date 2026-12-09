<script setup lang="ts">
export type CoopSection =
  | 'recepcion'
  | 'lotes'
  | 'eudr'
  | 'catacion'
  | 'qr'
  | 'gateway'

defineProps<{
  activeSection: CoopSection
  mobileOpen: boolean
}>()

defineEmits<{
  selectSection: [section: CoopSection]
  close: []
}>()

const navItems: { id: CoopSection; label: string; icon: string }[] = [
  { id: 'recepcion', label: 'Recepción de Cosecha', icon: 'inventory_2' },
  { id: 'lotes', label: 'Micro-lotes & Trazabilidad', icon: 'history_edu' },
  { id: 'eudr', label: 'Validación EUDR (Georreferencia)', icon: 'public' },
  { id: 'catacion', label: 'Laboratorio & Catación Q', icon: 'science' },
  { id: 'qr', label: 'Etiquetado QR', icon: 'qr_code_2' },
  { id: 'gateway', label: 'Configuración Gateway', icon: 'sensors' },
]
</script>

<template>
  <div
    v-if="mobileOpen"
    class="fixed inset-0 z-40 bg-primary/40 backdrop-blur-[1px] lg:hidden"
    @click="$emit('close')"
  ></div>

  <aside
    class="fixed inset-y-0 left-0 z-50 flex w-64 shrink-0 flex-col justify-between border-r border-outline-variant/60 bg-surface-container-low px-4 py-5 transition-transform duration-200 lg:static lg:z-auto lg:translate-x-0"
    :class="mobileOpen ? 'translate-x-0 shadow-xl' : '-translate-x-full'"
  >
    <div class="flex flex-col gap-5">
      <div class="flex items-center justify-between px-1">
        <div>
          <span class="font-serif text-lg font-bold tracking-tight text-primary">Cooperativa Dipilto</span>
          <span class="block font-mono text-[10px] font-semibold tracking-wider text-on-surface-variant uppercase">
            Estación de Acopio R.L.
          </span>
        </div>
        <button
          type="button"
          aria-label="Cerrar menú"
          class="rounded p-1 text-on-surface-variant hover:bg-surface-container-high lg:hidden"
          @click="$emit('close')"
        >
          <span class="material-symbols-outlined text-xl">close</span>
        </button>
      </div>

      <div class="flex items-center justify-between rounded-lg border border-outline-variant/60 bg-surface-container px-3 py-2">
        <div class="flex items-center gap-2">
          <span class="h-2 w-2 rounded-full bg-secondary"></span>
          <span class="font-mono text-[11px] text-on-surface">WH-04 · Báscula</span>
        </div>
        <span class="rounded bg-secondary-container px-1.5 py-0.5 font-mono text-[10px] font-bold text-on-secondary-fixed-variant">
          ONLINE
        </span>
      </div>

      <nav class="flex flex-col gap-1">
        <button
          v-for="item in navItems"
          :key="item.id"
          type="button"
          class="flex w-full items-center gap-3 rounded-lg px-3 py-2.5 text-left transition-colors"
          :class="
            activeSection === item.id
              ? 'bg-primary-container font-semibold text-surface'
              : 'text-on-surface-variant hover:bg-surface-container-high hover:text-primary'
          "
          @click="
            () => {
              $emit('selectSection', item.id)
              $emit('close')
            }
          "
        >
          <span
            class="material-symbols-outlined text-[20px]"
            :class="{ 'fill text-primary-fixed': activeSection === item.id }"
          >
            {{ item.icon }}
          </span>
          <span class="text-xs">{{ item.label }}</span>
        </button>
      </nav>
    </div>

    <div class="flex flex-col gap-3 border-t border-outline-variant/40 pt-4">
      <div class="flex items-center gap-3 px-1">
        <div class="relative flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-outline-variant/60 bg-primary-container font-serif text-sm font-bold text-primary-fixed">
          CM
          <span class="absolute right-0 bottom-0 h-2.5 w-2.5 rounded-full border-2 border-surface-container-low bg-secondary"></span>
        </div>
        <div class="flex min-w-0 flex-col">
          <span class="truncate text-sm font-semibold text-primary">Ing. Carlos Meza</span>
          <span class="font-mono text-[10px] font-medium text-secondary">Sincronizado Gateway</span>
        </div>
      </div>
    </div>
  </aside>
</template>
