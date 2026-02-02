#!/bin/bash
set -e

WORK_DIR="$HOME/.local/share/cosmic-setup-build"

if [ ! -d "$WORK_DIR/cosmic-applets" ] || [ ! -d "$WORK_DIR/cosmic-ext-applet-netspeed" ]; then
    echo "Error: Build directories not found. Run ./setup.sh first."
    exit 1
fi

echo "Building and installing COSMIC applets..."

# Build and install cosmic-applets
echo "Building cosmic-applets..."
cd "$WORK_DIR/cosmic-applets"

if command -v just &> /dev/null; then
    echo "Using just to build..."
    just build-release
    echo "Installing cosmic-applets..."
    sudo just install
else
    echo "Building with cargo..."
    cargo build --release
    echo "Installing cosmic-applets..."
    # You may need to manually install the built binaries
    echo "Warning: 'just' command not found. You may need to manually install the binaries."
    echo "Binaries are in: $WORK_DIR/cosmic-applets/target/release/"
fi

# Build and install cosmic-ext-applet-netspeed
echo ""
echo "Building cosmic-ext-applet-netspeed..."
cd "$WORK_DIR/cosmic-ext-applet-netspeed"

cargo build --release

echo "Installing cosmic-ext-applet-netspeed..."
sudo install -Dm755 target/release/cosmic-ext-applet-netspeed /usr/local/bin/cosmic-ext-applet-netspeed

if [ -f "res/dev.dominiccgeh.CosmicAppletNetSpeed.desktop" ]; then
    sudo install -Dm644 res/dev.dominiccgeh.CosmicAppletNetSpeed.desktop \
        /usr/share/applications/dev.dominiccgeh.CosmicAppletNetSpeed.desktop
fi

echo ""
echo "Installation complete!"
echo "You may need to restart COSMIC panel or log out/in for changes to take effect."
echo "Run: systemctl --user restart cosmic-panel"
