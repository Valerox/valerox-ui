<script setup lang="ts">
interface VxNavItem {
  label: string
  to: string
  // Marks the link as current page; default: exact path match
  match?: (path: string) => boolean
}

// Top bar: wordmark (home link), main navigation, theme toggle.
// The default slot is for extra controls before the toggle (e.g. a user menu).
withDefaults(defineProps<{
  wordmark: string
  links?: VxNavItem[]
  homeLabel?: string
  navLabel?: string
}>(), { links: () => [], homeLabel: 'Startseite', navLabel: 'Hauptnavigation' })

const route = useRoute()
</script>

<template>
  <header class="vx-wrap">
    <div class="vx-nav">
      <!-- accessible name starts with the visible text (WCAG 2.5.3) -->
      <NuxtLink
        class="vx-wordmark"
        to="/"
      >
        {{ wordmark }}<span>.</span><span class="vx-sr-only">&nbsp;{{ homeLabel }}</span>
      </NuxtLink>
      <nav
        v-if="links.length"
        class="vx-nav__links"
        :aria-label="navLabel"
      >
        <NuxtLink
          v-for="link in links"
          :key="link.to"
          class="vx-navlink"
          :to="link.to"
          :aria-current="(link.match ? link.match(route.path) : route.path === link.to) ? 'page' : undefined"
        >
          {{ link.label }}
        </NuxtLink>
      </nav>
      <slot />
      <VxThemeToggle />
    </div>
  </header>
</template>
