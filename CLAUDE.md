# CLAUDE.md – valerox-ui

## Purpose
Nuxt layer with the valerox design system (tokens, component CSS, fonts,
theme, base components). Used via `extends: ['valerox-ui']` by the "global"
apps: valeroxdev (valerox-dev.de), cloud, Pi dashboard. Standalone apps with
their own styling (dailies, …) do not use it. **Public repo** – no secrets,
no private data.

## Specifics
- Consumers install it as a git dependency pinned to a tag
  (`github:Valerox/valerox-ui#vX.Y.Z`). Because the repo is public, npm fetches
  the commit's tarball over HTTPS – Docker builds need no git/SSH. Making the
  repo private would break every consumer's Docker build.
- Only `nuxt.config.ts` and `app/` are shipped (`files` in package.json).
  `design/` and `.playground/` stay in the repo.
- Paths in `nuxt.config.ts` must be absolute (`fileURLToPath(new URL(…))`):
  `~` in a layer config resolves to the consuming app.
- No `prepare`/`postinstall` script: npm would run it (with devDependencies)
  in every consuming app.
- Components live in `app/components/vx/` → auto-imported as `Vx*`. Copy comes
  in via props/slots; German defaults only for a11y labels.
- Comments in a component template go inside the root element – a comment
  before it makes the component a fragment in dev (no attribute fallthrough).
- CSS: `tokens.css` is generated (`make sync-tokens`), `components.css` is the
  design's bundle with hover rules gated behind `(hover:hover) and (pointer:fine)`,
  `base.css` holds shared additions and fixes. App-specific page layouts
  (hero, detail pages …) belong in the app, not here.
- Design rules: `vx-` prefix, tokens only, one accent colour, no shadows or
  gradients, text ≥4.5:1, controls ≥44px, visible focus, no external requests.
- Changing a class name, prop or token meaning = breaking change → major version.

## Commands
| Command | What it does |
|---------|--------------|
| `make install` | `npm ci` + `nuxt prepare .playground` |
| `make dev` | Playground on :3000 |
| `make test` | Typecheck + build of the playground |
| `make lint` | ESLint (config generated in `.playground/.nuxt`) |
| `make sync-tokens` | `design/tokens.css` → `app/assets/css/tokens.css` |
| `make release VERSION=x.y.z` | `npm version` (commit + tag) and push |

## Nextcloud (`integrations/nextcloud/`)
- Applied with `make nextcloud TARGET=pi` (SSH + `occ` in the AIO container,
  no files on the host). Reversible with `make nextcloud-reset`.
- Only map Nextcloud's public CSS variables (`variables.css`) and a few stable
  selectors (`custom.css`). No internal Nextcloud class names.
- `--vx-*` exist only outside high-contrast mode; rules in `custom.css` use
  Nextcloud variables so they keep working there.
- The generated CSS must stay under 120 KiB (one `occ` argument); build.mjs
  checks it. Only Inter is inlined (decision: size vs. look).

## Deviations from the standard stack
- A layer, not an app: no server routes, database, Dockerfile, compose or
  deploy. Tests = typecheck + build of the playground.
