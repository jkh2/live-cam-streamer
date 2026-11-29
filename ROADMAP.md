# Sentinel Vantage: Roadmap
*by Sentinel AI Systems · started Thanksgiving 2026 · James, Claude & Grok*

## The rule (applies to every item below)
1. **Live video only.** No recordings, replays, or still-image cams.
2. **Only cameras published on purpose.** Each one comes from its owner's own channel, with embedding allowed by the owner. We never scan for devices or show unsecured, private, or "found" cameras.
3. **People stay in control.** Owners can turn a cam off by disabling embedding or ending the stream. Anyone can report a cam. Nothing community-submitted goes live without human review.
4. **Freedom of religion.** Houses of worship and holy sites of every faith are welcome, and no religion is censored. Sacred places pass exactly the same checks as any other cam (live, owner-published, embeddable), and none is ever excluded for being religious.

---

## ✅ Shipped
**Nov 29, 2026:** catalog grew from 146 to **801 verified cams in 93 countries**: Claude 659, GrokBot 81, ChatGPT 61 (Nepal & Everest, Cappadocia, Botswana & Zimbabwe waterholes, Kyoto, Busan, Hanoi, Guatemala volcanoes, Jamaica, Greenland, Midway Atoll, Churchill polar bears, Starbase & Cape Canaveral, and more). Submissions opened to any public stream. New **Sacred** layer (52 cams): Fátima, Lourdes, St. Peter's, Jasna Góra, Medjugorje, Assisi, Cologne and Milan cathedrals, the Western Wall, Mecca and Medina, Siddhivinayak, Swaminarayan mandirs, ISKCON, Gurdwara Bangla Sahib, Sensō-ji and Kyoto's temples and shrines.

### v1 (Nov 26–27, 2026)
- Real-time 3D globe: live sun position, city lights, ocean glint, golden-hour band
- **146 verified live cams** on every continent except Antarctica, in 10 categories
- Fly-to windows tethered to the globe; local time, sun angle, nearby cams, save, share, report
- Follow the Sun / Wander / Surprise tours; search; place fly-to
- **My Galaxy:** saved cams as a flyable spiral starfield (concept: James & Grok; first build: Claude)
- Watch wall (up to 9 cams at once)
- **Community submissions** (Supabase): anyone can suggest any public live stream; checked for real / embeddable / live, then reviewed in an admin review page
- Optional YouTube API key: live verification and live search across all of YouTube
- Nightly GitHub Action that re-verifies every cam (first run: 146/146 live)

---

