# Changelog

All notable changes to Tessera are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project
adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## 0.3.14 — 2026-12-27

### Changed

- **Elixir's built-in `JSON` instead of Jason.** The layer encodes its tile sources with
  `JSON` (Elixir 1.18+, already this package's floor), and `jason` is no
  longer a dependency.

## 0.3.13 — 2026-12-02

Patch — the fresco requirement is open to the end of 0.x (`>= 0.17.0 and
< 1.0.0`, with the older lines still named). Until now every fresco minor
needed a Tessera release that named it before a host could install it.
Fresco keeps its 0.x releases additive, so a new one now reaches a host
through `mix deps.update fresco` alone; a breaking fresco would be 1.0.0,
which this does not admit. Nothing in Tessera changes. Also moves the
lock off the Phoenix and LiveView versions with open advisories (the lock
is not part of the package).

## 0.3.12 — 2026-11-18

Patch — allow fresco 0.17.x (`~> 0.17.0` added to the version
constraint). Nothing in Tessera changes: 0.17 only keeps a copy of a viewer
element as the server rendered it, for Etcher's offline mode — the
stage/layer API Tessera uses is untouched. Also moves the lock off
advisory-flagged plug 1.20.3.

## 0.3.11 — 2026-11-11

Patch — allow fresco 0.16.x (`~> 0.16.0` added to the version
constraint). Nothing in Tessera changes: 0.16 adds "Export as PDF"
(`pdf_export`, export layers for extensions) and `nav_style: :bar`, the nav
drawn as one dark bar — the stage/layer API Tessera uses is untouched.
Also moves the lock off advisory-flagged phoenix_html 4.3.0 and
plug_crypto 2.2.0.

## 0.3.10 — 2026-10-22

Patch — allow fresco 0.15.x (`~> 0.15.0` added to the version
constraint). Nothing in Tessera changes: 0.15 adds a gallery strip laid
over the viewer (`Fresco.gallery`), an opt-in `pan_centre` attribute and
a truer first paint for `actual_size` canvases — the stage/layer API
Tessera renders into is untouched. Without this alternative a host cannot
resolve fresco past 0.14, whatever its own requirement says, and the
failure names neither library.

## 0.3.9 — 2026-10-15

Patch — allow fresco 0.14.x (`~> 0.14.0` added to the version
constraint). Nothing in Tessera changes: 0.14's `actual_size` (real-pixel
zoom, an actual-size button and a zoom control) is an opt-in attribute,
and its dot grid is the viewer's own background — the stage/layer API
Tessera renders into is untouched. Without this alternative a host cannot
resolve fresco past 0.13, whatever its own requirement says, and the
failure names neither library.

## 0.3.8 — 2026-09-23

Patch — allow fresco 0.13.x (`~> 0.13.0` added to the version
constraint). Nothing in Tessera changes: 0.13 is a gesture release, and
the stage/layer API Tessera renders into is untouched. It reads a wheel
event as the three things it can be (a notch zooms, two fingers on a
trackpad move the view, a pinch zooms) and converts deltas that arrive
in LINES into the pixels its rates are priced in — hardware that reports
that way bought a fiftieth of the zoom it should. Without this
alternative a host cannot resolve fresco past 0.12, whatever its own
requirement says, and the failure names neither library.

## 0.3.7 — 2026-09-17

### Fixed

- **Source picks account for devicePixelRatio.** The displayed width every
  decision compares against — raster rung picks, DZI tile activation, and
  the pyramid level choice — was measured in CSS px, so hiDPI displays
  under-counted the pixels actually being lit by the dpr factor. On a 4K
  monitor at 200% OS scaling a ~1632-CSS-px viewer column read as smaller
  than `large`'s 1920, so an 11384-px original never loaded and `large`
  sat stretched across ~3264 physical pixels — visibly soft, with the
  sharp file right there on the server. The width is now in device px
  (`scale × canvas-width × devicePixelRatio`), and the same monitor walks
  the ladder all the way up.

## 0.3.6 — 2026-09-16

Patch — allow fresco 0.12.x (`~> 0.12.0` added to the version
constraint). Fresco 0.12.0 is backward-compatible with the stage/layer
API Tessera renders into; its changes are clamp-state introspection for
peer overlays (`isInfiniteCanvas`, `getZoomFloor`), a dot-grid toggle,
and an overlay exemption from the native-drag cancel. Without this
alternative, a host taking etcher 0.14 (whose out-of-bounds pan/zoom
features want fresco ≥ 0.12) cannot resolve fresco past 0.11.

## 0.3.5 — 2026-08-08

Patch — allow fresco 0.11.x (`~> 0.11.0` added to the version
constraint). Fresco 0.11.0 is backward-compatible with the stage/layer
API Tessera renders into; its changes are a background-grid toggle,
middle-drag panning, and an exemption that stops the canvas cancelling
native drags over an overlay.

