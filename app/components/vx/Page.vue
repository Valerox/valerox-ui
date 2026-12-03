<script setup lang="ts">
// Page shell: skip link, header, main landmark, footer.
// Use it in the app's layout and fill the header/footer slots.
withDefaults(defineProps<{
  skipLabel?: string
  mainId?: string
}>(), { skipLabel: 'Zum Inhalt springen', mainId: 'inhalt' })
</script>

<template>
  <div class="vx-root vx-page">
    <a
      class="vx-skip"
      :href="`#${mainId}`"
    >{{ skipLabel }}</a>
    <slot name="header" />
    <main
      :id="mainId"
      class="vx-main"
      tabindex="-1"
    >
      <slot />
    </main>
    <slot name="footer" />
  </div>
</template>
