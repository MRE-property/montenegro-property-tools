# Montenegro Property Tools 🇲🇪

Two free, **offline** calculators for anyone buying or investing in Montenegro real estate — packaged as a tiny (~25 MB) nginx static-site image.

Built and maintained by **[Montenegro Estates](https://montenegroestates.com)** (Absolute Estate EU), a real-estate agency on the Montenegrin coast.

> 🌐 Listings, area guides & buyer resources: **https://montenegroestates.com**

---

## What's inside

| Tool | What it does |
|------|--------------|
| **Buying-Cost Calculator** | Total cost of buying a property in Montenegro — progressive **transfer tax**, **notary** tariff (incl. 21% VAT) and legal/other fees, for both resale and new-build purchases. |
| **Rental-Yield Calculator** | Gross & net **rental yield**, annual income and payback period for short-let (Airbnb) or long-term rentals, seeded with realistic coastal defaults. |

Everything runs **100% client-side** — no tracking, no analytics, no external calls. The container just serves one static HTML page.

---

## Quick start

```bash
docker run -d -p 8080:80 --name montenegro-tools montenegroestates/montenegro-property-tools:latest
```

Then open **http://localhost:8080**.

### docker-compose

```yaml
services:
  montenegro-tools:
    image: montenegroestates/montenegro-property-tools:latest
    ports:
      - "8080:80"
    restart: unless-stopped
```

---

## Build it yourself

```bash
git clone <this repo>  # or copy the folder
cd montenegro-property-tools
docker build -t montenegroestates/montenegro-property-tools:latest .
docker run -d -p 8080:80 montenegroestates/montenegro-property-tools:latest
```

---

## Tags

| Tag | Description |
|-----|-------------|
| `latest` | Latest stable build |
| `1.0` | First public release |

---

## Tax logic (2026)

The buying-cost figures follow Montenegro's published rules:

- **Transfer tax** (resale): progressive — 3% up to €150,000, 5% on €150,000–€500,000, 6% above €500,000.
- **New builds**: VAT-inclusive price, **no** separate transfer tax.
- **Notary fees**: official tariff, capped, plus 21% VAT.

These are indicative estimates for budgeting. For an exact figure on a specific property, the team at [montenegroestates.com](https://montenegroestates.com/contact/) can help.

---

## About

Made by **[Montenegro Estates](https://montenegroestates.com)** — buy, sell and rent property in Budva, Tivat, Kotor, Bar and across Montenegro. We publish free buyer tools, market data and relocation guides at **https://montenegroestates.com**.

## License

MIT — free to use, fork and self-host.
