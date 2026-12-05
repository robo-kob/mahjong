# Auftrag handbuch-name-kaeufe (2026-12-05)

## Ziel
Die Seite `https://thousandsteps.app` (dieses Repo, GitHub Pages) passt zu Build 17 der App (0.12.0): neuer Name, neues Geschäftsmodell (frei spielbarer Teil plus Einmalkauf „Vollversion“ statt „14 Tage ausprobieren“), Kontakt `feedback@thousandsteps.app`, korrigierter Impressum-Satz. Erkennbar daran, dass die Prüf-Suche unten außerhalb von `store/` nichts mehr findet.

## Ausgangslage
- Repo `robo-kob/mahjong` (Handbuch, Jekyll), am Mac `~/Code/mahjong`. Neuer Branch `docs/handbuch-name-kaeufe` von `main`.
- Die lokale Kopie ist hinter `origin/main` (dort gibt es schon `CNAME`, `baseurl: ""`, `url: "https://thousandsteps.app"`) – Schritt 1 holt das nach.
- Betroffene Dateien: `_config.yml`, `index.md`, `en/index.md`, `fragen.md`, `en/faq.md`, `impressum.md`.
- Entschieden (Roli, 4./5.12.2026):
  - Name der App: **„Thousand Steps: Mahjong“**; unter dem App-Symbol steht „Thousand Steps“ (`CFBundleDisplayName` in `~/Code/mahjong-ios/Mahjong/InfoPlist.xcstrings`).
  - Frei: in jeder Spielart Level 1–15, dazu die Tages-Challenge in Klassisch und „Paare finden“. Ein einmaliger Kauf „Vollversion“ schaltet den Rest frei. Kein Preis in Zahlen auf der Seite („den Preis zeigt der App Store“). Familienfreigabe ist an.
  - Kontakt überall `feedback@thousandsteps.app`.
  - Impressum: „Die App „Thousand Steps: Mahjong“ wird von robokob angeboten.“
- Die große Handbuch-Ergänzung (Paare finden, Käufe, Steinsätze, FAQ, Sprachen, Screenshots, `store/`) kommt später als eigener Auftrag – hier **nicht**.

## Grenzen
- Nur die unten genannten Stellen ändern, Texte wörtlich wie vorgegeben. Annahmen im Plan nennen.
- Nicht anfassen: `store/` (alle Dateien), `handbuch.md`, `en/manual.md`, `datenschutz.md`, `en/privacy.md`, `danksagung.md`, `en/credits.md`, `_layouts/`, `_data/`, `assets/`, `CNAME`, `README.md`, `.claude/`, die ungetrackte Datei `_auftrag-handbuch-2.md`.
- Das App-Repo `~/Code/mahjong-ios` nur lesen, nichts darin ändern, kein Git-Befehl darin.
- Keine Secrets lesen oder schreiben. Die Telefonnummer und Anschrift im Impressum bleiben unverändert.

## Kostenbremse
- Modell: **Opus** (Korrektur), Ultracode aus. Kein Subagent nötig.
- In `/mcp` nichts aktiv.
- Nach jeder Etappe committen. Bei 3 Fehlversuchen an derselben Stelle anhalten und berichten.

## Schritte
1. **main nachziehen, Branch anlegen:** `git status --short` (erwartet: nur `?? _auftrag-handbuch-2.md` und `?? auftraege/`), dann `git switch main && git pull --ff-only`, dann `git switch -c docs/handbuch-name-kaeufe`. Prüfen: `ls CNAME && grep -n "url:" _config.yml` → `CNAME` existiert, `url: "https://thousandsteps.app"`. Diese Auftragsdatei (`auftraege/2026-12-05-handbuch-name-kaeufe.md`) mit `git add` in den ersten Commit.
2. **Begriffe aus der App holen (nur lesen):** In `~/Code/mahjong-ios/Mahjong/Localizable.xcstrings` die englischen Werte für „Vollversion“, „Klassisch“, „Paare finden“ und „Tages-Challenge“ nachsehen und im englischen Text unten genau diese verwenden (Platzhalter in `«…»`). Im Plan nennen, welche Werte gefunden wurden.
3. **`_config.yml`:**
   - Kommentar `# Arbeitstitel – der Name der App steht nur hier.` → `# Name der App – er steht nur hier.`
   - `app_name: "Mahjong Meister"` → `app_name: "Thousand Steps: Mahjong"`
   - `app_short_name: "Mahjong"` → `app_short_name: "Thousand Steps"`
   - `contact_email: "robokob.app@proton.me"` → `contact_email: "feedback@thousandsteps.app"`
4. **`index.md`, Abschnitt „Stand“:** den Satz „Geplant ist: kostenlos laden, 14 Tage alles ausprobieren, dann ein einmaliger Kauf. Kein Abo, keine Werbung.“ ersetzen durch:
   > Kostenlos laden und spielen: In jeder Spielart sind die Level 1–15 frei, dazu die Tages-Challenge in Klassisch und „Paare finden“. Ein einmaliger Kauf, die Vollversion, schaltet alles Übrige frei. Kein Abo, keine Werbung.
