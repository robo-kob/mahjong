# mahjong

Webseite zur App für iPhone und iPad: Landingpage (`/`, `/de/`), Pressemappe (`/press/`, `/de/presse/`), Handbuch, Support und Datenschutz, auf Deutsch und Englisch.
Erreichbar über GitHub Pages unter <https://thousandsteps.app/>.

- Reines Markdown mit Jekyll, wie GitHub Pages es baut; eigenes schlichtes Layout in `_layouts/`,
  keine externen Ressourcen, kein Build-Werkzeug.
- Der Name der App steht nur in `_config.yml` (`app_name`).
- App-Store-Knopf: `app_store_live` in `_config.yml` (vorher `app_store_url` und die Badge-Dateien unter `assets/badges/`).
- `impressum.md` ist veröffentlicht (`/impressum/`) und im Fuß jeder Seite verlinkt.
