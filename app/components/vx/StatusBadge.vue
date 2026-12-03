<script setup lang="ts">
type VxStatusState = 'online' | 'wip' | 'off'

// Status is readable by shape, word and border – colour only reinforces it.
defineProps<{ state: VxStatusState }>()

const labels: Record<VxStatusState, string> = {
  online: 'Online',
  wip: 'In Arbeit',
  off: 'Offline',
}
</script>

<template>
  <span :class="['vx-status', `vx-status--${state}`]">
    <svg
      aria-hidden="true"
      width="12"
      height="12"
      viewBox="0 0 12 12"
    >
      <circle
        v-if="state === 'online'"
        cx="6"
        cy="6"
        r="5.5"
        fill="currentColor"
      />
      <template v-else>
        <circle
          cx="6"
          cy="6"
          r="4.75"
          fill="none"
          stroke="currentColor"
          stroke-width="1.5"
        />
        <path
          v-if="state === 'wip'"
          d="M6 1a5 5 0 0 0 0 10z"
          fill="currentColor"
        />
        <path
          v-else
          d="M2.8 9.2L9.2 2.8"
          stroke="currentColor"
          stroke-width="1.5"
          stroke-linecap="round"
        />
      </template>
    </svg>
    <span>{{ labels[state] }}</span>
  </span>
</template>
