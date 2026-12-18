# yngest-edge balenaHub block

Gives a balena device its own certificate that renews itself, keeps readings in a buffer on disk through outages and sends them to yngest over one mutual TLS connection. yngest writes them into your own database. Apps on the box post to `http://127.0.0.1:8787/v1/up` and never hold database credentials.

This block is the public image `ghcr.io/yngest-hq/yngest-edge` (linux/amd64, linux/arm64, linux/arm/v7), published on balenaHub so it can be found. The Dockerfile is one `FROM` line: the block and the image are the same build.

## Use it

1. Create a gateway device in your yngest project and get a claim code (ask your coding agent: "Create a gateway device for my balena box", MCP tool `device.create` with `kind: gateway`).
2. Set two device variables on the box (never commit them):

   ```bash
   balena env set --device <uuid> YNGEST_PROJECT prj_...
   balena env set --device <uuid> YNGEST_CLAIM_CODE clm_...
   ```

3. Add the service to your fleet's `docker-compose.yml` and `balena push <fleet>`:

   ```yaml
   version: "2.1"
   volumes:
     yngest-data:
   services:
     yngest-edge:
       image: bh.cr/yngest/yngest-edge-aarch64/0.1.0   # or ghcr.io/yngest-hq/yngest-edge:v0.1.0
       restart: always
       network_mode: host      # the local API stays on the box's 127.0.0.1:8787
       volumes:
         - yngest-data:/data   # key, certificate and buffer stay on the box
   ```

4. `balena device logs <uuid>` shows `identity: enrolled` and `uplink: connected`. Then post a reading from any app on the box (host networking) or from the host OS:

   ```bash
   curl -s -X POST http://127.0.0.1:8787/v1/up -H 'Content-Type: application/json' \
     -d '{"ts":"2026-12-18T10:00:00Z","payload":{"temperature_c":21.5}}'
   ```

   `202` means the reading is on disk; it leaves the box only after yngest acknowledged it.

`GET http://127.0.0.1:8787/v1/health` shows the certificate (expiry, renewal window), the buffer and the uplink state.

## Device types

The `-aarch64` block runs on Raspberry Pi 4 (64-bit), Raspberry Pi 5 and CM5, and other aarch64 boards. For armv7 or amd64 boxes use the GHCR image directly; it is multi-arch.

## Trust

The yngest device roots and the production endpoints are built into the image. No variable changes them, so a changed fleet variable cannot point the box at another server.

## License

Apache-2.0, see [LICENSE](LICENSE) and [NOTICE](NOTICE). Security reports: [SECURITY.md](SECURITY.md).

Product and company names mentioned here are trademarks of their respective owners. yngest is not affiliated with or endorsed by them.
