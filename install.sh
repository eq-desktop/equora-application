#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [[ ! -f "$SCRIPT_DIR/meta.eqa" ]]; then
  echo "meta.eqa not found"
  exit 1
fi

source "$SCRIPT_DIR/meta.eqa"

echo "Installing $APP_DISPLAY_NAME..."

# Require root
if [[ $EUID -ne 0 ]]; then
  echo "Run as root (use sudo)"
  exit 1
fi

# Create app directory
mkdir -p "$APP_DIR"

echo "Copying files..."
# Copy QML files
cp -r $SRC_DIR "$APP_DIR/"

echo "Creating binary..."
cat > "$BIN_PATH" <<EOF
#!/usr/bin/env bash
exec "$LAUNCH_TOOL" "$APP_DIR/$SRC_DIR/$QML_ENTRY" \\
  || exec "$FALLBACK_LAUNCH_TOOL" "$APP_DIR/$SRC_DIR/$QML_ENTRY" \\
  || {
    echo "Failed to launch $APP_DISPLAY_NAME" >&2
    exit 1
  }
EOF

chmod +x "$BIN_PATH"

cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Type=Application
Categories=Utility;
Terminal=false

Version=$APP_VERSION
Name=$APP_DISPLAY_NAME
GenericName=$APP_GENERIC_NAME
Comment=$APP_DESCRIPTION

Exec=$APP_NAME %U
TryExec=$BIN_PATH

Icon=$APP_DIR/$SRC_DIR/$ICON_PATH
Keywords=$APP_KEYWORDS;
EOF

echo "Installed successfully."
