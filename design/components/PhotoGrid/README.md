Zwei Raster für Fotos. Beide zeigen Fotos in ihrem echten Seitenverhältnis oder in festen Kacheln, ohne Filter.

- **Masonry (`vx-masonry`)** für die Album-Ansicht: 4 Spalten, bei ≤1000px 3, bei ≤640px 2. Jedes Foto (`vx-photo`) trägt sein Seitenverhältnis (`aspect-ratio`) und ist ein Link in die Lightbox mit `aria-label="Foto n in der Großansicht öffnen"`.
- **Collage (`vx-collage`)** für den Teaser auf der Startseite: 4 Spalten, Zeilenhöhe `clamp(160px,21cqw,300px)`, das erste und das sechste Foto mit `vx-span2` für Rhythmus. Auf dem Handy 2 Spalten.

**Du lieferst:** `<img>` mit `object-fit:cover`, `loading="lazy"`, Breite und Höhe (gegen Layout-Sprünge) und ein sinnvolles `alt`. Ohne Foto die Fläche `tone-*`. Ein `vx-cap`-Chip ist nur im Teaser erlaubt (Albumname), im Album-Raster nur als Nummer.

**Regeln:** Lücken `space-3` (Masonry) und `space-4` (Collage), Ecken `radius-xs`. Der Hover zeichnet einen `accent`-Rahmen von innen. Der Rahmen der Seite braucht `vx-page` für die Spaltenwechsel.
