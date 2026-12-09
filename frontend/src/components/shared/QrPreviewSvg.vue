<script setup lang="ts">
defineProps<{
  codeLabel: string
}>()
</script>

<template>
  <div class="flex flex-col items-center rounded border border-outline-variant/40 bg-white p-2 shadow-xs">
    <svg class="h-36 w-36" fill="none" viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">
      <rect fill="white" height="100" width="100" />
      <rect fill="#261302" height="26" width="26" x="5" y="5" />
      <rect fill="white" height="20" width="20" x="8" y="8" />
      <rect fill="#261302" height="14" width="14" x="11" y="11" />
      <rect fill="#261302" height="26" width="26" x="69" y="5" />
      <rect fill="white" height="20" width="20" x="72" y="8" />
      <rect fill="#261302" height="14" width="14" x="75" y="11" />
      <rect fill="#261302" height="26" width="26" x="5" y="69" />
      <rect fill="white" height="20" width="20" x="8" y="72" />
      <rect fill="#261302" height="14" width="14" x="11" y="75" />
      <rect fill="#261302" height="4" width="4" x="35" y="8" />
      <rect fill="#261302" height="8" width="4" x="43" y="8" />
      <rect fill="#261302" height="4" width="6" x="55" y="8" />
      <rect fill="#261302" height="4" width="8" x="35" y="18" />
      <rect fill="#261302" height="4" width="4" x="47" y="16" />
      <rect fill="#261302" height="8" width="4" x="59" y="18" />
      <rect fill="#261302" height="4" width="8" x="8" y="37" />
      <rect fill="#261302" height="4" width="4" x="20" y="37" />
      <rect fill="#261302" height="8" width="4" x="8" y="47" />
      <rect fill="#261302" height="4" width="4" x="20" y="49" />
      <rect fill="#261302" height="4" width="8" x="8" y="59" />
      <rect fill="white" height="28" stroke="#261302" stroke-width="2" width="28" x="36" y="36" />
      <circle cx="50" cy="50" fill="#3E2712" r="10" />
      <path d="M47 45 C47 50, 53 50, 53 55" stroke="white" stroke-linecap="round" stroke-width="2" />
      <rect fill="#261302" height="4" width="6" x="35" y="69" />
      <rect fill="#261302" height="4" width="8" x="45" y="73" />
      <rect fill="#261302" height="8" width="4" x="37" y="83" />
      <rect fill="#261302" height="4" width="6" x="47" y="85" />
      <rect fill="#261302" height="8" width="4" x="69" y="37" />
      <rect fill="#261302" height="4" width="6" x="79" y="37" />
      <rect fill="#261302" height="4" width="8" x="73" y="49" />
      <rect fill="#261302" height="4" width="8" x="69" y="69" />
      <rect fill="#261302" height="8" width="4" x="83" y="69" />
      <rect fill="#261302" height="4" width="6" x="71" y="81" />
      <rect fill="#261302" height="6" width="6" x="81" y="83" />
    </svg>
    <span class="mt-1 font-mono text-[9px] tracking-widest text-primary">{{ codeLabel }}</span>
  </div>
</template>
