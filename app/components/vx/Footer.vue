<script setup lang="ts">
interface VxFooterLink {
  label: string
  // Internal route (NuxtLink) …
  to?: string
  // … or external URL (plain <a>)
  href?: string
  rel?: string
}

// Footer: "© <year> <copy>" plus a row of links.
withDefaults(defineProps<{
  copy: string
  links?: VxFooterLink[]
  navLabel?: string
}>(), { links: () => [], navLabel: 'Footer' })

const year = new Date().getFullYear()
</script>

<template>
  <footer class="vx-footer">
    <div class="vx-wrap vx-footer__in">
      <span class="vx-footer__copy">© {{ year }} {{ copy }}</span>
      <nav
        v-if="links.length"
        class="vx-footer__links"
        :aria-label="navLabel"
      >
        <template
          v-for="link in links"
          :key="link.label"
        >
          <a
            v-if="link.href"
            class="vx-navlink"
            :href="link.href"
            :rel="link.rel ?? 'noopener'"
          >{{ link.label }}</a>
          <NuxtLink
            v-else
            class="vx-navlink"
            :to="link.to"
          >
            {{ link.label }}
          </NuxtLink>
        </template>
      </nav>
    </div>
  </footer>
</template>
