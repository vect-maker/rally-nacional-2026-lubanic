<script setup lang="ts">
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import { useSitracafeStore } from '@/stores/sitracafe'

const route = useRoute()
const store = useSitracafeStore()

const navLinks = [
  { to: '/', label: 'Inicio', shortLabel: 'Inicio', icon: 'home', name: 'home' },
  { to: '/pasaporte', label: 'Pasaporte QR', shortLabel: 'Pasaporte', icon: 'verified', name: 'pasaporte' },
  { to: '/visor', label: 'Visor Local', shortLabel: 'Visor', icon: 'sensors', name: 'visor' },
  { to: '/cooperativa', label: 'Cooperativa', shortLabel: 'Coop.', icon: 'inventory_2', name: 'cooperativa' },
]

const currentName = computed(() => route.name)
</script>

<template>
  <header class="sticky top-0 z-50 border-b border-outline-variant bg-surface-container-low/95 backdrop-blur-sm">
    <div class="mx-auto flex max-w-7xl flex-col gap-2 px-4 py-2.5 sm:px-6 lg:h-[60px] lg:flex-row lg:items-center lg:justify-between lg:gap-4 lg:py-0">
      <div class="flex items-center justify-between gap-3">
        <RouterLink to="/" class="flex items-center gap-2.5">
          <span class="flex h-8 w-8 shrink-0 items-center justify-center rounded border border-primary/20 bg-primary-container text-primary-fixed">
            <span class="material-symbols-outlined text-[18px]">eco</span>
          </span>
          <div class="flex items-baseline gap-2">
            <span class="font-serif text-xl font-bold tracking-tight text-primary">SITRACAFE</span>
            <span class="hidden whitespace-nowrap font-mono text-[10px] font-semibold tracking-wider text-on-surface-variant uppercase xl:inline">
              Nicaragua Innova 2026
            </span>
          </div>
        </RouterLink>

        <div class="flex min-w-0 items-center gap-2 lg:hidden">
          <label for="lot-select-mobile" class="sr-only">Lote activo</label>
          <select
            id="lot-select-mobile"
            :value="store.selectedLotId"
            class="max-w-[180px] truncate rounded border border-secondary/30 bg-secondary-container/70 px-2 py-1 font-mono text-[11px] font-bold text-on-secondary-fixed-variant focus:border-primary focus:outline-none"
            @change="store.selectLot(($event.target as HTMLSelectElement).value)"
          >
            <option v-for="lot in store.lots" :key="lot.id" :value="lot.id">
              {{ lot.id }} · {{ lot.variety }}
            </option>
          </select>
        </div>
      </div>

      <nav aria-label="Navegación de roles" class="grid grid-cols-4 gap-1 sm:flex sm:items-center sm:gap-1.5">
        <RouterLink
          v-for="item in navLinks"
          :key="item.to"
          :to="item.to"
          class="flex items-center justify-center gap-1 whitespace-nowrap rounded-md px-1.5 py-1.5 font-mono text-[10.5px] font-semibold transition-all duration-150 sm:gap-1.5 sm:px-3 sm:py-1.5 sm:text-[11px]"
          :class="
            currentName === item.name
              ? 'bg-primary-container text-surface shadow-xs'
              : 'text-on-surface-variant hover:bg-surface-container-high hover:text-primary'
          "
        >
          <span
            class="material-symbols-outlined text-[16px]"
            :class="{ 'fill text-primary-fixed': currentName === item.name }"
          >
            {{ item.icon }}
          </span>
          <span class="hidden sm:inline">{{ item.label }}</span>
          <span class="sm:hidden">{{ item.shortLabel }}</span>
        </RouterLink>
      </nav>

      <div class="hidden shrink-0 items-center gap-2 lg:flex">
        <span class="whitespace-nowrap font-mono text-[10px] font-semibold tracking-wider text-on-surface-variant uppercase">
          Lote activo
        </span>
        <label for="lot-select-desktop" class="sr-only">Seleccionar lote activo</label>
        <select
          id="lot-select-desktop"
          :value="store.selectedLotId"
          class="rounded border border-secondary/35 bg-secondary-container/75 px-2.5 py-1 font-mono text-[11px] font-bold text-on-secondary-fixed-variant transition-colors hover:bg-secondary-container focus:border-primary focus:outline-none"
          @change="store.selectLot(($event.target as HTMLSelectElement).value)"
        >
          <option v-for="lot in store.lots" :key="lot.id" :value="lot.id">
            {{ lot.id }} · {{ lot.farm }} ({{ lot.variety }})
          </option>
        </select>
      </div>
    </div>
  </header>
</template>
