# Quickstart (Linux, Windows, macOS)

## 1) Requirements

- OBS Studio installed
- VLC installed
- Docker + Docker Compose installed

## 2) Configure MediaMTX auth

Edit `mediamtx.yml`:
- Replace `CHANGE_ME_PUBLISH_PASSWORD`
- Replace `CHANGE_ME_VIEW_PASSWORD`

Keep usernames as:
- Publisher: `obs`
- Viewer: `viewer`

## 3) Start MediaMTX

```bash
docker compose up -d mediamtx
docker compose logs -f mediamtx
```

Expected log lines include listeners on `1935`, `8554`, `8888`.

## 4) OBS setup (all OS)

### Add full-screen capture source

- Linux: `Display Capture` (X11) or `Screen Capture (PipeWire)` (Wayland)
- Windows: `Display Capture`
- macOS: `Display Capture`

### Stream settings

Open OBS `Settings -> Stream`:
- Service: `Custom...`
- Server: `rtmp://127.0.0.1:1935`
- Stream Key: `screen?user=obs&pass=YOUR_PUBLISH_PASSWORD`

Open OBS `Settings -> Output`:
- Encoder: H.264 (x264 or hardware)
- Rate Control: CBR
- Keyframe Interval: 2
- Bitrate start point:
  - 1080p30: 4000-6000 kbps
  - 1080p60: 7000-10000 kbps

Click `Start Streaming`.

## 5) VLC local test

### RTSP

`rtsp://viewer:YOUR_VIEW_PASSWORD@127.0.0.1:8554/screen`

### HLS

`http://viewer:YOUR_VIEW_PASSWORD@127.0.0.1:8888/screen/index.m3u8`

If username/password in URL fails, open URL without creds and enter auth when prompted.

## 6) Viewer package install

### Debian/Ubuntu

```bash
sudo apt update
sudo apt install -y vlc ffmpeg vlc-plugin-base vlc-plugin-access-extra
```

### Arch

```bash
sudo pacman -S --needed vlc ffmpeg vlc-plugin-ffmpeg vlc-plugin-live555 vlc-plugin-dvb
```

## 7) Share from anywhere

Recommended:
- Follow `docs/cloudflare.md` for stable named tunnel URL.

Alternative:
- Follow `docs/router-firewall.md` for direct public IP.
