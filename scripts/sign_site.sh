#!/usr/bin/env sh
set -e

# Build the project, package the build output, and create a detached CMS signature
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$ROOT_DIR/scripts/output"
ZIP="${OUT_DIR}/site-dist.zip"
SIG="${OUT_DIR}/site-dist.sig"



echo "Building project..."
npm run build

echo "Packaging build into $ZIP"
mkdir -p "$OUT_DIR"
rm -f "$ZIP"
cd "$ROOT_DIR"
if command -v zip >/dev/null 2>&1; then
  zip -r "$ZIP" dist > /dev/null
else
  echo "zip command not found; using Python fallback to package dist."
  python - <<'PY'
import os
import zipfile
root = os.path.join(os.getcwd(), 'dist')
out = os.path.join(os.getcwd(), 'scripts', 'output', 'site-dist.zip')
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as zf:
    for dirpath, _, files in os.walk(root):
        for file in files:
            path = os.path.join(dirpath, file)
            zf.write(path, os.path.relpath(path, os.path.dirname(root)))
PY
fi

if [ ! -f "$OUT_DIR/site.crt" ] || [ ! -f "$OUT_DIR/site.key" ]; then
  echo "No site certificate/key found in $OUT_DIR — run scripts/generate_ca_and_site_cert.sh first"
  exit 1
fi

echo "Creating detached CMS/PKCS7 signature"
openssl cms -sign -binary -in "$ZIP" -signer "$OUT_DIR/site.crt" -inkey "$OUT_DIR/site.key" -certfile "$OUT_DIR/ca.crt" -outform DER -out "$SIG" -nodetach

echo "Signature written to $SIG"
echo ""
echo "To verify the signature, run:"
echo "  openssl cms -verify -binary -inform DER -in '$SIG' -CAfile '$OUT_DIR/ca.crt' -out /tmp/verified-site.zip"
