#!/bin/sh
# Package the JetBrains theme plugin into an installable zip.
#
# A theme plugin is pure resources, so this needs only `jar` (any JDK) 
# Run scripts/extras.lua first to refresh the generated themes.
#
#   nvim -l scripts/extras.lua && ./scripts/build-jetbrains-plugin.sh
#
# Output: extras/jetbrains/build/lectio-<version>.zip
set -eu

cd "$(dirname "$0")/.."

NAME=Lectio
VERSION=$(sed -n 's/.*<version>\(.*\)<\/version>.*/\1/p' \
  extras/jetbrains/plugin/src/main/resources/META-INF/plugin.xml)
RES=extras/jetbrains/plugin/src/main/resources
BUILD=extras/jetbrains/build
STAGE="$BUILD/$NAME/lib"

[ -f "$RES/themes/lectio-dark.theme.json" ] || {
  echo "themes missing — run: nvim -l scripts/extras.lua" >&2
  exit 1
}

rm -rf "$BUILD"
mkdir -p "$STAGE"

# A plugin distribution is <Name>/lib/<name>.jar; the jar holds the resources.
jar --create --file "$STAGE/lectio-theme-$VERSION.jar" -C "$RES" .

# ...and the distro itself is a zip of that directory.
(cd "$BUILD" && zip -qr "lectio-$VERSION.zip" "$NAME")
rm -rf "${BUILD:?}/${NAME:?}"

echo "built $BUILD/lectio-$VERSION.zip"
