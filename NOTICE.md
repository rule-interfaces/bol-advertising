# Notice

## Where it comes from

The package is made from the API descriptions that bol publishes at https://api.bol.com, which `Tests/Fixtures` holds unchanged: campaign management (27 operations), budget management (8), reporting (5), insights (3) and bulk reporting (2), all of version 11; `Tests/Fixtures/NOTICE.md` gives their addresses and checksums. Those files are bol's and stand under bol's terms; they state no open licence. They are published here by a decision of the maintainer and not by a permission of bol. Our licences cover only what we add. This package is independent of bol.

The generated code differs from the descriptions where `Tests/Fixtures/profile.json` says so: an EAN is a GTIN, and a number that is no valid GTIN stays readable as the text bol sent; the ids in the three delete calls are plain texts, as bol's examples show; the insights calls read `insights`, and the bulk reports `bulkReports` and `bulkReport(id)`, without the word `advertiser`; the bulk report calls ask for bol's version 11 media type. `swift run --traits Generator "Bol Advertising Generator" generate --description Tests/Fixtures/bulk-reporting.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
