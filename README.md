# aypo-pausemenu

Minimal standalone pause menu for FiveM that replaces the default ESC overlay with a clean dark UI, server branding, live player count, and direct access to native GTA V settings, keybinds, and the map.

## Features

- Clean split layout: navigation sidebar on the left, server logo on the right
- Direct access to native GTA V **Map** and **Settings & Keybinds** menus
- Live server ID and online player count (`sv_maxclients` aware)
- Optional background blur toggle
- Discord link button (`openUrl` native) and clean server-side disconnect
- Standalone — no framework dependencies

## Installation

1. Copy `aypo-pausemenu` into your server `resources/` directory.
2. Place your server logo at `html/logo.png`.
3. Add `ensure aypo-pausemenu` to `server.cfg`.
4. Adjust server name, subtitle, and Discord URL in `config.lua`.

## Configuration

| Option | Default | Description |
| --- | --- | --- |
| `PauseCfg.ServerName` | `'Nexus Roleplay'` | Heading displayed in the sidebar |
| `PauseCfg.Subtitle` | `'FiveM Roleplay Server'` | Small text below the heading |
| `PauseCfg.DiscordUrl` | `'https://discord.gg/...'` | Invite link for the Discord button (leave empty to hide) |
| `PauseCfg.BlurScreen` | `true` | Apply screen blur while the menu is open |
| `PauseCfg.DisconnectText` | `'Left the server via pause menu.'` | Kick/drop reason shown on disconnect |

## Notes

- Pressing `ESC` opens the custom menu instead of the default GTA pause screen.
- Selecting **Settings & Keybinds** or **Map** hands control straight back to GTA's native frontend menu so all graphics, audio, and keybind options work normally.

## Commissions

Custom FiveM resources or UI work: [Discord](https://discord.gg/Nq8rnBzWU4)
