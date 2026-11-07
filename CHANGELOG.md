# Changelog

All notable changes to Pigeon No Health Regen are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html):

- **Major** versions can need changes to your configuration or other resources. Read the **Upgrade notes**.
- **Minor** versions add features without breaking existing setups.
- **Patch** versions fix bugs only.

## [Unreleased]

## [1.0.0] - 2026-11-07

First release.

### Highlights

- No healing by itself
- Or slower or faster healing
- Choose how far it heals

### Added

- GTA's own healing turned off for every player with `Config.RegenSpeed = 0.0`, or set to any speed.
- `Config.RegenUpTo` to choose how far it heals, from none to full health.
- Applied again on respawn and every `Config.ReapplySeconds`, and GTA's healing put back when the resource stops.
- Update checker from the Pigeon Studios version registry.

[Unreleased]: https://github.com/pigeon-studios-uk/pigeon-no-health-regen/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/pigeon-studios-uk/pigeon-no-health-regen/releases/tag/v1.0.0
