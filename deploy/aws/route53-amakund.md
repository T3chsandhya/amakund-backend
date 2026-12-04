# Route 53 — Amakund (beadworks) on shared EC2

EC2 public IP (same as AFARM): **13.207.119.202**

In hosted zone **milega.online**, create A records:

| Host | Type | Value |
|------|------|--------|
| `beadworks.milega.online` | A | `13.207.119.202` |
| `api.beadworks.milega.online` | A | `13.207.119.202` |

After propagation:

```bash
sudo certbot --nginx -d beadworks.milega.online -d api.beadworks.milega.online
```

Cutover checklist: `docs/DOMAIN-BEADWORKS-MILEGA.md`

See `docs/AWS-EC2-DEPLOYMENT-GUIDE.md` for full multi-site setup.