Tessera is a transitive dependency of PhoenixKit, so this constraint held
every host below fresco 0.11 whatever they asked for themselves.

## 0.3.4 — 2026-07-19

Patch — allow fresco 0.10.x (`~> 0.10.0` added to the version
constraint). Fresco 0.10.0 is backward-compatible with the stage/layer
API Tessera renders into.

## 0.3.3 — 2026-07-16

Patch — allow fresco 0.9.x.

### Changed

- Allow **fresco 0.9.x** (`~> 0.9.0` added to the version constraint). Fresco
  0.9.0 is backward-compatible with the handle API Tessera uses — its changes
  are additive (viewer `persist_rotation` + rotation handle methods, nav icon
  refresh). Verified against it (compile + tests). No code changes — unblocks
  consumers whose other deps (e.g. etcher 0.8.0) already allow fresco 0.9.x.

## 0.3.2 — 2026-07-06

Patch — allow fresco 0.8.x.

### Changed

- Allow **fresco 0.8.x** (`~> 0.8.0` added to the version constraint). Fresco
  0.8.0 is backward-compatible with the handle API Tessera uses — no code
  changes required; this only widens the dependency so consumers can adopt it.

## 0.3.1 — 2026-06-14

Patch — quicker resolution switching on zoom.

### Changed

- Lowered `UPGRADE_HEADROOM` 1.6 → 1.1 and `TILE_ACTIVATE_HEADROOM`
  1.25 → 1.1, so Tessera swaps to the sharper raster (and activates tiles)
  as soon as the current source would be upscaled ~10%, instead of tolerating
  up to 60% upscaling first. The image now sharpens promptly on zoom-in
  rather than lingering soft. Downgrade hysteresis (0.85) is unchanged.

## 0.3.0 — 2026-06-14

**Breaking change**: rewritten for Fresco's own viewer engine. Fresco 0.5
dropped OpenSeadragon for a CSS-transform engine, so Tessera 0.2's
integration (a DZI source provider + OSD `viewport.getZoom()` /
`swapSourcePreservingBounds` against the OSD instance) no longer worked.
Tessera 0.3 is a Fresco **peer layer**, the same model as Etcher: it gets
the Fresco handle via `window.Fresco.onReady/2` and reads the live
transform.

### Changed

- **Fresco constraint** widened to `~> 0.5.9 or ~> 0.6.0 or ~> 0.7.0`
  (was `~> 0.1`).
- **`<Tessera.layer>`** gains an optional `dzi_url` attribute. `sources`
  is unchanged (ordered low → high `%{url, width}` raster ladder); the
  hidden hook host now also carries `data-dzi-url`.
- **Progressive resolution swap** now reads zoom from the Fresco handle
  (`getTransform().s × getCanvasSize().width`) instead of OSD's
  `viewport.getZoom()/getHomeZoom()`, and swaps via the handle's
  `swapSourcePreservingBounds` (falling back to `setImageSrc`).

### Added

- **Debug HUD.** A `debug` attr on `<Tessera.layer>` (or
  `localStorage.tesseraDebug = "1"` at runtime) overlays a small panel
  reporting the active raster source, displayed width / zoom, DZI manifest
  info, current pyramid level, and live tile counts (loaded / shown /
  loading) — so you can confirm resolution swaps and tile streaming are
  actually happening.
- **DZI tile streaming.** When `dzi_url` is set and the user zooms past the
  sharpest raster source, Tessera lazily fetches the `.dzi` manifest and
  streams the visible tiles at the matching pyramid level. The tile overlay
  is parented **inside Fresco's stage** and positioned in stage coordinates,
  so the tiles ride the same GPU transform as the base image and stay glued
  to it during pan/zoom (no focal-point drift). Tiles only activate when the
  DZI is genuinely higher-resolution than the top raster — otherwise they'd
  add no detail. Off-screen tiles and the manifest are fetched lazily; the
  overlay clears when the user zooms back below the threshold.

### Fixed

- **Tile generation now respects EXIF orientation** (`-auto-orient` before
  cropping), so tiles from a rotated source line up with the displayed image
  instead of being cut from the raw, mis-oriented pixels.

### Unchanged

- Server-side DZI generation API (`generate/3`, `generate_manifest/3`,
  `generate_tile/4`) and the `Tessera.Storage` behaviour.

## 0.2.1 — 2026-05-12

Patch release — package metadata polish only, no code or behavior
changes.

### Changed

- `mix docs` extras now include `LICENSE` and `CHANGELOG.md`, so the
  README's `[LICENSE](LICENSE)` reference resolves on HexDocs and the
  CHANGELOG gets a proper standalone page in the published docs.

## 0.2.0 — 2026-05-12

