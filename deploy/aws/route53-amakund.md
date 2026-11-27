# Route 53 — Amakund (beadworks) on shared EC2

EC2 public IP (same as AFARM): **13.207.119.202**

In hosted zone **khulega.online**, create A records:

| Host | Type | Value |
|------|------|--------|
| `beadworks.khulega.online` | A | `13.207.119.202` |
| `api.beadworks.khulega.online` | A | `13.207.119.202` |

After propagation:

```bash
sudo certbot --nginx -d beadworks.khulega.online -d api.beadworks.khulega.online
```

See `docs/AWS-EC2-DEPLOYMENT-GUIDE.md` for full multi-site setup.