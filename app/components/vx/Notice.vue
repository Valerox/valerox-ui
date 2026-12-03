<template>
  <div class="vx-notice">
    <!-- Info box: accent icon + text (slot) -->
    <VxIcon
      name="info"
      :size="22"
      style="flex:none;margin-top:2px;color:var(--accent)"
    />
    <p>
      <slot />
    </p>
  </div>
</template>
