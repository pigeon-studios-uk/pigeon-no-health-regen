<div align="center">
  <img src=".github/banner.png" alt="Pigeon No Health Regen" width="100%" />

  <h1>Pigeon No Health Regen</h1>

  <p><strong>Stops GTA healing hurt players by itself, or slows it down and sets how far it heals.</strong></p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-no-health-regen/releases/latest"><img src="https://img.shields.io/github/v/release/pigeon-studios-uk/pigeon-no-health-regen?label=release&color=2ea043" alt="Latest release" /></a>
    <a href="LICENSE.md"><img src="https://img.shields.io/badge/licence-Pigeon%20Studios%20Free-6f42c1" alt="Licence: Pigeon Studios Free Licence" /></a>
    <a href="https://discord.gg/2NFVWEUmDF"><img src="https://img.shields.io/badge/support-Discord-5865F2?logo=discord&logoColor=white" alt="Discord support" /></a>
    <img src="https://img.shields.io/badge/FiveM-resource-F40552" alt="FiveM resource" />
  </p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-no-health-regen/releases/latest"><strong>Download</strong></a> ·
    <a href="https://pigeonstudios.co.uk/free/pigeon-no-health-regen/">Website</a> ·
    <a href="#installation">Install</a> ·
    <a href="#configuration">Configure</a> ·
    <a href="CHANGELOG.md">Changelog</a> ·
    <a href="https://discord.gg/2NFVWEUmDF">Support</a>
  </p>
</div>

---

## Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Updating](#updating)
- [Configuration](#configuration)
- [How it works](#how-it-works)
- [Update checker](#update-checker)
- [Performance](#performance)
- [Security](#security)
- [Troubleshooting](#troubleshooting)
- [FAQ](#faq)
- [Support](#support)
- [Contributing](#contributing)
- [Licence](#licence)
- [Credits](#credits)

## Overview

Pigeon No Health Regen is a free resource by [Pigeon Studios](https://pigeonstudios.co.uk) that turns off GTA's healing. In GTA, a hurt player slowly heals by themselves, up to half their health, just by standing still. On roleplay servers, where injuries are meant to be treated by EMS, with medkits or at a hospital, it means players can shrug off a gunshot by waiting behind a wall.

With this resource, players stay hurt until they're treated. Or, if you want some healing, you choose how fast and how far.

## Features

- **No healing by itself.** Players stay hurt until EMS, a medkit or your hospital resource heals them.
- **Or your own speed.** Half GTA's speed, twice as fast, or anything between.
- **Choose how far.** Heal up to a quarter, half or all of a player's health.
- **Survives respawns and model changes.** GTA resets the healing speed when a character changes, so it's applied again straight away.
- **Undoes itself.** Stopping the resource puts GTA's healing back.
- **Standalone.** No framework or other resources needed.

## Requirements

| Requirement | Version | Notes |
|---|---|---|
| FXServer | A [recommended artifact](https://runtime.fivem.net/artifacts/) | |

**Frameworks:** none needed. It works the same on standalone servers, ESX Legacy, QBCore, Qbox and ox_core.

## Installation

1. **Download** `pigeon-no-health-regen.zip` from the [latest release](https://github.com/pigeon-studios-uk/pigeon-no-health-regen/releases/latest). Don't use the green **Code** button; release zips are the tested builds.
2. **Extract** it into your server's `resources` folder. The folder must be called `pigeon-no-health-regen`.
3. **Start it** by adding this to `server.cfg`:

   ```cfg
   ensure pigeon-no-health-regen
   ```

4. **Configure** it in `configuration/config.lua` if you want to change anything. The defaults work as they are.
5. **Restart** your server. The console shows one line from the update checker:

   ```text
   [Pigeon Studios] Pigeon No Health Regen v1.0.0 is up to date.
   ```

## Updating

1. Read the [changelog](CHANGELOG.md) for every version between yours and the latest, especially any **Upgrade notes**.
2. Back up your `configuration/` folder.
3. Replace the `pigeon-no-health-regen` folder with the new release.
4. Copy your changed settings into the new `configuration/config.lua`. Don't copy the old file over the new one; new versions can add settings.
5. Restart the resource.

## Configuration

All settings are in `configuration/config.lua`, each explained by a comment next to it.

| Setting | Default | What it does |
|---|---|---|
| `Config.RegenSpeed` | `0.0` | How fast GTA heals players: `0.0` off, `0.5` half speed, `1.0` GTA's normal, `2.0` twice as fast |
| `Config.RegenUpTo` | `0.5` | How far it heals, as a share of full health: `0.5` (GTA's normal) is half, `1.0` all the way |
| `Config.ReapplySeconds` | `1.0` | How often the settings are applied again |

## How it works

GTA's healing is controlled by two per-player settings: how fast it heals (`SetPlayerHealthRechargeMultiplier`), and how far, as a share of full health (`SetPlayerHealthRechargeLimit`). The resource sets both for each player from the config. A speed of `0.0` turns healing off.

GTA resets the speed when the player's character changes, such as on respawn or a model change, so both settings are applied again straight away on respawn and every `Config.ReapplySeconds`. When the resource stops, GTA's own speed and limit are put back.

## Update checker

When it starts, Pigeon No Health Regen checks our public [version registry](https://github.com/pigeon-studios-uk/pigeon-versions) once and prints one line in the server console saying whether it's up to date. If there's an update, it shows what's new and where to get it. The check is a single request to GitHub and sends nothing about your server or players.

Control it for every Pigeon Studios resource at once in `server.cfg`:

```cfg
set pigeon_update_check "on"      # default: one line per resource
set pigeon_update_check "quiet"   # only when there's an update or a problem
set pigeon_update_check "off"     # never check
```

## Performance

It sets two settings once a second and does nothing else. Nothing runs every frame, and nothing runs on the server apart from the update check at start-up.

## Security

- It runs only in each player's own game and only changes that player's own healing.
- It has no commands, exports or network events, so there is nothing other players, other resources or the server can send it.
- The only network request is the update check at start-up, from the server to GitHub. It sends nothing about your server or players.
- Like every rule that runs in the player's game, a player with a modified game could get around it. It's a gameplay rule, not an anti-cheat; pair it with your anti-cheat if that matters on your server.

Found a problem? Please don't open a public issue. Use the **Report a vulnerability** button in this repository's **Security** tab, or follow our [Security Policy](https://github.com/pigeon-studios-uk/.github/blob/main/SECURITY.md).

## Troubleshooting

**Players still heal by themselves.**
Check the resource is started and there are no errors in the F8 console. Some framework, hunger or status resources heal players themselves; this resource only changes GTA's own healing.

**Medkits and EMS don't heal any more.**
They should: this only changes GTA's healing by itself. Healing from other resources sets health directly and isn't affected.

**The console says "isn't in the version registry" or "couldn't check for updates".**
Your server couldn't reach GitHub, or the check is blocked by a firewall. The resource works normally either way. Turn the check off with `set pigeon_update_check "off"`.

## FAQ

**Is it really free?**
Yes. Use it on as many servers as you like, including ones that take donations. You just can't reupload, resell or bundle it. See [Licence](#licence).

**Does it affect armour?**
No. Armour never refills by itself in GTA.

**Does it affect NPCs?**
No. Only players are changed.

**Can healing go past half health?**
Yes: set `Config.RegenUpTo = 1.0` with a speed above `0.0`.

## Support

Read [Troubleshooting](#troubleshooting) first, then ask in the support channels of our [Discord](https://discord.gg/2NFVWEUmDF). Please include your Pigeon No Health Regen version, FXServer artifact and any errors from the console. See [Getting help](https://github.com/pigeon-studios-uk/.github/blob/main/SUPPORT.md).

Found a bug? Open a [bug report](https://github.com/pigeon-studios-uk/pigeon-no-health-regen/issues/new/choose).

## Contributing

Fixes, improvements and translations are welcome. Please read the [contributing guide](https://github.com/pigeon-studios-uk/.github/blob/main/CONTRIBUTING.md) first, and open a feature request before working on anything big.

## Licence

Pigeon No Health Regen is free to use under the **[Pigeon Studios Free Licence](LICENSE.md)**.

- ✅ Use it on any number of servers, including monetised ones
- ✅ Change it for your own servers
- ✅ Show it in videos and streams
- ❌ Don't reupload, share or mirror the files; link to this repository instead
- ❌ Don't sell it, bundle it in packs, or put it behind escrow
- ❌ Don't remove the credits

This summary isn't the licence; [LICENSE.md](LICENSE.md) is. Third-party notices are in [NOTICE.md](NOTICE.md).

## Credits

Made by [Pigeon Studios](https://pigeonstudios.co.uk).

<sub>Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive or Cfx.re.</sub>
