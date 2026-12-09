<script setup lang="ts">
export type MobileTab = 'passport' | 'cupping' | 'telemetry' | 'origin'

defineProps<{
  activeTab: MobileTab
}>()

defineEmits<{
  select: [tab: MobileTab]
}>()

const items: { id: MobileTab; label: string; icon: string; to: string }[] = [
  { id: 'passport', label: 'Passport', icon: 'verified', to: '/pasaporte' },
  { id: 'cupping', label: 'Cupping', icon: 'coffee', to: '/pasaporte#cupping' },
  { id: 'telemetry', label: 'Telemetry', icon: 'sensors', to: '/visor' },
  { id: 'origin', label: 'Origin', icon: 'public', to: '/pasaporte#origin' },
]
</script>

<template>
  <nav
    aria-label="Navegación principal"
    class="fixed bottom-0 left-0 right-0 z-50 mx-auto flex w-full max-w-[390px] items-center justify-around border-t border-outline-variant bg-surface-container-low px-4 py-1 shadow-md"
  >
    <RouterLink
      v-for="item in items"
      :key="item.id"
      :to="item.to"
      class="flex flex-col items-center justify-center rounded-lg px-4 py-1 transition-transform duration-150 active:scale-95"
      :class="
        activeTab === item.id
          ? 'bg-primary-container text-surface shadow-sm'
          : 'text-on-surface-variant hover:bg-surface-container-high hover:text-primary'
      "
      @click="$emit('select', item.id)"
    >
      <span
        class="material-symbols-outlined text-[20px]"
        :class="{ 'fill text-primary-fixed': activeTab === item.id }"
      >
        {{ item.icon }}
      </span>
      <span
        class="font-mono text-[10px] tracking-tight"
        :class="activeTab === item.id ? 'font-bold text-primary-fixed' : ''"
      >
        {{ item.label }}
      </span>
    </RouterLink>
  </nav>
</template>
