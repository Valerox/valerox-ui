Aktion oder Link im Look der Seite: `vx-btn` ist der sekundäre Button mit Rand `line-strong`, `vx-btn--primary` die eine Hauptaktion (`accent` mit `on-accent`).

**Du lieferst:** ein `<a href>` für Navigation oder ein `<button type="button">` für Aktionen; Text in normaler Schreibweise, kein Versalien-Text. Pfeile und Icons als Inline-SVG mit `aria-hidden="true"`.

**Verwenden**
- Pro Bereich höchstens ein primärer Button. Auf der Startseite: „Projekte ansehen“ primär, „Fotos ansehen“ sekundär.
- `vx-btn--sm` (44px hoch) in Karten und Zeilen: „App öffnen“ primär, „Details“ sekundär.
- Eine nicht erreichbare App zeigt `vx-btn--off` als `<span role="note">` („App derzeit offline“), nie einen toten Link.
- Der Icon-Button (`vx-icon-btn`) braucht immer ein `aria-label`, z. B. für den Wechsel zwischen Dark und Light.

**Nicht verwenden:** mehrere primäre Buttons nebeneinander, Buttons ohne Rand auf `bg`, Hover mit Schatten.
