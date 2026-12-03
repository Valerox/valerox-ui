valerox-dev.de ist die persönliche Seite von Kevin: eigene Web-Apps, Tools und Automatisierungen, die auf einem Raspberry Pi laufen, dazu eine Reisefoto-Galerie. Leser sind Recruiter, andere Entwickler und Freunde. Die Fotos sind der Mittelpunkt, die Oberfläche tritt zurück.

## Inhalt und Ton

- Schreibe Deutsch, ansprechend aber sachlich, ohne Werbesprache. Texte sind kurz: ein Satz im Hero, ein bis zwei Sätze pro Beschreibung.
- Schreibe in normaler deutscher Schreibweise. Großbuchstaben gibt es nur im `label`-Stil (`GALERIE`).
- Nutze keine Emojis und keine Ausrufezeichen.
- Erfinde keine Fakten. Was fehlt, steht in eckigen Klammern: `[Monat Jahr]`, `[n] Fotos`, `[Kamera]`.
- Status heißen immer genau „Online“, „In Arbeit“, „Offline“. Apps mit privaten Daten heißen „Demo-Modus“.
- Echte Sätze der Seite: „Ich baue Web-Apps, Tools und Automatisierungen, die auf meinem eigenen Raspberry Pi laufen – und zeige, was ich unterwegs fotografiere.“ · „Selbst gehostet, ohne Cloud-Plattform dazwischen.“
- Für Englisch später: gleiche Struktur, gleiche Komponenten. Texte stehen nie fest im Markup einer Komponente, sondern kommen als Inhalt.

## Farbe und Themes

- Dark ist Standard (`data-theme="dark"`), Light ist das zweite Theme. Der Umschalter setzt `data-theme` auf dem Wurzelelement.
- Der Seitengrund ist `bg`, Karten und Kästen `surface`, Screenshot- und Tag-Flächen `surface-2`. Text ist `ink`, Nebentext `muted`.
- Es gibt genau eine Akzentfarbe: `accent` (mit `on-accent` darauf). Sie steht für den primären Button, den Fokusring, „Online“ und den Link-Hover. Nie als große Fläche, nie als Verlauf.
- Haarlinien zwischen Abschnitten sind `line`. Alles, was ein Bedienelement abgrenzt, nutzt `line-strong` (≥3:1).
- Fotos werden nicht gefiltert, überlagert oder eingefärbt. Fehlt ein Foto, zeige eine Fläche in `tone-1` bis `tone-6` und beschrifte sie „Platzhalter“.
- Die Lightbox ist in beiden Themes dunkel und nutzt nur `viewer-*`-Farben.
- Kein Schatten, kein Verlauf, kein Weichzeichner. Tiefe entsteht durch Linien und Flächen.

## Schrift

- Überschriften in Inter Tight (`font-display`), Gewicht 600, negativer Buchstabenabstand: `display` für den Seitentitel, `title`, `heading`, `subheading`.
- Fließtext in Inter (`font-sans`): `lead`, `body`, `small`. Zeilenlänge höchstens `measure`.
- Labels, Datum, Fotoanzahl, EXIF, Tags in JetBrains Mono (`font-mono`): `label`, `meta`, `tag`, `caption`.
- Lade die drei Schriften von Google Fonts (Inter 400/500/600, Inter Tight 500/600/700, JetBrains Mono 400/500).
- Große Stile laufen im Code fluid (`clamp`, Werte stehen in den Notizen der Stile); die Token-Größe ist der Höchstwert auf dem Desktop.

## Raum und Aufbau

- Alles basiert auf dem 4px-Raster (`space-1` bis `space-10`). Abschnitte haben `space-9` Abstand auf dem Desktop und `space-8` auf dem Handy; nutze `clamp`, nicht Medienabfragen.
- Der Inhalt ist höchstens `content-max` breit, der Seitenrand ist `gutter`.
- Seiten sind fluid: Der Seitenrahmen bekommt `vx-page` (Container) und Layouts wechseln über Container-Abfragen bei 640px und 1000px. Grids nutzen `repeat(auto-fit, minmax(min(<Breite>px, 100%), 1fr))`.
- Jedes Bedienelement ist mindestens `tap-min` (44px) hoch. Der Entwurf wird zuerst für das iPhone geprüft.
- Eckenradien: `radius-xs` Fotos, `radius-sm` Buttons, `radius-md` Cover und Screenshots, `radius-lg` Kästen, `radius-pill` Status und Tags.

