Vollbild-Ansicht eines Fotos, immer dunkel (`viewer-bg`), auch im Light-Theme. Oben links Schließen und Zähler („Japan · 3 / 12“), oben rechts der Schalter „Info“, in der Mitte das Foto mit Pfeil-Buttons an den Rändern, unten die EXIF-Leiste.

**Du lieferst:** das Foto, die Position im Album, die Pfeil-Handler und die EXIF-Werte: Kamera, Objektiv, Blende, Datum. Der Schalter „Info“ blendet `vx-exif` ein oder aus (`aria-pressed`).

**Bedienung**
- Pfeil links/rechts und die Buttons wechseln das Foto, am Ende springt es um. `I` schaltet die Infos, `Esc` schließt.
- Das Foto füllt die Höhe der Bühne und behält sein Verhältnis; die Pfeile liegen als halbtransparente Kreise (`viewer-btn`) darüber, so passen sie auch auf das Handy.
- Auf dem Handy stehen die vier Infos in zwei Spalten.

**Regeln:** Fokus in den Dialog setzen und beim Schließen zurückgeben. Keine Beschriftung auf dem Foto außer dem Zähler. Die Info-Leiste ist dezent: Mono-Stil `meta`, Labels in `viewer-muted`.
