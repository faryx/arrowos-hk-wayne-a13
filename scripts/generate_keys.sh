#!/usr/bin/env bash
set -euo pipefail

ROM_DIR="${ROM_DIR:-$HOME/arrow13_ext}"
KEYDIR="$ROM_DIR/vendor/arrow-priv/keys"
SUBJ="${KEY_SUBJECT:-/C=CN/ST=Beijing/L=Beijing/O=Xiaomi/OU=MIUI/CN=Xiaomi/emailAddress=miui@xiaomi.com}"

mkdir -p "$KEYDIR"
cd "$ROM_DIR"

for k in releasekey platform shared media networkstack bluetooth sdk_sandbox verity testkey cyngn-app cts_uicc_2021; do
    if [ ! -f "$KEYDIR/$k.pk8" ]; then
        echo "[gen] $k"
        echo "" | ./development/tools/make_key "$KEYDIR/$k" "$SUBJ" >/dev/null 2>&1 || true
    else
        echo "[skip] $k already exists"
    fi
done

cat > "$KEYDIR/keys.mk" <<'MK'
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/arrow-priv/keys/releasekey
PRODUCT_OTA_PUBLIC_KEYS := vendor/arrow-priv/keys/releasekey.x509.pem
MK

echo "[ok] Private keys ready at $KEYDIR (never commit .pk8 files to public repos!)"