**Breaking change**: Tessera no longer hosts its own image viewer. It's
now a layer that composes onto [Fresco](https://hex.pm/packages/fresco).
The Fresco viewer owns the OpenSeadragon instance, the Heroicons nav
overlay, animations, and viewport clamping. Tessera focuses on what
makes Tessera distinctive: the DZI source provider and the multi-layer
progressive-zoom logic.

### What changed

- **Removed**: `<Tessera.viewer src=...>` LiveView component.
- **Added**: `<Tessera.layer fresco_id sources>` — attaches Tessera's
  behavior to a named Fresco viewer.
- **Removed (moved to Fresco)**: the OSD lazy-loader, the Heroicons nav
  overlay (`fresco-nav` now), the animation tuning constants
  (`animationTime: 0.3` / `springStiffness: 10` defaults), the viewport
  clamp (`visibilityRatio: 1.0` / `constrainDuringPan: true`), the
  `swapSourcePreservingBounds` helper. All available via Fresco's
  default viewer settings + viewer-handle API.
- **Added (client side)**: Tessera now registers a DZI source provider
  with Fresco at load time, so any URL ending in `.dzi` is automatically
  treated as a tile pyramid.
- **Unchanged**: `Tessera.generate/3`, `Tessera.generate_manifest/3`,
  `Tessera.generate_tile/4`, the `Tessera.Storage` behaviour + the
  default `Tessera.Storage.Local` adapter — the server-side generator
  API is identical to 0.1. Migration from 0.1 only affects the template.

### Required dependency change

- Add `{:fresco, "~> 0.1"}` alongside `{:tessera, "~> 0.2"}` in your
  `mix.exs`.
- In `app.js`, import `fresco.js` **before** `tessera.js`. Spread both
  hook namespaces into your LiveSocket hooks:
  `{ ...window.FrescoHooks, ...window.TesseraHooks, ...colocatedHooks }`.

### Migration from 0.1

```diff
- <Tessera.viewer
-   id="photo"
-   src={~p"/uploads/photo-medium.jpg"}
-   class="w-full h-[80vh] rounded"
- />
+ <Fresco.viewer
+   id="photo"
+   src={~p"/uploads/photo-medium.jpg"}
+   class="w-full h-[80vh] rounded"
+ />
+
+ <Tessera.layer
+   fresco_id="photo"
+   sources={[
+     %{url: ~p"/uploads/photo-medium.jpg", width: 1024},
+     %{url: ~p"/dzi/photo.dzi"}
+   ]}
+ />
```

The `sources` list shape is unchanged from 0.1; it moves from a
`<Tessera.viewer sources=...>` attr to a `<Tessera.layer sources=...>` attr.

## 0.1.0 — 2026-05-11

Initial release. OpenSeadragon-backed deep zoom for Phoenix apps —
generate DZI tile pyramids from images and render them with a LiveView
component.

### Server-side

- `Tessera.generate/3` — eager full-pyramid DZI generator. Shells out
  to ImageMagick (`magick convert -define dzi:tile-size=... input output.dzi`)
  and writes the manifest plus the entire tile tree to a caller-supplied
  output directory.
- `Tessera.generate_manifest/3` + `Tessera.generate_tile/4` — lazy
  on-demand primitives. The manifest is just XML derived from the
  image's intrinsic width/height; individual tiles are cropped + resized
  per-request, so the pyramid grows organically as users zoom into the
  regions that actually matter.
- `Tessera.Storage` behaviour with a default `Tessera.Storage.Local`
  implementation. Consumers can plug in any backend (S3, multi-bucket,
  CDN) by passing `storage: MyAdapter, storage_opts: [...]` through to
  the generators.

### Client-side

- `<Tessera.viewer sources={...}>` — Phoenix LiveView function
  component. Accepts an ordered low → high quality `sources` list. Each
  entry carries an intrinsic pixel `width` (omit for `.dzi` sources);
  the JS hook computes thresholds dynamically and swaps between layers
  as the user zooms in or out. Downgrade has 15% hysteresis so the
  source can't flicker around a boundary.
- `priv/static/tessera.js` — companion JS hook (`TesseraViewer`) that
  lazy-loads OpenSeadragon from jsDelivr on first mount.
- Self-injected Heroicons navigation overlay (zoom-in / zoom-out / reset
  / fullscreen) — replaces OSD's default PNG-sprite controls so the
  viewer doesn't need a CDN `prefixUrl`.
- Snappy animation tuning (`animationTime: 0.3`, `springStiffness: 10`)
  so pan/zoom track input directly instead of drifting into place.
- `visibilityRatio: 1.0` + `constrainDuringPan: true` so the image
  stays clamped to the viewer rectangle — no off-screen drift.
- Source swaps preserve the user's viewport rectangle (`fitBounds(_, true)`
  after the new source's `open` event) — the image just gets sharper or
  softer; no jump back to home.

### Requirements

- ImageMagick (`magick` binary) on the host `PATH` (used by `generate*`).
- `phoenix_live_view ~> 1.1`, `phoenix_html ~> 4.0`, `jason ~> 1.4`.
