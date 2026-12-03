<script setup lang="ts">
// Inline SVG icons from the design system (24×24 grid, round caps, currentColor).
// Always decorative: the surrounding element carries the accessible name.
const props = withDefaults(defineProps<{
  name: 'arrow-left' | 'arrow-right' | 'external' | 'sun' | 'moon' | 'info'
  size?: number
}>(), { size: 16 })

const paths: Record<typeof props.name, { d: string, stroke: number, circle?: { r: number } }> = {
  'arrow-left': { d: 'M19 12H5M11 6l-6 6 6 6', stroke: 2 },
  'arrow-right': { d: 'M5 12h14M13 6l6 6-6 6', stroke: 2 },
  'external': { d: 'M7 17L17 7M8 7h9v9', stroke: 2.2 },
  'sun': { d: 'M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4', stroke: 1.7, circle: { r: 4 } },
  'moon': { d: 'M20 14.5A8 8 0 0 1 9.5 4a8 8 0 1 0 10.5 10.5z', stroke: 1.7 },
  'info': { d: 'M12 11v6M12 7.5v.01', stroke: 1.8, circle: { r: 9 } },
}

const icon = computed(() => paths[props.name])
</script>

<template>
  <svg
    :class="['vx-icon', `vx-icon--${name}`]"
    aria-hidden="true"
    focusable="false"
    :width="size"
    :height="size"
    viewBox="0 0 24 24"
    fill="none"
    stroke="currentColor"
    :stroke-width="icon.stroke"
    stroke-linecap="round"
    stroke-linejoin="round"
  >
    <circle
      v-if="icon.circle"
      cx="12"
      cy="12"
      :r="icon.circle.r"
    />
    <path :d="icon.d" />
  </svg>
</template>
