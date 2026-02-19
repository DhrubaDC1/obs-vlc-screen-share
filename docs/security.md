# Security Checklist

- Change default passwords before first use.
- Use long random passwords for publisher and viewer.
- Keep RTMP ingest (`1935`) local-only.
- Prefer Cloudflare named tunnel over direct WAN exposure.
- Do not commit `.env` or logs with secrets.
- Rotate credentials periodically.
- Share links only with trusted users.

## Recommended Password Policy

- 20+ characters
- Mix of letters, numbers, symbols
- Unique per purpose (publish vs view)

## Incident Response

If a link leaks:
1. Change passwords in `mediamtx.yml`.
2. Restart MediaMTX.
3. Revoke old Cloudflare access if using Access policies.
