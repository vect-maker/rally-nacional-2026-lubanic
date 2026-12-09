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
}>()

defineEmits<{
  selectSection: [section: CoopSection]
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
  <aside
    class="fixed top-0 left-0 z-40 flex h-screen w-64 flex-col justify-between border-r border-outline-variant/30 bg-surface-container-low px-4 py-6 shadow-[0_4px_20px_-2px_rgba(62,39,18,0.06)]"
  >
    <div class="flex flex-col gap-6">
      <RouterLink to="/" class="flex items-center gap-3 px-2">
        <div class="flex h-10 w-10 items-center justify-center rounded-lg border border-outline/20 bg-primary-container text-surface shadow-sm">
          <span class="material-symbols-outlined text-primary-fixed">energy_program_saving</span>
        </div>
        <div class="flex flex-col">
          <span class="font-serif text-[20px] font-bold tracking-tight text-primary">SITRACAFE</span>
          <span class="text-[11px] font-semibold tracking-wider text-on-surface-variant uppercase">
            Cooperativa Dipilto R.L.
          </span>
        </div>
      </RouterLink>

      <div class="flex items-center justify-between rounded-lg border border-outline-variant/40 bg-surface-container px-3 py-2">
        <div class="flex items-center gap-2">
          <span class="h-2 w-2 animate-pulse rounded-full bg-secondary"></span>
          <span class="font-mono text-[12px] text-on-surface">WH-04 · Altura Station</span>
        </div>
        <span class="rounded bg-surface px-1.5 py-0.5 font-mono text-[10px] font-medium text-on-surface-variant">
          ONLINE
        </span>
      </div>

      <nav class="flex flex-col gap-1">
        <button
          v-for="item in navItems"
          :key="item.id"
          type="button"
          class="flex w-full items-center gap-3 rounded-lg px-3 py-2.5 text-left transition-all"
          :class="
            activeSection === item.id
              ? 'border-l-2 border-secondary bg-surface-container-highest font-medium text-primary'
              : 'text-on-surface-variant hover:bg-surface-container hover:text-on-surface'
          "
          @click="$emit('selectSection', item.id)"
        >
          <span
            class="material-symbols-outlined"
            :class="{ 'fill text-secondary': activeSection === item.id }"
          >
            {{ item.icon }}
          </span>
          <span class="text-[11px] font-semibold tracking-wide">{{ item.label }}</span>
        </button>
      </nav>
    </div>

    <div class="flex flex-col gap-3 border-t border-outline-variant/30 pt-4">
      <div class="flex items-center gap-3 px-2">
        <div class="relative flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-outline-variant/60 bg-primary-container font-serif text-sm font-bold text-primary-fixed">
          CM
          <span class="absolute right-0 bottom-0 h-2.5 w-2.5 rounded-full border-2 border-surface-container-low bg-secondary"></span>
        </div>
        <div class="flex min-w-0 flex-col">
          <span class="truncate text-[14px] font-semibold text-primary">Ing. Carlos Meza</span>
          <span class="font-mono text-[10px] font-medium text-secondary">Sincronizado Gateway</span>
        </div>
      </div>

      <div class="flex items-center justify-between px-2 pt-1">
        <RouterLink
          to="/visor"
          class="flex items-center gap-1.5 font-mono text-[10px] text-on-surface-variant transition-colors hover:text-primary"
        >
          <span class="material-symbols-outlined text-[16px]">smartphone</span>
          <span>Visor Finca</span>
        </RouterLink>
        <RouterLink
          to="/"
          class="flex items-center gap-1 font-mono text-[10px] text-on-surface-variant transition-colors hover:text-error"
        >
          <span class="material-symbols-outlined text-[16px]">logout</span>
          <span>Inicio</span>
        </RouterLink>
      </div>
    </div>
  </aside>
</template>
