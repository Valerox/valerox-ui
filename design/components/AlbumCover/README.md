Kachel für ein Reise-Album in der Galerie-Übersicht. Das Foto steht groß, Titel links und „Datum · Fotoanzahl“ rechts darunter. Kein Text auf dem Bild.

**Du lieferst:** Cover-Foto (`<img>` mit `object-fit:cover` im `vx-album__cover`; ohne Foto die Fläche `tone-*`), Titel, Datum, Anzahl. Das ganze Element ist ein Link auf das Album mit `aria-label="Album … öffnen"`.

**Verwenden**
- Das erste Album bekommt `vx-wide` (21:9, volle Breite), die weiteren stehen zu zweit (4:3). Auf dem Handy ist alles 4:3 in einer Spalte.
- Meta im Mono-Stil `meta`, Farbe `muted`: „[Monat Jahr] · [n] Fotos“.
- Hover: nur der Titel wird `accent`.

**Nicht verwenden:** Overlays, Titel auf dem Foto, Verläufe.
