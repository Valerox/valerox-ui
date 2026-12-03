<script setup lang="ts">
// Kitchen sink: every layer component and the most used classes on one page.
useHead({ title: 'valerox-ui' })

const links = [
  { label: 'Komponenten', to: '/' },
  { label: 'Text', to: '/#text' },
]
const footerLinks = [
  { label: 'GitHub', href: 'https://github.com/Valerox', rel: 'me noopener' },
  { label: 'Start', to: '/' },
]
</script>

<template>
  <VxPage>
    <template #header>
      <VxHeader
        wordmark="valerox-ui"
        :links="links"
      />
    </template>

    <div class="vx-wrap">
      <section class="vx-section">
        <div class="vx-section-head">
          <div class="vx-section-head__text">
            <span class="vx-eyebrow">Layer</span>
            <h1 class="vx-title">
              Komponenten
            </h1>
          </div>
          <p>Alles, was der Layer mitbringt. Klassen mit Präfix vx-, Farben nur aus den Tokens.</p>
        </div>

        <div style="display:flex;flex-wrap:wrap;gap:var(--space-3);align-items:center">
          <a
            class="vx-btn vx-btn--primary"
            href="#"
          >Primär <VxIcon name="arrow-right" /></a>
          <a
            class="vx-btn"
            href="#"
          >Sekundär <VxIcon
            name="external"
            :size="14"
          /></a>
          <a
            class="vx-btn vx-btn--sm"
            href="#"
          >Klein</a>
          <span class="vx-btn vx-btn--off">Offline</span>
        </div>

        <div style="display:flex;flex-wrap:wrap;gap:var(--space-4);align-items:center;margin-top:var(--space-5)">
          <VxStatusBadge state="online" />
          <VxStatusBadge state="wip" />
          <VxStatusBadge state="off" />
          <span class="vx-tag vx-tag--accent">Demo-Modus</span>
          <span class="vx-tag">Nuxt</span>
          <span class="vx-tag">SQLite</span>
        </div>
      </section>

      <section class="vx-section">
        <VxNotice>
          <strong style="font-weight:600">Hinweis.</strong>
          {{ ' ' }}
          <span class="vx-muted">Ein Hinweiskasten mit Icon und Text.</span>
        </VxNotice>
      </section>

      <section class="vx-section">
        <div class="vx-strip">
          <div class="vx-strip__text">
            <h2>Kennzahlen</h2>
            <p>VxStat in einer dl, daneben VxLive.</p>
          </div>
          <div class="vx-strip__stats">
            <dl class="vx-strip__list">
              <VxStat
                label="Uptime"
                value="12 Tage"
              />
              <VxStat
                label="CPU-Temperatur"
                value="48 °C"
              />
              <VxStat
                label="Auslastung"
                value="7 %"
              />
            </dl>
            <VxLive />
          </div>
        </div>
      </section>

      <section
        id="text"
        class="vx-section"
      >
        <h2 class="vx-heading">
          Text
        </h2>
        <p class="vx-lead">
          Lead-Text in Inter, Sekundärfarbe, höchstens 40 Zeichen breit.
        </p>
        <div
          class="vx-prose"
          style="margin-top:var(--space-6)"
        >
          <p>Fließtext mit einem <a href="#">Link</a> und <code>inline code</code>.</p>
          <ul>
            <li>Erster Punkt</li>
            <li>Zweiter Punkt</li>
          </ul>
        </div>
        <a
          class="vx-link"
          href="#"
        >Textlink <VxIcon
          name="external"
          :size="14"
        /></a>
      </section>
    </div>

    <template #footer>
      <VxFooter
        copy="valerox-ui"
        :links="footerLinks"
      />
    </template>
  </VxPage>
</template>
