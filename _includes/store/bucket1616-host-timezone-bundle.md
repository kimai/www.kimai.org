HostTimezoneBundle adds a per-user **Follow Browser Timezone** toggle to both the **Profile** and **Settings** tabs in Kimai. When enabled, Kimai automatically detects the user's current timezone from their web browser (`Intl.DateTimeFormat`) and updates their profile whenever they travel or switch timezones—without requiring container restarts or custom host volume mounts.

## Features
- **Per-User Opt-In:** Enable it only for accounts that travel while leaving other team members on fixed timezones.
- **Synced UI Controls:** Available directly beneath the **Timezone** dropdown on both **Profile → Edit → Profile** and **Profile → Edit → Settings**.
- **Automatic Alias Resolution:** Resolves legacy timezone aliases (e.g., `US/Hawaii`, `US/Eastern`) into canonical IANA identifiers (`Pacific/Honolulu`, `America/New_York`).
- **Docker-Friendly:** Works out of the box inside `var/plugins/` with zero extra Docker volume mounts or host scripts.