## 🔧 Phase 1: Upkeep (small, protects what's live)
- [ ] **Reports go to the review queue**, not GitHub issues (most people don't have GitHub accounts). Add a `reports` table, a "report" action in `review.html`, and auto-hide a cam after N reports pending review.
- [ ] **Keep Supabase awake:** the nightly action touches the database so the free project never pauses.
- [ ] **New-submission notice:** a daily note to James when the review queue has items.
- [ ] **Community cams in the nightly refresh:** re-check approved submissions; hide dead ones.
- [ ] **Lite mode** for older phones (2D map fallback when WebGL is slow or missing).

## 🌍 Phase 2: A living globe
- [ ] **Live clouds:** NASA GIBS daily satellite cloud layer wrapped over the Earth.
- [ ] **Local weather in each window** (temperature, conditions, wind) from Open-Meteo.
- [ ] **ISS as a moving light** in real orbit, opening NASA's own live feed from the station.
- [ ] **Real night sky:** Moon in its actual phase and position; true star field.
- [ ] Ambient soundscapes per category (optional, off by default).

## 💛 Phase 3: Personal
- [ ] **Sunrise alerts:** "Your Venice cam is at sunrise in 10 minutes" (browser notifications).
- [ ] **Installable app (PWA):** home-screen icon, full-screen launch.
- [ ] **Postcards:** share a link that opens straight to a cam with its name and local time (text + link only, never captured frames).
- [ ] My Galaxy ideas for Grok: constellations people can name, region clustering, a warp transition into the globe, a spatial index past 10k stars. See `docs/GROK-HANDOFF.md`.

## 📡 Phase 4: Grow the catalog (ongoing, as many cams as we can find)
**Goal milestones:** ~~300~~ ✓ → ~~500~~ ✓ → 1,000 → 2,500 verified live cams.

**Fill the dark spots first:** Antarctica (research stations), Central Asia, Middle East & North Africa, West & Central Africa, Pacific islands (Fiji, Tahiti, Samoa), Russia's far east, South America's interior, India & South Asia, mainland China. *(Partly filled Nov 29: Nepal, Greenland, Botswana, Zimbabwe, Guatemala, Jamaica, Caucasus, Midway.)*

**Operator channels to harvest next:** big publishers that run many owner-published cams, such as explore.org, Africam, afarTV, livespotting, feratel, Kyoto City Tourism Association, Webcam Nepal, Mallorca Webcam, Maaxcam (Brazil), Geolan (Brazil), Paesaggi Digitali (Italy), Mount Washington Observatory, EarthCam and Steel Highway Railcams.

**Discovery guides (browse, don't copy):** WorldCam, Camlisted, EarthCam's directory. Use them to learn what exists, then add each cam from the owner's own stream through our checks.

**Category depth:** more wildlife (seasonal: Katmai bears, hawk nests, sea turtle nests, migrations), more aurora/night-sky cams, volcano & weather cams, harbors and canals, mountain huts and ski areas, city squares in every capital.

**How cams get added:**
1. **Curated batches** (Claude + James): search per region and category, verify each stream is live and embeddable, place it accurately, set its time zone, and add it to `data/cams.json`.
2. **Community submissions** through ＋ Add a camera (anyone, any public stream), reviewed in `review.html`.
3. **Discovery crawler (v2):** finds public web pages that embed live streams (via Common Crawl, never device scanning) and feeds a **review queue**. Nothing it finds goes live without approval. Rejects raw device URLs and default camera paths.

**Checklist for every new cam**
- [ ] Live right now, and embeddable (oEmbed OK)
- [ ] Published by the owner as a public camera (official channel, venue, city, park, business, or a hobbyist's own stream)
- [ ] No private homes or interiors, and no people filmed without consent (public streets and venues are fine)
- [ ] Accurate location (lat/lon to the spot), IANA time zone, category, owner credit
- [ ] Not a recording, a compilation "tour," or a re-stream of someone else's cams

## 🎥 Phase 4b: Non-YouTube cameras (decision pending)
Many great owner-published cams live outside YouTube: Live From Iceland, Tahiti Airport Motel, Pago Pago Harbor and the Cumbres & Toltec railyard in Chama (IPCamLive / Brownrice players), plus DOT and road-agency HLS video (Caltrans, MnDOT, DelDOT, VDOT, Norway's Statens vegvesen).
- Needs: a second player type in the app (HLS via hls.js, and owner iframes) and a `source` field per cam.
- Permission: YouTube embedding is the owner's built-in consent. For other players, **ask the owner first** (iframes) or follow the agency's open-data terms and credit (HLS). Keep road cams in a separate, optional "Roads" layer.

## 🛡️ Phase 5: Trust & discovery
- [ ] **Verified-owner badge:** owner puts a short code in their stream description; the server confirms it via the YouTube API → ✓ badge.
- [ ] **Submission status link** for submitters ("pending / approved").
- [ ] Other platforms whose owners publish embeds on purpose (official city/DOT HLS feeds with CORS, park services, observatories).
- [ ] "Trending now" and seasonal event calendar (eclipses, launches, migrations).

---

## Notes for whoever picks this up next
- Static site, no build step: `python3 -m http.server` and open `localhost:8000`.
- Supabase project: `sentinel-vantage` (schema in `supabase/migrations`, functions in `supabase/functions`).
- Secrets: `ADMIN_KEY`, `YT_API_KEY` (Supabase); `YT_API_KEY` (GitHub Actions).
- Gallery contract: `docs/gallery-integration.md`.
