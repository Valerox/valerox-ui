Zeigt, ob eine App erreichbar ist. Der Status ist an drei Dingen lesbar: Form, Wort und Rand. Nur ein Teil davon ist Farbe.

| Status | Form | Wort | Klasse |
| --- | --- | --- | --- |
| Online | gefüllter Kreis | „Online“ | `vx-status--online` (`accent`) |
| In Arbeit | halb gefüllter Kreis | „In Arbeit“ | `vx-status--wip` (`ink`) |
| Offline | Ring mit Schrägstrich | „Offline“ | `vx-status--off` (`muted`) |

**Du lieferst:** das passende Inline-SVG (12×12, `aria-hidden="true"`) und das Wort in einem `<span>`.

**Regeln:** Das Wort bleibt immer sichtbar, auch auf dem Handy. Keine weiteren Status ohne eigene Form. Rot und Grün werden nicht verwendet.
