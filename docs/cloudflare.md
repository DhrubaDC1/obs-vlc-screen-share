# Cloudflare Tunnel (Recommended)

Use a named tunnel for a stable hostname like `stream.example.com`.

## 1) Install cloudflared

Linux packages vary by distro. On Arch:

```bash
sudo pacman -S --needed cloudflared
```

## 2) Authenticate

```bash
cloudflared tunnel login
```

This opens a browser to authorize your Cloudflare account.

## 3) Create named tunnel

```bash
cloudflared tunnel create obs-vlc-screen
```

Save the tunnel ID from output.

## 4) Create DNS route

```bash
cloudflared tunnel route dns obs-vlc-screen stream.example.com
```

Replace `stream.example.com` with your domain/subdomain.

## 5) Create config file

Create `~/.cloudflared/config.yml`:

```yaml
tunnel: <TUNNEL_ID>
credentials-file: /home/<user>/.cloudflared/<TUNNEL_ID>.json

ingress:
  - hostname: stream.example.com
    service: http://127.0.0.1:8888
  - service: http_status:404
```

## 6) Run tunnel

```bash
cloudflared tunnel run obs-vlc-screen
```

## 7) VLC URL to share

`https://viewer:YOUR_VIEW_PASSWORD@stream.example.com/screen/index.m3u8`

If embedded credentials fail in VLC, open:

`https://stream.example.com/screen/index.m3u8`

and enter:
- Username: `viewer`
- Password: your viewer password

## 8) Run as service (Linux)

```bash
sudo cloudflared service install
sudo systemctl enable --now cloudflared
```

## Notes

- Quick tunnels (`trycloudflare.com`) are temporary and can change.
- Named tunnel is the recommended production path.
