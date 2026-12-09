<script setup lang="ts">
import RoleRibbon from '@/components/shared/RoleRibbon.vue'
</script>

<template>
  <div class="flex min-h-screen flex-col bg-background text-on-surface">
    <RoleRibbon />
    <div class="flex-1">
      <RouterView />
    </div>
  </div>
</template>
