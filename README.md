# mahjong

Webseite zur App für iPhone und iPad: Landingpage (`/`, `/de/`), Pressemappe (`/press/`, `/de/presse/`), Handbuch, Support und Datenschutz, auf Deutsch und Englisch.
Erreichbar über GitHub Pages unter <https://thousandsteps.app/>.

- Reines Markdown mit Jekyll, wie GitHub Pages es baut; eigenes schlichtes Layout in `_layouts/`,
  keine externen Ressourcen, kein Build-Werkzeug.
- Der Name der App steht nur in `_config.yml` (`app_name`).
- `impressum.md` ist veröffentlicht (`/impressum/`) und im Fuß jeder Seite verlinkt.
- App-Store-Knopf: `app_store_state` in `_config.yml` mit den Werten `soon` (Knopf ohne Link), `preorder` (Vorbestell-Badge) und `live` (Download-Badge); Link in `app_store_url`, Badge-Dateien unter `assets/badges/`.
