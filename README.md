# Saved Places Map

Static web app mapping places from Instagram saved collections (Travel, Europe,
Japan, China). Region tabs (World / Japan / India / Europe / China / North
America / Rest of Asia), clustered Leaflet/OpenStreetMap pins, country/city
lists, search, category filters, discreet reel links. No build step:
`index.html` fetches `places.json` at runtime. Pins are approximate
(city/area level).

## Deploy on Coolify

1. In Coolify: **New Resource → Application → Public/Private Repository**,
   select this repo, branch `main`.
2. Build pack: **Dockerfile** (repo root `Dockerfile`, nginx:alpine).
3. Port: **80** (Ports Exposes / container port).
4. Domain: set your subdomain, e.g. `https://travel.example.com`
   (point the DNS record at the Coolify server first; Coolify issues the
   Let's Encrypt certificate).
5. Enable **Auto Deploy**: add the Coolify webhook URL in GitHub repo
   **Settings → Webhooks** (push events), or connect Coolify's GitHub App.
   Every push/merge to `main` then rebuilds and redeploys automatically.
6. Deploy. No environment variables needed.

Local check: `docker build -t travel-map . && docker run -p 8080:80 travel-map`
then open http://localhost:8080.

## Weekly update flow (PR-based)

1. Muse pulls the four saved collections, extracts places from new saves
   only, applies the content rule (nothing explicit/inappropriate), dedupes.
2. Muse pushes a branch `update/YYYY-MM-DD` with the updated `places.json`
   and opens a pull request summarising new posts/places by country.
3. Review and merge the PR.
4. Merge to `main` triggers the Coolify webhook → image rebuild → deploy.
   Nothing goes live without the merge.

Data file: `places.json` — array of
`{name, city, country, continent, category, note, lat, lng, source_url, collection}`.

## UI regression checklist
Dark mode only (no light toggle); Esri dark tiles with English labels (no API key - do not use CARTO); region tabs lock map bounds; pin click filters the side panel; neutral "Travel Map" heading with no "saved" wording; panel scrollbar contained in rounded corners. Weekly data updates should only change places.json.