## Seitenaufbau

Seiten setzen sich aus den Komponenten zusammen. Es gibt keine fertigen Beispiel-Seiten; die Reihenfolge ist die Regel.

- **Startseite:** Navigation → Hero (Foto zuerst, darunter Name, ein Satz, zwei Buttons) → Projektliste (`ProjectRow`) → Foto-Teaser (`PhotoGrid` Collage) → Pi-Streifen (`StatTile`) → Footer.
- **Galerie:** Seitentitel mit `display`, danach `AlbumCover`-Raster; das erste Album breit.
- **Album:** „← Alle Alben“, Titel, Meta, dann `PhotoGrid` Masonry; jedes Foto öffnet den `Viewer`.
- **Projekt:** „← Alle Projekte“, Titel mit `StatusBadge`, Buttons, `Notice` bei Demo-Modus, Problem, Lösung, Screenshots, daneben ein Kasten mit Status, Tech-Stack (`Tag`), Links und Aktualisierungsdatum.
- **Text:** Über mich, Impressum und Datenschutz sind einfache Textseiten mit `vx-prose` und Seitentitel in `display`.

## Zustände und Bewegung

- Hover ändert nur Farbe oder Rand: Rand zu `ink`, Titel zu `accent`, Link zu `ink`. Nichts bewegt sich.
- Fokus: 2px `accent`, Abstand 3px, immer sichtbar. Der Fokusring liegt auf jedem Grund bei ≥3:1.
- Nicht erreichbar heißt gestrichelter Rand und `muted`-Text, plus das Wort („offline“).
- Respektiere `prefers-reduced-motion`; es gibt keine Animation, die man abschalten müsste.

## Status auf einen Blick

Ein Status wird nie nur über Farbe gezeigt: Online = gefüllter Kreis, In Arbeit = halber Kreis, Offline = Ring mit Schrägstrich, jeweils mit Wort. Siehe `StatusBadge`.

## Zugänglichkeit

- Text hat mindestens 4,5:1 Kontrast, große Schrift 3:1, in Dark und Light. Ränder von Bedienelementen und Fokusringe 3:1.
- Nutze echte Elemente: `<a href>`, `<button>`, `<dl>`. Icon-Buttons haben ein `aria-label`; dekorative Icons `aria-hidden="true"`.
- Fotos haben ein `alt`, das beschreibt, was zu sehen ist; Platzhalter heißen „Platzhalter: …“.
- Die Lightbox ist per Tastatur bedienbar (Pfeile, `I`, `Esc`) und gibt den Fokus beim Schließen zurück.
- Ladezeit: Fotos mit `loading="lazy"`, Breite und Höhe gesetzt, moderne Formate; keine Skripte außer für Theme, Lightbox und Live-Werte.

## Symbole

- Inline-SVG, Strichstärke 1,7 bis 2,2, runde Enden, Farbe `currentColor`, im Raster 24×24. Genutzt werden: Pfeile (links, rechts), „extern öffnen“, Sonne und Mond, Info-Kreis, Schließen, Chevrons.
- Keine Icon-Schrift, keine Emojis. Es gibt kein Logo: „Kevin.“ ist gesetzte Schrift (Inter Tight 600) mit Punkt in `accent`.

## Komponenten

`Button`, `StatusBadge`, `Tag`, `Notice`, `Navigation`, `ProjectRow`, `AlbumCover`, `PhotoGrid`, `Viewer`, `StatTile`. Lade `components/bundle.css` nach den Tokens; die Klassen haben das Präfix `vx-`. Es gibt kein Skript-Bundle; Verhalten (Theme-Umschalter, Lightbox-Steuerung, Live-Werte) baut die Seite selbst.
