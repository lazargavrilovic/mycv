#!/usr/bin/env sh
set -e

# Disable Git Bash/MSYS path conversion for OpenSSL arguments.
export MSYS_NO_PATHCONV=1
export MSYS2_ARG_CONV_EXCL='*'

# Simple reproducible CA + site cert generator (for demo purposes)
# Outputs: ca.key, ca.crt, site.key, site.csr, site.crt in scripts/output

OUT_DIR="$(dirname "$0")/output"
mkdir -p "$OUT_DIR"

echo "Generating CA key and self-signed certificate..."
openssl genpkey -algorithm RSA -out "$OUT_DIR/ca.key" -pkeyopt rsa_keygen_bits:4096
openssl req -x509 -new -nodes -key "$OUT_DIR/ca.key" -sha256 -days 3650 -out "$OUT_DIR/ca.crt" -subj "/CN=Demo CA/O=MyCV"

echo "Generating site key and CSR..."
openssl genpkey -algorithm RSA -out "$OUT_DIR/site.key" -pkeyopt rsa_keygen_bits:3072
openssl req -new -key "$OUT_DIR/site.key" -out "$OUT_DIR/site.csr" -subj "/CN=mycv.local/O=MyCV"

echo "Signing site certificate with CA..."
openssl x509 -req -in "$OUT_DIR/site.csr" -CA "$OUT_DIR/ca.crt" -CAkey "$OUT_DIR/ca.key" -CAcreateserial -out "$OUT_DIR/site.crt" -days 825 -sha256

echo "Files written to $OUT_DIR"
