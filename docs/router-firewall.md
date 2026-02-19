# Direct Public IP (Without Cloudflare)

If you have a real public IP, you can expose MediaMTX directly.

## 1) Router port forwarding

Forward TCP:
- External: `8554` -> Internal: `<streaming-pc-lan-ip>:8554` (RTSP)
- External: `8888` -> Internal: `<streaming-pc-lan-ip>:8888` (HLS)

Use custom high external ports if preferred.

## 2) OS firewall

Allow inbound TCP on ports you expose (`8554`, `8888`).

## 3) Use static LAN IP

Reserve DHCP lease for the streaming PC so forwards do not break.

## 4) External VLC URLs

- RTSP: `rtsp://viewer:YOUR_VIEW_PASSWORD@YOUR_PUBLIC_IP:8554/screen`
- HLS: `http://viewer:YOUR_VIEW_PASSWORD@YOUR_PUBLIC_IP:8888/screen/index.m3u8`

## 5) Security

- Keep ingest port `1935` private/local only.
- Use strong passwords.
- Prefer Cloudflare named tunnel when sharing with others.
