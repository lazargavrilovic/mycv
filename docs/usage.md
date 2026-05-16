# Usage & OpenSSL Examples

1) Generate demo CA and site certificate

```sh
sh scripts/generate_ca_and_site_cert.sh
```

2) Build the site and produce a signed artifact

```sh
npm install
npm run build
sh scripts/sign_site.sh
```

3) Verify the signature (CMS/PKCS7, DER)

```sh
openssl cms -verify -in scripts/output/site-dist.sig -inform DER -content scripts/output/site-dist.zip -CAfile scripts/output/ca.crt -out /dev/null
```

Return code 0 indicates success. Adjust paths if you changed the output directory.

Notes:
- The demo CA is self-signed and not suitable for public trust. This workflow demonstrates signing and verification aligned to X.509 chain validation.
- For timestamping, see `openssl ts` and RFC3161.
