// Playground: a minimal app that extends the layer, for developing and
// checking it on its own (`make dev`). Not part of the published package.
export default defineNuxtConfig({
  extends: ['..'],
  modules: ['@nuxt/eslint'],
  devtools: { enabled: false },
  compatibilityDate: '2026-11-01',
  typescript: { strict: true, typeCheck: false },
  eslint: { config: { stylistic: true } },
})
