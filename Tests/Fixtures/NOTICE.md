# Notice

The files below are bol's own API descriptions, unchanged, read on 2026-12-27.

- `campaign-management.yml`, from https://api.bol.com/advertiser/docs/specs/sponsored-products/v11/campaign-management.yml
  SHA-256: 5d1480430c1daf510a82dbf2e39b5ecec842dd4f3fc68df4cf55c61c992fa5c8
- `budget-management.yml`, from https://api.bol.com/advertiser/docs/specs/sponsored-products/v11/budget-management.yml
  SHA-256: ef78d339860c90bb5fda28763bbb1854dbf7a32d4b288b4789b9d7b725c125d0
- `reporting.yml`, from https://api.bol.com/advertiser/docs/specs/sponsored-products/v11/reporting.yml
  SHA-256: 68b28d67366f5c969e6d704fa2d39651d7d6c9edd6b30757fe0cc2de1dd66003
- `insights.yml`, from https://api.bol.com/advertiser/docs/specs/sponsored-products/v11/insights.yml
  SHA-256: f20bfa881ada5bce08f710f5497cb77ba1194dba02cf701d950c48dcce8731ee
- `bulk-reporting.json`, from https://api.bol.com/retailer/public/apispec/Advertising%20Bulk%20Reporting%20API%20Group
  SHA-256: f96db6c92b93351a043ef9d574e6e3da820e4ed4f5410b044b2744e21f4537c4

bol's server gives `bulk-reporting.json` in more than one form at the same address: with or without the member `servers`, and with its members in another order. The rest is the same. This is the form with `servers`.

Since then the weekly update (`.github/workflows/update.yml`) copies the files again, from the addresses in `source.json`, so the date and checksums above are those of the first copy, and the history of each file says when its present copy was made.

## Whose they are

The files state no open licence. They are bol's and stand under bol's terms. In their field `termsOfService`, `bulk-reporting.json` names https://api.bol.com/retailer/public/Retailer-API/legal/terms-of-service.html.

They are published here by a decision of the maintainer and not by a permission of bol. The licences of this repository, AGPL 3.0 only and the commercial licence, cover only what this repository adds, not these files. This package is independent of bol and not affiliated with it.

## What was changed

The files above are unchanged. `campaign-management.indented.yml` is a copy of `campaign-management.yml` with one space added before the closing bracket of each list that closes at the depth of its name (two when it was first copied, lines 3247 and 3269): YAML 1.2 does not allow the bracket at the depth of the list's name, and the generator's YAML reader refuses it. The package is generated from the copy. `generate` writes the copy from `campaign-management.yml` each time.

`profile.json` corrects what else the generator does not read well; `record.json` holds the names it gave.
