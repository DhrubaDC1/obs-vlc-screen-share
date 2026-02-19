# OBS + VLC Screen Share (Self-Hosted)

Stream your full desktop with OBS and watch it from anywhere in VLC.

This project uses:
- OBS as publisher (capture full screen)
- MediaMTX as local stream server
- VLC as player
- Cloudflare Tunnel for internet access (recommended: named tunnel)

## Features

- Full-screen streaming from OBS
- VLC playback via RTSP (local/LAN)
- VLC playback via HTTPS HLS (internet friendly)
- Auth for publish and view
- Docker Compose setup
- Cloudflare named tunnel guide (stable URL)

## Quick Start

1. Copy env file:

```bash
cp .env.example .env
```

2. Edit `.env` and set strong passwords.

3. Start MediaMTX:

```bash
docker compose up -d mediamtx
```

4. Configure OBS:
- Stream server: `rtmp://127.0.0.1:1935`
- Stream key: `screen?user=${PUBLISH_USER}&pass=${PUBLISH_PASS}`

5. Test in VLC (local):
- RTSP: `rtsp://VIEW_USER:VIEW_PASS@127.0.0.1:8554/screen`
- HLS: `http://VIEW_USER:VIEW_PASS@127.0.0.1:8888/screen/index.m3u8`

See full setup in `docs/quickstart.md`.

## Repository Layout

- `docker-compose.yml` - local services (mediamtx)
- `mediamtx.yml` - MediaMTX config
- `.env.example` - environment template
- `docs/quickstart.md` - full local setup
- `docs/cloudflare.md` - named tunnel setup (recommended)
- `docs/router-firewall.md` - direct public IP option
- `docs/troubleshooting.md` - common fixes
- `docs/security.md` - hardening checklist

## Cross-Platform Notes

Publisher (OBS): Linux, Windows, macOS are supported.

Viewer (VLC): Linux, Windows, macOS are supported.

OS-specific instructions are documented in `docs/quickstart.md`.

## Debian Viewer Install

```bash
sudo apt update
sudo apt install -y vlc ffmpeg vlc-plugin-base vlc-plugin-access-extra
```

## Recommended Internet Access

Use a Cloudflare named tunnel for stable URL and easier sharing.

Start in `docs/cloudflare.md`.

## Security Notes

- Do not keep default credentials.
- Use long random passwords.
- Avoid publishing ingest ports to the public internet.
- Prefer Cloudflare tunnel URL instead of direct RTSP over WAN.

## License

MIT
