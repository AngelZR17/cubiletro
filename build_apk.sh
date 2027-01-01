#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

BT="${ANDROID_BUILD_TOOLS:-/opt/android-sdk/build-tools/35.0.0}"
AJAR="${ANDROID_JAR:-/opt/android-sdk/platforms/android-35/android.jar}"
KS="${CUBILETRO_KEYSTORE:-cubiletro.jks}"
KS_PASS="${CUBILETRO_KS_PASS:-cubiletro123}"
KS_ALIAS="${CUBILETRO_KS_ALIAS:-cubiletro}"

VER=$(grep -oP 'versionName="\K[^"]+' AndroidManifest.xml)
VER_SLUG="${VER//./_}"
OUT_APK="Cubiletro_v${VER_SLUG}.apk"

echo "==> Injecting embedded pixel font into assets/index.html (v${VER})..."
python3 -c '
from pathlib import Path
import re, tempfile, subprocess
tpl = Path("cubiletro_v3_tpl.html").read_text(encoding="utf-8")
b64 = Path("balatro_pixel.woff2.b64").read_text(encoding="utf-8").strip()
out = tpl.replace("__BALATRO_FONT_B64__", b64)
Path("assets/index.html").write_text(out, encoding="utf-8")
m = re.search(r"<script>([\s\S]*)</script>", out)
with tempfile.NamedTemporaryFile("w", suffix=".js", delete=False) as tf:
    tf.write(m.group(1))
    js_path = tf.name
r = subprocess.run(["node", "--check", js_path], capture_output=True, text=True)
assert r.returncode == 0, r.stderr
print("JS syntax OK:", len(out), "bytes")
'

echo "==> Building ${OUT_APK}..."
rm -rf build && mkdir -p build/res build/obj build/gen build/dex

"$BT/aapt2" compile --dir res -o build/res/compiled.zip
"$BT/aapt2" link \
  -I "$AJAR" \
  --manifest AndroidManifest.xml \
  -A assets \
  --java build/gen \
  -o build/unsigned.apk \
  build/res/compiled.zip

javac --release 11 -classpath "$AJAR" -d build/obj \
  src/com/cubiletro/roguelike/MainActivity.java \
  build/gen/com/cubiletro/roguelike/R.java

"$BT/d8" --min-api 24 --lib "$AJAR" --output build/dex \
  $(find build/obj -name '*.class')

(cd build/dex && zip -q ../unsigned.apk classes.dex)
"$BT/zipalign" -f -p 4 build/unsigned.apk build/aligned.apk

if [[ -f "$KS" ]]; then
  "$BT/apksigner" sign \
    --ks "$KS" \
    --ks-key-alias "$KS_ALIAS" \
    --ks-pass "pass:${KS_PASS}" \
    --key-pass "pass:${KS_PASS}" \
    --out "$OUT_APK" \
    build/aligned.apk
  "$BT/apksigner" verify --verbose "$OUT_APK"
  echo "==> Built & signed: ${OUT_APK}"
else
  cp build/aligned.apk "$OUT_APK"
  echo "==> Keystore (${KS}) not found; built unsigned aligned APK: ${OUT_APK}"
fi
