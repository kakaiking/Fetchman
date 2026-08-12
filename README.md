# Fetchman

Browser-based HTTP client and RSS reader. Send requests, inspect responses, save collections, and keep history — all client-side, no backend.

**Live demo:** [kakaiking.github.io/Fetchman](https://kakaiking.github.io/Fetchman/)

## Features

- **HTTP client** — GET, POST, PUT, PATCH, DELETE, HEAD, OPTIONS
- **Auth** — Bearer token, Basic Auth, or custom API key header
- **Request body** — JSON, form URL-encoded, or plain text
- **Custom headers** and configurable timeout
- **CORS bypass** — optional proxy via corsproxy.io or allorigins.win
- **Webhook helpers** — Discord and Slack JSON templates
- **RSS parsing** — XML feeds rendered as readable cards alongside raw body/headers
- **Collections & history** — saved in `localStorage`
- **Backup** — export/import history and collections as JSON

## Quick start

### Online

Open the [live demo](https://kakaiking.github.io/Fetchman/).

### Locally

```bash
./serve.sh
```

Opens `http://localhost:8000/fetch.html` (needs Python, Node.js, or PHP).

Or open `index.html` / `fetch.html` directly in a browser. Proxied requests work best when served over HTTP (use `serve.sh`).

## Usage

1. Choose a method and enter a URL.
2. Optionally set CORS proxy, headers, auth, and body.
3. Click **Send**.
4. Review status, timing, and response tabs (Parsed RSS / Body / Headers).
5. **Save to Collection** to keep a named request, or reopen recent ones from **History**.
6. Use **Export JSON** / **Import JSON** in the sidebar to back up or restore data.

## Project layout

| File | Role |
|------|------|
| `index.html` | App entry (GitHub Pages) |
| `fetch.html` | Same app (used by `serve.sh`) |
| `serve.sh` | Local static file server |

## Notes

- Data stays in the browser (`localStorage`). Clearing site data removes history and collections unless you exported a backup.
- Third-party CORS proxies may rate-limit or fail; use **None** when the target allows direct browser requests.
