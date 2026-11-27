# Route 53 / DNS — ChairDekho on shared EC2

EC2 public IP (same as AFARM): **13.207.119.202**

## Production domains (chairdekho.in)

Point these **A records** to `13.207.119.202`:

| Host | Type | Value |
|------|------|--------|
| `chairdekho.in` | A | `13.207.119.202` |
| `www.chairdekho.in` | A or CNAME to apex | `13.207.119.202` |
| `api.chairdekho.in` | A | `13.207.119.202` |

**Note:** As of setup, `chairdekho.in` may still resolve to an old host. Update DNS before certbot and public HTTPS.

## Optional staging on khulega.online

In hosted zone **khulega.online**, you can add:

- `chairdekho.khulega.online` → `13.207.119.202`
- `api.chairdekho.khulega.online` → `13.207.119.202`

Then adjust `server_name` in `nginx-chairdekho.conf.example` and re-run certbot.

## SSL

After A records propagate:

```bash
sudo certbot --nginx -d chairdekho.in -d www.chairdekho.in -d api.chairdekho.in
```