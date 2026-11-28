#!/usr/bin/env bash
# web/index.html 을 안드로이드 앱(APK)으로 빌드합니다.
# 필요: Java 11+, curl, npm (Android SDK 불필요 — apktool 과 uber-apk-signer 사용)
set -euo pipefail
cd "$(dirname "$0")"
TOOLS=.tools; mkdir -p "$TOOLS" app/assets ../release
[ -f "$TOOLS/apktool.jar" ] || curl -sSL -o "$TOOLS/apktool.jar" https://github.com/iBotPeaches/Apktool/releases/download/v2.10.0/apktool_2.10.0.jar
[ -f "$TOOLS/signer.jar" ]  || curl -sSL -o "$TOOLS/signer.jar"  https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar
# 엑셀 라이브러리를 앱 안에 포함(오프라인 동작)
if [ ! -f app/assets/exceljs.min.js ]; then
  (cd "$TOOLS" && npm pack exceljs@4.4.0 >/dev/null && tar xzf exceljs-4.4.0.tgz)
  cp "$TOOLS/package/dist/exceljs.min.js" app/assets/
fi
# CDN 주소를 로컬 파일로 바꿔 assets 에 복사
sed 's#https://cdnjs.cloudflare.com/ajax/libs/exceljs/4.4.0/exceljs.min.js#exceljs.min.js#' ../web/index.html > app/assets/index.html
VER=$(grep -oP "versionName: '\K[^']+" app/apktool.yml)
java -jar "$TOOLS/apktool.jar" b app -o "$TOOLS/unsigned.apk"
rm -rf "$TOOLS/signed"; java -jar "$TOOLS/signer.jar" -a "$TOOLS/unsigned.apk" -o "$TOOLS/signed"
cp "$TOOLS"/signed/*.apk "../release/DutyMaker-v$VER.apk"
echo "완료: release/DutyMaker-v$VER.apk"
