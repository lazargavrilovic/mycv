# My CV Site (mojcv)

This project is a small React + Vite site meant to host a CV and documentation of X.509-based signing workflows.

Quick start:

```bash
npm install
npm run dev
```

Generate a demo CA and site certificate:

```bash
sh scripts/generate_ca_and_site_cert.sh
```

Build and sign the published artifact:

```bash
npm run build
sh scripts/sign_site.sh
```

Verification example is in `docs/usage.md`.
