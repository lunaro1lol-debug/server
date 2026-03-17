#!/usr/bin/env bash
set -euo pipefail

# Make sure Java is installed (required to run the Fabric server).
if ! command -v java >/dev/null 2>&1; then
  echo "⚠️  java not found. Install Java 17+ and re-run ./setup.sh"
  exit 1
fi

# Fabric server installer + mod downloader for Lifesteal + Simple Voice Chat
# Edit these values to use a different Minecraft/Fabric/mod version.
MC_VERSION="1.21.11"
FABRIC_LOADER_VERSION="0.18.4"
# Fabric API uses %2B in the artifact name for "+" in the version string.
FABRIC_API_VERSION="0.141.3%2B1.21.11"
LIFESTEAL_VERSION="2.0.0"              # LifeSteal 2.0.0 supports MC 1.18+ (including 1.21.11)
VOICE_CHAT_VERSION="2.6.12+26.1-pre-2" # Simple Voice Chat (Fabric) for MC 1.21.11

# URLs (may change over time; if a download fails, update URLs to the latest release)
FABRIC_INSTALLER_URL="https://maven.fabricmc.net/net/fabricmc/fabric-installer/1.1.1/fabric-installer-1.1.1.jar"
FABRIC_API_URL="https://maven.fabricmc.net/net/fabricmc/fabric-api/${FABRIC_API_VERSION}/fabric-api-${FABRIC_API_VERSION}.jar"

# LifeSteal (Modrinth)
LIFESTEAL_URL="https://cdn.modrinth.com/data/zIiSSvfo/versions/v2.0.0/lifesteal-2.0.0.jar"

# Simple Voice Chat (Modrinth for Fabric 1.21.11)
VOICE_CHAT_URL="https://cdn.modrinth.com/data/9eGKb6K1/versions/219ONJ07/voicechat-fabric-2.6.12%2B26.1-pre-2.jar"

# Use a browser-style User-Agent so requests to Maven/Cloudflare don't get blocked.
CURL_CMD="curl -fSL -A 'Mozilla/5.0 (X11; Linux x86_64)'"

# You can replace the above mod URLs with the actual file URLs from the project pages (e.g., Modrinth or CurseForge).
# If you need help finding the correct URL, open the project's page and copy the "Download" link.

SERVER_DIR="${PWD}"
MODS_DIR="${SERVER_DIR}/mods"

mkdir -p "${MODS_DIR}"

# 1) Download Fabric server installer
echo "Downloading Fabric installer..."
if [ ! -f "fabric-installer.jar" ]; then
  ${CURL_CMD} -o fabric-installer.jar "${FABRIC_INSTALLER_URL}"
fi

# 2) Run Fabric installer to generate server files
if [ ! -f "fabric-server-launch.jar" ]; then
  echo "Running Fabric installer (Minecraft ${MC_VERSION}, loader ${FABRIC_LOADER_VERSION})..."
  java -jar fabric-installer.jar server \
    -mcversion "${MC_VERSION}" \
    -loader "${FABRIC_LOADER_VERSION}" \
    -downloadMinecraft
fi

# 3) Download Fabric API
echo "Downloading Fabric API..."
# The Maven coordinate uses %2B for '+'; save the JAR with a human-friendly '+' in the filename.
FABRIC_API_FILENAME="fabric-api-${FABRIC_API_VERSION//%2B/+}.jar"
${CURL_CMD} -o "${MODS_DIR}/${FABRIC_API_FILENAME}" "${FABRIC_API_URL}"

# 4) Download Lifesteal (update URL to match the actual download link if needed)
if [[ "${LIFESTEAL_URL}" == *"####"* ]]; then
  echo "⚠️  Lifesteal URL is placeholder. Update LIFESTEAL_URL in setup.sh with the real CurseForge download link."
else
  echo "Downloading Lifesteal..."
  ${CURL_CMD} -o "${MODS_DIR}/lifesteal-${LIFESTEAL_VERSION}.jar" "${LIFESTEAL_URL}"
fi

# 5) Download Simple Voice Chat (update URL if placeholder)
if [[ "${VOICE_CHAT_URL}" == *"####"* ]]; then
  echo "⚠️  Simple Voice Chat URL is placeholder. Update VOICE_CHAT_URL in setup.sh with the real CurseForge download link."
else
  echo "Downloading Simple Voice Chat..."
  ${CURL_CMD} -o "${MODS_DIR}/simple-voice-chat-${VOICE_CHAT_VERSION}.jar" "${VOICE_CHAT_URL}"
fi

# 6) Accept EULA
cat > eula.txt <<'EOF'
eula=true
EOF

# 7) Make sure start script is executable
chmod +x ./start.sh

echo "\n✅ Setup complete. Run ./start.sh to launch the server."
