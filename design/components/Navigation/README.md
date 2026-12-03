Kopf- und Fußzeile jeder Seite. Der Kopf hat links das Wortmark („Kevin“ mit Punkt in `accent`, Schrift `subheading`-Familie Display), in der Mitte drei Links, rechts den Theme-Umschalter. Die Fußzeile trägt den Copyright-Satz und die Links GitHub, Kontakt, Impressum, Datenschutz.

**Du lieferst:** die Ziele der Links und `aria-current="page"` am Link der aktuellen Seite (er wird `ink` mit Akzent-Unterstreichung). Ein Logo gibt es nicht; das Wortmark ist gesetzte Schrift.

**Regeln**
- Auf schmalen Containern (≤640px) rutschen die Links in eine eigene Zeile unter Wortmark und Umschalter. Der Rahmen braucht dafür `vx-page`.
- Jedes Ziel mindestens `tap-min` (44px) hoch.
- „← Alle Alben“ und „← Alle Projekte“ nutzen `vx-back`, nicht den Button.
- Der Umschalter wechselt `data-theme` zwischen `dark` (Standard) und `light`; `aria-label` nennt das Ziel („Zum hellen Modus wechseln“).
