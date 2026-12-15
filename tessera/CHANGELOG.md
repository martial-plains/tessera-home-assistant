# Changelog

## 0.4.1

- Add Home Assistant ingress support so Tessera opens as a sidebar app (like other HA apps).
- Pass the configured setup code to Tessera on startup.

## 0.4.0

- The add-on now uses the host network. Speakers and TVs found by DLNA or Chromecast are discovered on your
  home network, and they can reach Tessera at the Home Assistant machine's own address, so
  "Tessera address for speakers" is no longer needed.
- New in Tessera: DLNA and Chromecast speakers, speaker groups, sound analysis add-ons, Apple Music,
  ListenBrainz picks, more metadata sources, add-ons, and the Hue lights, Subsonic scrobbler and MCP server plugins.
- Python 3 is included so add-ons written in Python can run.

## 0.3.0

- First release as its own add-on repository. The add-on is now called `tessera` (it was `crate`),
  so it starts with an empty library. See DOCS.md to move an existing one.
