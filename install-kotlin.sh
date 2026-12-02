#!/bin/sh
set -e

echo "=== Intellix Kotlin & Kotlin Language Server Installer ==="

# 1. Install Kotlin & Java 21 JDK
if command -v apt-get >/dev/null 2>&1; then
    apt-get update && apt-get install -y kotlin openjdk-21-jdk curl unzip
elif command -v apk >/dev/null 2>&1; then
    apk update && apk add --no-cache kotlin openjdk21 curl unzip
elif command -v pkg >/dev/null 2>&1; then
    pkg update && pkg install -y kotlin openjdk-21 curl unzip
fi

# 2. Download & Extract Kotlin Language Server
KLS_DIR="/usr/local/share/kotlin-language-server"
mkdir -p /tmp/kls "$KLS_DIR"

echo "Downloading latest Kotlin Language Server..."
curl -fsSL "https://github.com/fwcd/kotlin-language-server/releases/latest/download/server.zip" -o /tmp/kls/server.zip
unzip -o /tmp/kls/server.zip -d "$KLS_DIR"
rm -rf /tmp/kls

# 3. Create Symlink /usr/local/bin/kotlin-language-server
mkdir -p /usr/local/bin
ln -sf "$KLS_DIR/bin/kotlin-language-server" /usr/local/bin/kotlin-language-server
chmod +x "$KLS_DIR/bin/kotlin-language-server" /usr/local/bin/kotlin-language-server 2>/dev/null || true

echo "=== Kotlin Language Server installed successfully! ==="
kotlin -version