5. **`en/index.md`:** den Satz „The plan: free to download, try everything for 14 days, then a one-time purchase. No subscription, no ads.“ ersetzen durch:
   > Free to download and play: in every mode, levels 1–15 are open, plus the «Daily Challenge» in «Classic» and «Pairs». A one-time purchase, the «Full Version», unlocks everything else. No subscription, no ads.
6. **`fragen.md`:** Den ganzen Abschnitt `### Was passiert nach 14 Tagen? {#nach-14-tagen}` samt Absatz ersetzen durch:
   > ### Was ist kostenlos? {#kostenlos}
   >
   > Du lädst die App kostenlos. In jeder Spielart sind die Level 1–15 frei, dazu die Tages-Challenge in Klassisch und „Paare finden“ – ohne Zeitgrenze. Ein einmaliger Kauf, die Vollversion, schaltet alles Übrige dauerhaft frei, auch auf deinen anderen Geräten mit derselben Apple-ID und über die Familienfreigabe für deine Familie. Kein Abo, keine Werbung. Den Preis zeigt der App Store.
   Danach `grep -rn "nach-14-tagen" --exclude-dir=.git .` → keine Treffer (sonst Link auf `#kostenlos` umstellen und im Bericht nennen).
7. **`en/faq.md`:** Den Abschnitt `### What happens after 14 days? {#after-14-days}` samt Absatz ersetzen durch:
   > ### What is free? {#free}
   >
   > The app is free to download. In every mode, levels 1–15 are open, plus the «Daily Challenge» in «Classic» and «Pairs» – with no time limit. A one-time purchase, the «Full Version», unlocks everything else for good, also on your other devices with the same Apple Account and for your family through Family Sharing. No subscription, no ads. The App Store shows the price.
   Danach `grep -rn "after-14-days" --exclude-dir=.git .` → keine Treffer (sonst Link umstellen, im Bericht nennen).
8. **`impressum.md`:** `Die App wird unter dem Namen „robokob“ angeboten.` → `Die App „{{ site.app_name }}“ wird von robokob angeboten.` (ergibt „Thousand Steps: Mahjong“).
9. Commit „docs: Name, Kaufmodell und Kontakt für 0.12.0“.

## Prüfliste (vor dem Push)
- [ ] `grep -rn -E "Mahjong Meister|proton|Arbeitstitel|14 Tage (alles|lang)|nach 14 Tagen|for 14 days|after 14 days|unter dem Namen" --exclude-dir=.git --exclude-dir=store --exclude-dir=auftraege --exclude=_auftrag-handbuch-2.md .` → keine Treffer
- [ ] `grep -n "letzten 14 Tage" handbuch.md` und `grep -n "last 14 days" en/manual.md` → je ein Treffer (Statistik, bleibt)
- [ ] `grep -rn "«" --exclude-dir=.git --exclude-dir=auftraege .` → keine Treffer (alle Platzhalter ersetzt)
- [ ] `git diff --stat main` → genau `_config.yml`, `index.md`, `en/index.md`, `fragen.md`, `en/faq.md`, `impressum.md`, `auftraege/2026-12-05-handbuch-name-kaeufe.md`
- [ ] Falls `jekyll` installiert ist: `jekyll build --destination /tmp/hb-site` → ohne Fehler, und `grep -l "Thousand Steps: Mahjong" /tmp/hb-site/index.html /tmp/hb-site/impressum/index.html` → beide. Ist es nicht installiert: nicht installieren, im Bericht vermerken.
- [ ] Kein Secret im Diff: `git diff main | grep -iE "password|token|api_key|secret"` → keine Treffer
- [ ] Commit-Nachrichten Deutsch, Präfix `docs:`

## Ausgabe
`git push -u origin docs/handbuch-name-kaeufe`, PR gegen `main` öffnen. Titel: „docs: Name, Kaufmodell und Kontakt für 0.12.0“. Beschreibung: was, warum (Teilen-Text und Einstellungen in 0.12.0 verlinken auf `thousandsteps.app`), Dateien, die in Schritt 2 gefundenen englischen Begriffe, Ergebnis der Prüfliste, offene Annahmen. Kurzbericht im Chat.

## Haltepunkt
Nach dem Push des Branches und dem Öffnen des PR STOPP. Zusammenfassung zeigen und auf meine Freigabe warten. Kein Merge, kein Push auf main, kein Löschen von Branches oder Dateien, keine Tags.

## Teil 2 (gesperrt)
Erst nach ausdrücklicher Freigabe im Chat, und nur durch Roli:
- PR auf GitHub mergen. GitHub Pages baut danach selbst; Roli prüft `https://thousandsteps.app`, `/fragen/#kostenlos`, `/en/faq/#free` und `/impressum/`.
