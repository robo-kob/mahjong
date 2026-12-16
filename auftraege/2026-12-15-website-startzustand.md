# Auftrag website-startzustand (2026-12-15)

Eine Sitzung, ein Branch, ein PR. Startbefehl: „Lies auftraege/2026-12-15-website-startzustand.md und führe Teil 1 aus.“ Teil 2 ist gesperrt.

## Ziel
`https://thousandsteps.app` hat alles für Vorbestellung und Start fertig im Repo, sichtbar bleibt bis dahin der heutige Zustand („Ab Januar 2027“, kein Store-Link):
- Ein Schalter `app_store_state` in `_config.yml` mit drei Werten: `soon` (heute), `preorder` (Apples Vorbestell-Badge + Smart App Banner), `live` (Download-Badge + Smart App Banner). Umschalten = eine Zeile.
- Offizielle Apple-Badges (Download und Vorbestellung, EN + DE) liegen unter `assets/badges/`.
- `app_store_url` ist gesetzt; das Faktenblatt (Seite und ZIP) nennt den Store-Link.
- Steinsätze auf der Landingpage zeigen zusätzlich „Old School“.
- Presse-ZIPs lassen sich mit einem Skript im Repo neu bauen.
Nach dem Merge ändert sich auf der Seite nur: die Tafel „Old School“ erscheint. Alles andere wirkt erst beim Umschalten.

