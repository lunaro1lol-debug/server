#!/usr/bin/env bash
set -euo pipefail

# Start the Fabric server.
# Edit JVM args as needed (memory, garbage collection, etc.).

JAVA_OPTS=(
  -Xms1G
  -Xmx2G
  -XX:+UseG1GC
  -XX:+ParallelRefProcEnabled
  -XX:MaxGCPauseMillis=200
  -XX:+UnlockExperimentalVMOptions
  -XX:+DisableExplicitGC
  -XX:+AlwaysPreTouch
)

java "${JAVA_OPTS[@]}" -jar fabric-server-launch.jar nogui
