#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$HOME/.local/share/cosmic-setup-build"

echo "Setting up COSMIC applets build environment..."

# Create work directory
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

# Clone cosmic-applets if not already cloned
if [ ! -d "cosmic-applets" ]; then
    echo "Cloning cosmic-applets..."
    git clone https://github.com/pop-os/cosmic-applets.git
else
    echo "cosmic-applets already cloned, updating..."
    cd cosmic-applets
    git fetch origin
    git reset --hard origin/master
    cd ..
fi

# Clone cosmic-ext-applet-netspeed if not already cloned
if [ ! -d "cosmic-ext-applet-netspeed" ]; then
    echo "Cloning cosmic-ext-applet-netspeed..."
    git clone https://github.com/khanra17/cosmic-ext-applet-netspeed.git
else
    echo "cosmic-ext-applet-netspeed already cloned, updating..."
    cd cosmic-ext-applet-netspeed
    git fetch origin
    git reset --hard origin/main
    cd ..
fi

# Apply patches to cosmic-applets
echo "Applying patches to cosmic-applets..."
cd cosmic-applets

for patch in "$SCRIPT_DIR/patches/cosmic-applets"/*.patch; do
    if [ -f "$patch" ] && [ -s "$patch" ]; then
        echo "  Applying $(basename "$patch")..."
        patch -p1 < "$patch" || {
            echo "Warning: Failed to apply $(basename "$patch"), continuing..."
        }
    fi
done

# Copy new timeUTC applet and desktop file
if [ -d "$SCRIPT_DIR/files/cosmic-applet-timeUTC" ]; then
    echo "  Copying cosmic-applet-timeUTC..."
    cp -r "$SCRIPT_DIR/files/cosmic-applet-timeUTC" .
fi

if [ -f "$SCRIPT_DIR/files/com.system76.CosmicAppletTimeUTC.desktop" ]; then
    echo "  Copying desktop file..."
    cp "$SCRIPT_DIR/files/com.system76.CosmicAppletTimeUTC.desktop" .
fi

cd ..

# Apply patches to cosmic-ext-applet-netspeed
echo "Applying patches to cosmic-ext-applet-netspeed..."
cd cosmic-ext-applet-netspeed

for patch in "$SCRIPT_DIR/patches/cosmic-ext-applet-netspeed"/*.patch; do
    if [ -f "$patch" ] && [ -s "$patch" ]; then
        echo "  Applying $(basename "$patch")..."
        patch -p1 < "$patch" || {
            echo "Warning: Failed to apply $(basename "$patch"), continuing..."
        }
    fi
done

cd ..

echo ""
echo "Setup complete! Repositories are in: $WORK_DIR"
echo "Run ./install.sh to build and install the applets."
