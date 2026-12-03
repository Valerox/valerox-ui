# valerox-ui

Nuxt layer with the valerox design system: design tokens, component CSS,
self-hosted fonts, light/dark theme and a few base components. Shared by the
"global" apps around valerox-dev.de (landing page, cloud, Pi dashboard).
Standalone apps with their own look (e.g. dailies) do **not** use it.

## Use it in an app

```bash
npm install valerox-ui@github:Valerox/valerox-ui#v1.0.0
```

```ts
// nuxt.config.ts
export default defineNuxtConfig({
  extends: ['valerox-ui'],
})
```

That is all: CSS, fonts, the theme script in `<head>`, `lang="de"` and the
`theme-color` meta are set by the layer, and all `Vx*` components are
auto-imported.

**Docker:** nothing to add. The lockfile pins the tag's commit, and because
the repo is public npm downloads that commit's tarball over HTTPS – `npm ci`
needs neither git nor SSH keys (tested with neither available). The layer is
bundled into `.output`, so the runtime stage doesn't need it either.

### Minimal layout

```vue
<!-- app/layouts/default.vue -->
<template>
  <VxPage>
    <template #header>
      <VxHeader
        wordmark="Cloud"
        :links="[{ label: 'Dateien', to: '/' }]"
      />
    </template>
    <slot />
    <template #footer>
      <VxFooter copy="Kevin · cloud.valerox-dev.de" />
    </template>
  </VxPage>
</template>
```

## What's inside

| Part | Content |
|------|---------|
| `app/assets/css/tokens.css` | Colours (dark default, `[data-theme="light"]`), spacing, radii, type – generated from `design/tokens.css` |
| `app/assets/css/components.css` | Design-system classes (`vx-btn`, `vx-tag`, `vx-status`, `vx-nav`, `vx-strip`, …) |
| `app/assets/css/base.css` | Font stacks, type styles (`vx-display`, `vx-title`, `vx-lead` …), page shell, sections, prose, motion, fixes |
| `design/` | Design source (export): token notes, component docs and previews |

### Components

| Component | Props | Notes |
|-----------|-------|-------|
| `VxPage` | `skipLabel?`, `mainId?` | Shell with skip link; slots `header`, default, `footer` |
| `VxHeader` | `wordmark`, `links?`, `homeLabel?`, `navLabel?` | Links: `{ label, to, match?(path) }`; default slot for extra controls |
| `VxFooter` | `copy`, `links?`, `navLabel?` | Renders `© <year> <copy>`; links: `{ label, to }` or `{ label, href, rel? }` |
| `VxThemeToggle` | – | Stores the choice in `localStorage.theme` |
| `VxIcon` | `name`, `size?` | `arrow-left`, `arrow-right`, `external`, `sun`, `moon`, `info` |
| `VxStatusBadge` | `state` | `online` · `wip` · `off` → „Online“, „In Arbeit“, „Offline“ |
| `VxNotice` | – | Info box, text in the default slot |
| `VxStat` | `label`, `value` | `<dt>/<dd>` pair, place inside a `<dl>` |
| `VxLive` | – | Pinging "Live" marker; slot replaces the text |

An app can override any of them by creating a component with the same name.

### Rules (from the design)

- Classes use the `vx-` prefix; colours only from the tokens.
- One accent colour; no shadows, gradients or blur.
- Text ≥ 4.5:1, controls ≥ 44 px (`--tap-min`), visible focus ring.
- No external requests: fonts come from `@fontsource-variable/*`.
- UI language German; status words exactly „Online“, „In Arbeit“, „Offline“.

## Develop

| Command | What it does |
|---------|--------------|
| `make install` | `npm ci` + generate playground types |
| `make dev` | Playground (`.playground/`) on :3000 – every component on one page |
| `make test` | Typecheck + production build of the playground |
| `make lint` | ESLint |
| `make sync-tokens` | Copy `design/tokens.css` → `app/assets/css/tokens.css` |
| `make release VERSION=x.y.z` | Bump version, tag `vx.y.z`, push |

New design export: replace `design/`, run `make sync-tokens`, port changes
from `design/components/bundle.css` into `components.css` by hand (hover rules
stay behind `@media (hover: hover) and (pointer: fine)`).

## Releases and updating apps

Apps pin a tag, so a change here never reaches an app by itself.

1. Change the layer, `make test`, `make lint`, commit.
2. `make release VERSION=1.1.0` (semver: breaking class/prop changes = major).
3. In each app: `npm install valerox-ui@github:Valerox/valerox-ui#v1.1.0`,
   check it, commit `package.json` + `package-lock.json`, deploy.

To try unreleased changes in an app locally, temporarily point the app's
`extends` to the local folder (`extends: ['../valerox-ui']`) – don't commit that.
