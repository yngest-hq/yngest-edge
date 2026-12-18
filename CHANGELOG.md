# Changelog

## 0.1.0 (2026-12-18)

First public release of the image `ghcr.io/yngest-hq/yngest-edge:v0.1.0` and the balenaHub block `yngest-edge-aarch64`.

- Box identity: P-256 key made on the box, certificate from yngest by claim code, renewal inside the renewal window, `desired.renew_request` for an early renewal.
- Local API on `127.0.0.1:8787`: `POST /v1/up`, `GET /v1/twin`, `PATCH /v1/twin/reported`, `GET /v1/health`.
- Store and forward on disk, capped by size only; nothing accepted is dropped.
- One outbound MQTT connection over mutual TLS with backoff and jitter.
- yngest device roots and production endpoints built in.
