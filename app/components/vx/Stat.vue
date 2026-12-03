<script setup lang="ts">
// One label/value pair. Renders <dt>/<dd>, so it must sit inside a <dl>
// (e.g. `<dl class="vx-strip__list">`).
defineProps<{ label: string, value: string }>()
</script>

<template>
  <div class="vx-stat">
    <dt class="vx-eyebrow">
      {{ label }}
    </dt>
    <dd class="vx-stat__value">
      {{ value }}
    </dd>
  </div>
</template>