## Ausgangslage
- Repo `robo-kob/mahjong` (öffentlich, GitHub Pages, Jekyll ohne Plugins), am Mac `~/Code/mahjong`. Stand `main` = PR #5 (`be93324`). Lokal ist noch `feat/website-1-0` ausgecheckt, lokales `main` ist hinter `origin/main`.
- Branch: `feat/website-startzustand` von `main`. Branch `social-media` **nicht anfassen**.
- Heutiger Schalter: `_config.yml` → `app_store_live: false`, `app_store_id: "6836356329"`, `app_store_url: ""`. Er wird verwendet in `_includes/store-button.html`, `_includes/app-store-badge.html`, `_layouts/landing.html` (Zeile mit `apple-itunes-app`, nur wenn `page.banner`), `press/index.md` und `de/presse/index.md` (Zeile „App Store“), `README.md`.
- Presse-ZIPs: `assets/press/thousand-steps-presskit-{en,de}.zip` (je ≈ 19 MB). Inhalt: `screenshots/*.png`, Trailer, App-Symbol, `factsheet.txt` + `descriptions.txt` (EN) bzw. `faktenblatt.txt` + `texte.txt` (DE). Das Bauskript von damals lag nur unter `/tmp` und ist weg.
- Steinsätze: `assets/tiles/{traditionell,tierkreis,voegel,tiere,weltraum}.jpg` (je 800 × 586), eingebunden in `index.html` und `de/index.html` im Block `<div class="sets">`.
- Quelle Tafel Old School (nur lesen): `~/Code/mahjong-ios/build/store/grafik/tafel-oldschool.jpg` (800 × 586, aus PR #156 von `mahjong-ios`).
- Entschieden:
  - Drei Zustände mit Vorbestell-Badge (Roli 15.12.).
  - Badge **nur schwarz**, auch im Dunkelmodus: Apple nennt das schwarze Badge „preferred“, der graue Rand gehört zur Grafik; das weiße ist nur eine Alternative (Apple Marketing Guidelines, gelesen 15.12.).
  - Store-Link jetzt ohne Kampagne: `https://apps.apple.com/app/id6836356329`. Den Kampagnenlink mit `ct=landing` trägt der Chat nach dem Start ein (geht erst, wenn die App Analysedaten hat).
  - Preise auf der Presseseite und im ZIP bleiben wie sie sind (USD am 11.12. in App Store Connect geprüft).

## Grenzen
- Nur das hier Verlangte, einfachste Lösung, Annahmen im PR nennen.
- Alle Regeln aus `auftraege/2026-12-11-website.md`, Abschnitt „Grenzen“, gelten weiter: kein JavaScript, keine fremden Ressourcen, keine Plugins, kein `<!--`, Preise in Zahlen nur auf den Presseseiten und im ZIP, Werkzeuge nur unter `/tmp/website/`, kein `sudo`.
- Wortlaut der Landingpage nicht ändern (freigegeben). Ausnahme: die Bildunterschrift der neuen Tafel.
- Nicht anfassen: `CNAME`, `.claude/`, `impressum.md`, Handbuch-Seiten, Branch `social-media`, das Repo `~/Code/mahjong-ios` (nur die eine Datei lesen, kein Git-Befehl dort).
- Badges unverändert übernehmen (Apple-Pflichtgrafik): nicht nachbauen, nicht bearbeiten, nicht optimieren.
- Keine Secrets lesen oder schreiben.

## Kostenbremse
- Modell: **Opus, Effort Mittel**. Ultracode aus. Subagenten nur lesend.
- In `/mcp` nichts aktiv.
- Nach jeder Phase committen. Bei 3 Fehlversuchen an derselben Stelle anhalten und berichten.

---

# Teil 1

### Phase 0 – Bestandsaufnahme (keine Änderungen)
1. `git status --short` → erwartet nur `?? auftraege/2026-12-15-website-startzustand.md`. Sonst STOPP und berichten.
2. Liegt eine Datei `.git/stale-maintenance-lock` herum: stehen lassen (Rest einer abgebrochenen Wartung, harmlos).
3. `git switch main && git pull --ff-only && git switch -c feat/website-startzustand` → `git log -1 --oneline` zeigt `be93324` oder neuer.
4. `ls -l ~/Code/mahjong-ios/build/store/grafik/tafel-oldschool.jpg` und `sips -g pixelWidth -g pixelHeight` darauf → 800 × 586 erwartet. Fehlt die Datei → STOPP und berichten.
5. Jekyll wie im Auftrag vom 11.12. (Phase 0.4) bereitstellen bzw. prüfen; Build nach `/tmp/website/site` fehlerfrei.

### Phase A – Badges
1. `mkdir -p assets/badges`. Laden mit `curl -fsSL -o <ziel> <url>`, danach `shasum -a 256` und `wc -c`:

| Ziel | URL | Erwartet |
|---|---|---|
| `assets/badges/app-store-badge-en.svg` | `https://toolbox.marketingtools.apple.com/api/v2/badges/download-on-the-app-store/black/en-us` | 10 804 Byte, SHA-256 `a26fc5b38380272c92e9019a2eb8b45542a66814b3e2b203772db8904b9fb99f` |
| `assets/badges/app-store-badge-de.svg` | `…/download-on-the-app-store/black/de-de` | 9 217 Byte, SHA-256 `4f2967e1f642dd16eec36ac4022f07b7a881cab6301a13be3a4ccfcd3206a614` |
| `assets/badges/pre-order-badge-en.svg` | `…/pre-order-on-the-app-store/black/en-us` | Prüfsumme unbekannt |
| `assets/badges/pre-order-badge-de.svg` | `…/pre-order-on-the-app-store/black/de-de` | Prüfsumme unbekannt |

   - Abweichende Prüfsumme bei den Download-Badges ist kein Fehler (Apple ändert die Grafik) → neue Datei nehmen, im PR nennen.
   - Jede Datei muss mit `<svg` beginnen (`head -c 200`) und darf kein `<script` enthalten.
   - Die Vorbestell-URL ist **nicht verifiziert** (nach dem Muster der Download-URL gebildet). Liefert sie kein SVG: keine andere Quelle raten, nichts nachbauen; Dateien fehlen lassen, Phase B trotzdem umsetzen und im PR unter „Offen“ melden (Roli lädt sie dann selbst von `https://toolbox.marketingtools.apple.com`).
2. Commit „chore: offizielle App-Store-Badges“.

### Phase B – Schalter mit drei Zuständen
1. `_config.yml`: `app_store_live` ersetzen durch
   ```yaml
   # App Store: soon | preorder | live – Umschalten = diese eine Zeile.
   # soon:     Knopf „Coming January 2027“ / „Ab Januar 2027“ ohne Link, kein Smart App Banner, Faktenblatt „coming soon“ / „folgt“.
   # preorder: Apples Vorbestell-Badge mit Link auf app_store_url, Smart App Banner.
   # live:     Apples Download-Badge mit Link auf app_store_url, Smart App Banner.
   app_store_state: soon
   ```
   `app_store_url: "https://apps.apple.com/app/id6836356329"` setzen, Kommentar: „Nach dem Start durch den Kampagnenlink mit ct=landing ersetzen.“ `app_store_id` bleibt.
2. `_includes/store-button.html`: `soon` → heutiger Knopf; `preorder` → Vorbestell-Badge; `live` → Download-Badge. `_includes/app-store-badge.html` bekommt dafür einen Parameter (z. B. `include app-store-badge.html kind="pre-order"`); Bildpfad `assets/badges/<kind>-badge-<lang>.svg` bzw. die bestehenden Dateinamen der Download-Badges; `alt` EN „Pre-order on the App Store“ / DE „Im App Store vorbestellen“ bzw. die heutigen Texte; Höhe wie heute (54). Der Link geht auf `site.app_store_url`.
3. `_layouts/landing.html`: Smart App Banner bei `preorder` und `live` (Bedingung sonst unverändert, also nur mit `page.banner`).
4. `press/index.md` und `de/presse/index.md`:
   - Zeile „App Store“: `soon` → „coming soon“ / „folgt“; `preorder` und `live` → Link `site.app_store_url`.
   - Zeile „Release“ / „Erscheinen“: `soon` → heutiger Text; `preorder` → „late January 2027 – pre-order now“ / „Ende Januar 2027 – jetzt vorbestellbar“; `live` → „out now“ / „jetzt erhältlich“.
5. `git grep -n "app_store_live"` → keine Treffer mehr (auch nicht in `README.md`; dort die Zeile auf `app_store_state` mit den drei Werten umschreiben).
6. Commit „feat: App-Store-Schalter mit Vorbestellung“.

### Phase C – Tafel Old School
1. `cp ~/Code/mahjong-ios/build/store/grafik/tafel-oldschool.jpg assets/tiles/oldschool.jpg`. Über ~250 KB → mit `sips` (JPEG-Qualität) verkleinern, 800 × 586 behalten.
2. `index.html` und `de/index.html`: sechste `<figure>` im Block `sets` nach „Weltraum“/„Space“, gleiche Attribute wie die anderen. `alt` EN „Old School tiles“, DE „Steine Old School“. Bildunterschrift EN „Old School · sold separately“, DE „Old School · eigener Kauf“ (kein Preis).
3. Commit „feat: Steinsatz Old School auf der Landingpage“.

### Phase D – Presse-ZIPs mit Bauskript
1. `tools/presskit.sh` anlegen (Bash, nur macOS-Bordmittel `unzip`/`zip`/`cp`), `tools` in `_config.yml` unter `exclude` aufnehmen.
   - Textquellen ins Repo: `tools/presskit/en/{factsheet.txt,descriptions.txt}` und `tools/presskit/de/{faktenblatt.txt,texte.txt}`, einmalig aus den heutigen ZIPs entpackt.
   - In beiden Faktenblättern die Zeile „App Store: coming soon“ bzw. „App Store: folgt“ ersetzen durch `App Store: https://apps.apple.com/app/id6836356329`. Sonst nichts ändern; Abgleich mit der Faktenblatt-Tabelle der Presseseite (Zustand `soon`) im PR nennen, falls etwas abweicht.
   - Das Skript baut je Sprache unter `/tmp/website/presskit/` den Ordner `thousand-steps-presskit-<lang>/` (Screenshots PNG aus `assets/press/<lang>/`, Trailer, `assets/press/icon-1024.png` als `thousand-steps-icon-1024.png`, die Textdateien) – gleicher Aufbau und gleiche Dateinamen wie heute – und schreibt mit `zip -X -r` nach `assets/press/thousand-steps-presskit-<lang>.zip`. Kopf des Skripts: zwei Sätze, wann man es laufen lässt.
2. Skript laufen lassen. `unzip -l` beider ZIPs vergleichen mit der Liste von vorher → gleiche Dateien, je ZIP ≤ 25 MB. Größenangabe am Download-Knopf der Presseseiten („19 MB“) nachziehen, falls sie sich ändert.
3. Commit „feat: Bauskript Pressemappe, Store-Link im Faktenblatt“.

### Phase E – Prüfung
1. Jekyll-Build in allen drei Zuständen, ohne `_config.yml` zu ändern: je eine Datei `/tmp/website/state-<wert>.yml` mit `app_store_state: <wert>`, bauen mit `--config _config.yml,/tmp/website/state-<wert>.yml --destination /tmp/website/site-<wert>` → alle fehlerfrei.
2. Je Zustand im gebauten `/index.html`, `/de/index.html`, `/press/index.html`, `/de/presse/index.html` per `grep` belegen:
   - `soon`: kein `apple-itunes-app`, kein `assets/badges`, „coming soon“ / „folgt“.
   - `preorder`: `apple-itunes-app` mit `app-id=6836356329` auf den Landingpages, `pre-order-badge-<lang>.svg`, Link `https://apps.apple.com/app/id6836356329`.
   - `live`: `apple-itunes-app`, `app-store-badge-<lang>.svg`, derselbe Link.
3. Screenshots (Playwright WebKit wie am 11.12., nach `_pruefung/`, bleibt lokal): Landingpage EN + DE oberer Bereich bei 393 hell und dunkel in allen drei Zuständen (`<seite>-<zustand>-393-<hell|dunkel>.png`); Block Steinsätze EN + DE bei 375, 440 und 1280 hell; `/press/` Faktenblatt bei 393 hell im Zustand `live`. Dazu je Seite 393 hell mit großer Schrift im Zustand `live`. Selbst ansehen: Badge nicht verzerrt, nichts abgeschnitten oder überlappend, kein waagrechtes Scrollen, sechs Tafeln sauber im Raster.
4. Link-Skript vom 11.12. (neu unter `/tmp/website/` anlegen, falls weg) auf alle drei Builds → 0 Fehler, inkl. Badge-Dateien und ZIPs.
5. `grep -rnE "<script|<!--|mcp__" /tmp/website/site-*` → keine Treffer; fremde Ressourcen wie im Auftrag vom 11.12. (Phase D.5) → nur `thousandsteps.app` oder leer. Der Store-Link ist ein `<a href>` und damit erlaubt.
6. Preise in Zahlen weiterhin nur auf den Presseseiten (Grep aus Phase D.6 vom 11.12.).

### Prüfliste (vor dem Push)
- [ ] Builds `soon`/`preorder`/`live` fehlerfrei, Grep-Belege aus Phase E.2 vollständig.
- [ ] Gebauter Zustand mit unveränderter `_config.yml` = `soon`: Seite sieht aus wie heute plus Tafel Old School.
- [ ] `git grep -n "app_store_live"` → leer.
- [ ] Badges: Größe und SHA-256 im PR; Vorbestell-Badges vorhanden oder als offen gemeldet.
- [ ] `ls /tmp/website/site-soon/tools /tmp/website/site-soon/auftraege 2>/dev/null` → nichts.
- [ ] `git diff --stat main` → nur `_config.yml`, `_includes/`, `_layouts/landing.html`, `index.html`, `de/index.html`, `press/index.md`, `de/presse/index.md`, `README.md`, `assets/badges/`, `assets/tiles/oldschool.jpg`, `assets/press/*.zip`, `tools/`, diese Auftragsdatei.
- [ ] `git diff main | grep -iE "password|token|api_key|secret"` → keine Klartextwerte.
- [ ] Commit-Nachrichten Deutsch, Präfix `feat:`/`chore:`/`docs:`.

### Ausgabe
`git push -u origin feat/website-startzustand`, PR gegen `main`, Titel „Website: Startzustand (Vorbestellung, Badges, Old School)“. Beschreibung: was und warum, Schalter mit den drei Werten und genau welche Zeile beim Umschalten zu ändern ist, Badge-Größen und Prüfsummen, ZIP-Inhalt und -Größen alt → neu, Bildgröße `oldschool.jpg`, Ergebnisse aller Prüfpunkte, Annahmen, Offenes. Danach `~/.claude/notify-done.sh "Website Startzustand fertig"`, falls vorhanden.

### Haltepunkt
Nach Push und PR STOPP. Zusammenfassung mit PR-Link zeigen und auf Freigabe warten. Kein Merge, kein Push auf `main`, keine Änderung an `app_store_state` in `_config.yml`, keine Tags, nichts außerhalb des Auftrags löschen.

---

## Teil 2 (gesperrt)
Erst nach ausdrücklicher Freigabe im Chat, und nur durch Roli bzw. den Projekt-Chat:
- PR mergen („Create a merge commit“), Online-Gang am iPhone prüfen.
- Ab Vorbestellung (≈ Mitte Januar): `app_store_state: preorder`.
- Starttag: `app_store_state: live`; nach dem Start `app_store_url` auf den Kampagnenlink mit `ct=landing`.
