import { fileURLToPath } from 'node:url'

// Paths in a layer's config must be absolute: `~` would resolve to the app
// that extends this layer, not to the layer itself.
const css = (file: string) => fileURLToPath(new URL(`./app/assets/css/${file}`, import.meta.url))

// Apply the stored theme before first paint (no flash). Dark is the default
// via `:root` in tokens.css, so only "light" needs the attribute.
// data-theme is deliberately not managed by useHead: unhead would reset it on hydration.
const themeScript = `try{if(localStorage.getItem('theme')==='light')document.documentElement.setAttribute('data-theme','light')}catch(e){}`

export default defineNuxtConfig({
  app: {
    head: {
      htmlAttrs: { lang: 'de' },
      meta: [
        { name: 'theme-color', content: '#0b0c0e' },
      ],
      script: [
        { innerHTML: themeScript, tagPosition: 'head' },
      ],
    },
  },

  // Design tokens + component classes (from design/) and the self-hosted
  // fonts. Everything is bundled – no external CDN at runtime.
  css: [
    '@fontsource-variable/inter/wght.css',
    '@fontsource-variable/inter-tight/wght.css',
    '@fontsource-variable/jetbrains-mono/wght.css',
    css('tokens.css'),
    css('components.css'),
    css('base.css'),
  ],
})
