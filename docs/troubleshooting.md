# Troubleshooting

## OBS: "Invalid connection parameters"

Use these exact values:
- Server: `rtmp://127.0.0.1:1935`
- Stream key: `screen?user=obs&pass=YOUR_PUBLISH_PASSWORD`

Do not use `user:pass@host` for RTMP ingest in this setup.

## VLC: "Your input can't be opened"

- Verify URL and credentials.
- Verify stream is live in OBS.
- Check server logs:

```bash
docker compose logs -f mediamtx
```

## VLC stuck at 00:00 / blank screen

- Ensure required VLC plugins/codecs are installed for your distro.
- Retry with RTSP local URL first.
- Restart VLC completely.

## Cloudflare URL stopped working

- Quick tunnel URLs can expire/change.
- Use named tunnel in `docs/cloudflare.md`.

## 401 Unauthorized on HLS URL

- Wrong viewer credentials.
- If embedding creds fails, open URL without creds and enter username/password manually.

## No external access with public IP

- Recheck router port forward.
- Recheck OS firewall.
- Test from mobile data, not same Wi-Fi.

## Useful checks

```bash
docker compose ps
docker compose logs --tail 100 mediamtx
ffprobe -v error -show_streams "rtsp://viewer:YOUR_VIEW_PASSWORD@127.0.0.1:8554/screen"
ffprobe -v error -show_streams "http://viewer:YOUR_VIEW_PASSWORD@127.0.0.1:8888/screen/index.m3u8"
```
