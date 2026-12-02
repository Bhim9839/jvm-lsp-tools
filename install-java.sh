#!/bin/sh
set -e

echo "=== Intellix Java 21 & JDTLS Language Server Installer ==="

# 1. Install Java 21 JDK & Build Tools
if command -v apt-get >/dev/null 2>&1; then
    echo "Updating apt package list..."
    apt-get update && apt-get upgrade -y
    apt-get install -y openjdk-21-jdk openjdk-21-jre maven gradle curl tar unzip
elif command -v apk >/dev/null 2>&1; then
    echo "Updating apk package list..."
    apk update && apk upgrade
    apk add --no-cache openjdk21 maven gradle curl tar unzip 2>/dev/null || apk add --no-cache openjdk17 maven gradle curl tar unzip
elif command -v pkg >/dev/null 2>&1; then
    echo "Updating pkg..."
    pkg update && pkg upgrade -y
    pkg install -y openjdk-21 maven gradle curl tar unzip
fi

# 2. Download & Configure Eclipse JDTLS
JDTLS_DIR="/usr/local/share/jdtls"
mkdir -p "$JDTLS_DIR"

echo "Downloading latest Eclipse JDTLS snapshot..."
curl -fsSL "https://download.eclipse.org/jdtls/snapshots/jdtls-latest.tar.gz" | tar -xz -C "$JDTLS_DIR"

# 3. Create /usr/local/bin/jdtls Wrapper Script
cat << 'JDTLS_EOF' > /usr/local/bin/jdtls
#!/bin/sh
if [ -d "/usr/lib/jvm/java-21-openjdk" ]; then
    JAVA_HOME="/usr/lib/jvm/java-21-openjdk"
elif [ -d "/usr/lib/jvm/java-21-openjdk-amd64" ]; then
    JAVA_HOME="/usr/lib/jvm/java-21-openjdk-amd64"
elif [ -d "/usr/lib/jvm/java-21-openjdk-arm64" ]; then
    JAVA_HOME="/usr/lib/jvm/java-21-openjdk-arm64"
elif [ -d "/usr/lib/jvm/default-jvm" ]; then
    JAVA_HOME="/usr/lib/jvm/default-jvm"
fi
JAVA_HOME=${JAVA_HOME:-/usr/lib/jvm/default-jvm}
JDTLS_HOME=/usr/local/share/jdtls
LAUNCHER=$(ls $JDTLS_HOME/plugins/org.eclipse.equinox.launcher_*.jar 2>/dev/null | head -n1)
exec "$JAVA_HOME/bin/java" -Declipse.application=org.eclipse.jdt.ls.core.id1 -Ddosgi.requiredJavaVersion=17 -XX:+UseParallelGC -Xmx1G -jar "$LAUNCHER" -configuration "$JDTLS_HOME/config_linux" -data "$HOME/.cache/jdtls-workspace" "$@"
JDTLS_EOF

chmod +x /usr/local/bin/jdtls

echo "=== Java 21 & JDTLS Language Server installed successfully! ==="
java -version
