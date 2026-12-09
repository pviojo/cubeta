#!/bin/sh
# Builds target/Cubeta.app for this Mac.
# shortcut: links to Homebrew's GTK, bundle the dylibs before giving it to others.
set -eu
cd "$(dirname "$0")/.."

cargo build --release

app=target/Cubeta.app
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp target/release/cubeta "$app/Contents/MacOS/"
sips -s format icns data/icons/hicolor/512x512/apps/io.github.juancri.Cubeta.png \
    --out "$app/Contents/Resources/cubeta.icns" >/dev/null

cat >"$app/Contents/Info.plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key><string>Cubeta</string>
    <key>CFBundleIdentifier</key><string>io.github.juancri.Cubeta</string>
    <key>CFBundleExecutable</key><string>cubeta</string>
    <key>CFBundleIconFile</key><string>cubeta</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
EOF

echo "Built $app"
