# Pop OS 24.04 COSMIC Applets Setup

This repository contains customizations for COSMIC desktop applets on Pop OS 24.04.

## What's Included

### cosmic-applets (from pop-os/cosmic-applets)
- **Modified files:**
  - `Cargo.toml` / `Cargo.lock` - Dependency updates
  - `cosmic-applet-battery/src/app.rs` - Battery applet customizations
  - `cosmic-applet-time/src/window.rs` - Time applet modifications

- **New additions:**
  - `cosmic-applet-timeUTC/` - New UTC time applet
  - `com.system76.CosmicAppletTimeUTC.desktop` - Desktop entry for UTC time applet

### cosmic-ext-applet-netspeed (from khanra17/cosmic-ext-applet-netspeed)
- **Modified files:**
  - `src/window.rs` - Network speed display customizations

## Prerequisites

- Pop OS 24.04 or compatible system
- Rust toolchain installed (`curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`)
- `just` command runner (optional but recommended): `cargo install just`
- Build dependencies: `sudo apt install libdbus-1-dev pkg-config`

## Installation

1. **Clone this repository:**
   ```bash
   cd ~/Desktop
   git clone <your-repo-url> claude
   cd claude
   ```

2. **Run setup script:**
   ```bash
   chmod +x setup.sh install.sh
   ./setup.sh
   ```
   This clones the upstream repositories and applies your customizations.

3. **Build and install:**
   ```bash
   ./install.sh
   ```
   This builds and installs the modified applets.

4. **Restart COSMIC panel:**
   ```bash
   systemctl --user restart cosmic-panel
   ```
   Or log out and back in.

## Updating

To update to the latest upstream versions while preserving your customizations:

```bash
./setup.sh
./install.sh
systemctl --user restart cosmic-panel
```

If patches fail to apply (due to upstream changes), you'll need to manually resolve conflicts and regenerate patches.

## Regenerating Patches

If you make new modifications:

1. Make changes in the build directory: `~/.local/share/cosmic-setup-build/`
2. Generate new patches:
   ```bash
   cd ~/.local/share/cosmic-setup-build/cosmic-applets
   git diff <file> > ~/Desktop/claude/patches/cosmic-applets/<patch-name>.patch
   ```

## Directory Structure

```
.
├── README.md                          # This file
├── setup.sh                           # Clones repos and applies patches
├── install.sh                         # Builds and installs applets
├── patches/
│   ├── cosmic-applets/
│   │   ├── 01-cargo-toml.patch
│   │   ├── 02-cargo-lock.patch
│   │   ├── 03-battery-app.patch
│   │   └── 04-time-window.patch
│   └── cosmic-ext-applet-netspeed/
│       └── 01-window.patch
└── files/
    ├── cosmic-applet-timeUTC/         # New UTC time applet
    └── com.system76.CosmicAppletTimeUTC.desktop
```

## Notes

- Build artifacts are stored in `~/.local/share/cosmic-setup-build/`
- The setup script can be run multiple times safely (it resets to upstream before applying patches)
- If `just` is not available, the install script falls back to `cargo build`

## Troubleshooting

**Patches fail to apply:**
- Upstream may have changed. Check the patch context and manually apply changes.

**Build errors:**
- Ensure all dependencies are installed: `sudo apt install build-essential libdbus-1-dev pkg-config`
- Update Rust: `rustup update`

**Applets don't appear:**
- Restart COSMIC panel: `systemctl --user restart cosmic-panel`
- Check logs: `journalctl --user -u cosmic-panel -f`
