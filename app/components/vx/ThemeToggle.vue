<script setup lang="ts">
type Theme = 'dark' | 'light'

// SSR always renders the dark default; the real value is read after mount.
// The visible icon is switched by CSS ([data-theme]), so nothing flickers.
const theme = ref<Theme>('dark')

onMounted(() => {
  theme.value = document.documentElement.dataset.theme === 'light' ? 'light' : 'dark'
})

const label = computed(() =>
  theme.value === 'dark' ? 'Zum hellen Modus wechseln' : 'Zum dunklen Modus wechseln',
)

function applyTheme(next: Theme) {
  theme.value = next
  document.documentElement.dataset.theme = next
  try {
    localStorage.setItem('theme', next)
  }
  catch {
    // storage blocked (private mode) – the toggle still works for this page view
  }
}

function toggle() {
  const next: Theme = theme.value === 'dark' ? 'light' : 'dark'
  // Crossfade the whole page instead of snapping every colour at once.
  // Browsers without View Transitions just switch instantly.
  if ('startViewTransition' in document) document.startViewTransition(() => applyTheme(next))
  else applyTheme(next)
}
</script>

<template>
  <button
    class="vx-icon-btn vx-theme-toggle"
    type="button"
    :aria-label="label"
    @click="toggle"
  >
    <VxIcon
      name="sun"
      :size="20"
      class="vx-theme-icon--sun"
    />
    <VxIcon
      name="moon"
      :size="20"
      class="vx-theme-icon--moon"
    />
  </button>
</template>
