#!/usr/bin/env bash
# Build a p2 update site (repository) from the Oricode plugin jar.
#
# Usage:  ECLIPSE_HOME=<eclipse dir> p2/build-p2.sh <plugin-jar> <out-dir>
#
# The jar must be com.oricode.eclipse.ai_<version>.jar. The result in <out-dir> is a
# complete p2 repository (content.jar, artifacts.jar, features/, plugins/) plus an
# index.html. Only the latest version is published; Eclipse upgrades from it.
# Optional: P2_CONFIG_DIR=<writable dir> to run Eclipse with a throwaway configuration.
set -euo pipefail

JAR="${1:?plugin jar path}"
OUT="${2:?output dir}"
: "${ECLIPSE_HOME:?set ECLIPSE_HOME to an Eclipse install that includes the p2 publisher}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

LAUNCHER="$(ls "$ECLIPSE_HOME"/plugins/org.eclipse.equinox.launcher_*.jar | head -1)"
VERSION="$(unzip -p "$JAR" META-INF/MANIFEST.MF | tr -d '\r' | sed -n 's/^Bundle-Version: *//p' | head -1)"
[[ -n "$VERSION" ]] || { echo "no Bundle-Version in $JAR" >&2; exit 2; }
echo "[p2] plugin version $VERSION"

# --- layout the publisher input: features/ + plugins/ ---
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/plugins" "$WORK/features/feat"
cp "$JAR" "$WORK/plugins/com.oricode.eclipse.ai_${VERSION}.jar"
sed "s/@VERSION@/${VERSION}/g" "$HERE/feature.xml.in" > "$WORK/features/feat/feature.xml"
(cd "$WORK/features/feat" && jar cf "../com.oricode.eclipse.ai.feature_${VERSION}.jar" feature.xml)
rm -rf "$WORK/features/feat"

rm -rf "$OUT"; mkdir -p "$OUT"
url() { if command -v cygpath >/dev/null 2>&1; then echo "file:/$(cygpath -m "$1")"; else echo "file:$(cd "$1" && pwd)"; fi; }
OUT_URL="$(url "$OUT")"
CAT_URL="$(url "$HERE")/category.xml"
ARGS=(-nosplash -consoleLog)
if [[ -n "${P2_CONFIG_DIR:-}" ]]; then
  # A throwaway configuration seeded from the install's own, so the install itself stays untouched.
  mkdir -p "$P2_CONFIG_DIR"
  if [[ ! -f "$P2_CONFIG_DIR/config.ini" ]]; then cp -r "$ECLIPSE_HOME/configuration/." "$P2_CONFIG_DIR/"; fi
  ARGS+=(-configuration "$P2_CONFIG_DIR" -data "$P2_CONFIG_DIR/ws")
fi
ecl() { java -jar "$LAUNCHER" "${ARGS[@]}" "$@"; }

echo "[p2] publishing feature + bundle..."
ecl -application org.eclipse.equinox.p2.publisher.FeaturesAndBundlesPublisher \
    -metadataRepository "$OUT_URL" -artifactRepository "$OUT_URL" \
    -source "$WORK" -compress -publishArtifacts

echo "[p2] publishing category..."
ecl -application org.eclipse.equinox.p2.publisher.CategoryPublisher \
    -metadataRepository "$OUT_URL" -categoryDefinition "$CAT_URL"

cat > "$OUT/index.html" <<HTML
<!doctype html><meta charset="utf-8"><title>Oricode AI update site</title>
<h1>Oricode AI update site</h1>
<p>Version ${VERSION}. In Eclipse: <b>Help &rarr; Install New Software &rarr; Add</b>, and paste this page's address.</p>
<p><a href="https://oricode.ai">oricode.ai</a></p>
HTML
echo "[p2] done: $OUT (version $VERSION)"
