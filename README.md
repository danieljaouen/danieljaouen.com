# danieljaouen.com

My personal site: one static page in twenty-four languages (no build step, no
external fonts or scripts), served at <https://danieljaouen.com/> by
[Lepton](https://trylepton.app/)'s `httpd`.

| Page | Language |
| --- | --- |
| `index.html` | English |
| `zh-hant/index.html` | Chinese (Traditional) |
| `zh-hans/index.html` | Chinese (Simplified) |
| `ja/index.html` | Japanese |
| `ko/index.html` | Korean |
| `th/index.html` | Thai |
| `vi/index.html` | Vietnamese |
| `fil/index.html` | Filipino |
| `ms/index.html` | Malay |
| `es/index.html` | Spanish |
| `fr/index.html` | French |
| `de/index.html` | German |
| `pt-br/index.html` | Portuguese (Brazil) |
| `it/index.html` | Italian |
| `nl/index.html` | Dutch |
| `sv/index.html` | Swedish |
| `fi/index.html` | Finnish |
| `pl/index.html` | Polish |
| `cs/index.html` | Czech |
| `el/index.html` | Greek |
| `hu/index.html` | Hungarian |
| `ro/index.html` | Romanian |
| `bg/index.html` | Bulgarian |
| `hr/index.html` | Croatian |

The pages share `style.css` and have the same markup: a change to one
(a new section, a link) goes in all twenty-four. Each page lists the others in
its language menu and in `<link rel="alternate" hreflang>`.

Lepton's numbers (lines, commands, tests, releases) are set on every page
at once, written each page's way (86.000 in German, 86 000 in Swedish;
`stats.exs` lists every language's format):

```sh
elixir stats.exs 86000 236 1067 315   # LINES COMMANDS TESTS RELEASES
```

To preview it locally, on Lepton:

```sh
httpd .            # http://localhost:8080/
```
