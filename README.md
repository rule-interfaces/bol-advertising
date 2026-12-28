# bol-advertising

An unofficial interface for the bol API. Not affiliated with or endorsed by bol.

bol's Advertising API as Swift contracts and types. Independent of bol.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/bol-advertising", branch: "main")`
- `.product(name: "Bol Advertising", package: "bol-advertising")`
- `.product(name: "Bol Advertising HTTP Client", package: "bol-advertising")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Bol Advertising Test Support", package: "bol-advertising")`

## Products

- `Bol Advertising` (library)
- `Bol Advertising HTTP Client` (library)
- `Bol Advertising Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `BolAdvertisingContracts.API.AccountBudgets`

- `create(_:)`: `POST /advertiser/sponsored-products/budget-management/account-budgets`
- `update(_:)`: `PUT /advertiser/sponsored-products/budget-management/account-budgets`

### `BolAdvertisingContracts.API.AccountBudgets.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/budget-management/account-budgets/list`

### `BolAdvertisingContracts.API.AdGroups`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/ad-groups`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/ad-groups`

### `BolAdvertisingContracts.API.AdGroups.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/ad-groups/list`

### `BolAdvertisingContracts.API.Ads`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/ads`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/ads`

### `BolAdvertisingContracts.API.Ads.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/ads/list`

### `BolAdvertisingContracts.API.BillingAdvertiser.List`

- `callAsFunction()`: `POST /advertiser/sponsored-products/budget-management/billing-advertiser/list`

### `BolAdvertisingContracts.API.BudgetSettings`

- `get()`: `GET /advertiser/sponsored-products/budget-management/budget-settings`
- `replace(_:)`: `PUT /advertiser/sponsored-products/budget-management/budget-settings`

### `BolAdvertisingContracts.API.BulkReports`

- `create(_:)`: `POST /advertiser/reporting/bulk-reports`
- `get(reportId:)`: `GET /advertiser/reporting/bulk-reports/{reportId}`

### `BolAdvertisingContracts.API.CampaignBudgets.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/budget-management/campaign-budgets/list`

### `BolAdvertisingContracts.API.Campaigns`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/campaigns`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/campaigns`

### `BolAdvertisingContracts.API.Campaigns.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/campaigns/list`

### `BolAdvertisingContracts.API.Expressions`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/expressions`
- `delete(_:)`: `DELETE /advertiser/sponsored-products/campaign-management/expressions`

### `BolAdvertisingContracts.API.Expressions.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/expressions/list`

### `BolAdvertisingContracts.API.FreeCredits.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/budget-management/free-credits/list`

### `BolAdvertisingContracts.API.Insights.Categories`

- `get(_:)`: `POST /advertiser/sponsored-products/insights/categories`

### `BolAdvertisingContracts.API.Insights.Pdps`

- `get(_:)`: `POST /advertiser/sponsored-products/insights/pdps`

### `BolAdvertisingContracts.API.Insights.SearchTerms`

- `get(_:)`: `POST /advertiser/sponsored-products/insights/search-terms`

### `BolAdvertisingContracts.API.Keywords`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/keywords`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/keywords`

### `BolAdvertisingContracts.API.Keywords.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/keywords/list`

### `BolAdvertisingContracts.API.NegativeKeywords`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-keywords`
- `delete(_:)`: `DELETE /advertiser/sponsored-products/campaign-management/negative-keywords`

### `BolAdvertisingContracts.API.NegativeKeywords.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-keywords/list`

### `BolAdvertisingContracts.API.NegativeTargetCategories`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-target-categories`
- `delete(_:)`: `DELETE /advertiser/sponsored-products/campaign-management/negative-target-categories`

### `BolAdvertisingContracts.API.NegativeTargetCategories.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-target-categories/list`

### `BolAdvertisingContracts.API.Performance`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance`

### `BolAdvertisingContracts.API.Performance.Advertiser`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/advertiser`

### `BolAdvertisingContracts.API.Performance.Category`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/category`

### `BolAdvertisingContracts.API.Performance.SearchTerm`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/search-term`

### `BolAdvertisingContracts.API.Performance.TargetPage`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/target-page`

### `BolAdvertisingContracts.API.TargetCategories`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-categories`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/target-categories`

### `BolAdvertisingContracts.API.TargetCategories.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-categories/list`

### `BolAdvertisingContracts.API.TargetProducts`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-products`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/target-products`

### `BolAdvertisingContracts.API.TargetProducts.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-products/list`

## Laws

- `Bol.Advertising.API.Laws.reads(_:)`

## Left out

- Amounts of money (bids, budgets, spend, costs, sales) are `Double`: the descriptions state them as JSON numbers. The only currency they name is the euro.
- The process status that a bulk report is followed with (`/shared/process-status`) belongs to bol's Retailer API, so this package has no call for it.
- The downloads of bulk reports are not fetched: a call gives the download address.
- bol's demo environment documents no advertising endpoint, and the advertising pages describe no signed notifications, so the package has neither.
- The rate limits are not enforced, and the `X-RateLimit-*` headers are not read: bol's descriptions do not state them.
- The token is asked for as OAuth 2.0 says (RFC 6749, section 4.4): `grant_type=client_credentials` in the body of the request. No call was made to bol, so this is not tried against it.
- A token that bol refuses to give is not told apart from a missing one: the call goes out without a token, and bol's answer is the failure.
- Some calls answer with status 207, a list of what succeeded and what failed: read both, as a call that does not throw may have changed only part of what was asked.

## Notice

### Calls that can spend your money

These change what an advertiser's account at bol pays or may pay. A campaign, ad group, ad or target that is enabled can start to spend at once.

- Starting or changing campaigns and their daily and total budgets: `campaigns.create`, `campaigns.update`.
- Bids, and what is bid on: `adGroups.create`, `adGroups.update`, `ads.create`, `ads.update`, `keywords.create`, `keywords.update`, `targetCategories.create`, `targetCategories.update`, `targetProducts.create`, `targetProducts.update`, `expressions.create`.
- Account budgets and how budgets are applied: `accountBudgets.create`, `accountBudgets.update`, `budgetSettings.replace`.
- Removing an exclusion lets ads show where they did not: `negativeKeywords.delete`, `negativeTargetCategories.delete`, `expressions.delete`.

Adding an exclusion (`negativeKeywords.create`, `negativeTargetCategories.create`), every `list` call, `budgetSettings.get`, `performance`, `insights` and the bulk reports only read or narrow.

### Where it comes from

The package is made from the API descriptions that bol publishes at https://api.bol.com, which `Tests/Fixtures` holds unchanged: campaign management (27 operations), budget management (8), reporting (5), insights (3) and bulk reporting (2), all of version 11; `Tests/Fixtures/NOTICE.md` gives their addresses and checksums. Those files are bol's and stand under bol's terms; they state no open licence. They are published here by a decision of the maintainer and not by a permission of bol. Our licences cover only what we add. This package is independent of bol.

The generated code differs from the descriptions where `Tests/Fixtures/profile.json` says so: an EAN is a GTIN, and a number that is no valid GTIN stays readable as the text bol sent; the ids in the three delete calls are plain texts, as bol's examples show; the insights calls read `insights`, and the bulk reports `bulkReports` and `bulkReport(id)`, without the word `advertiser`; the bulk report calls ask for bol's version 11 media type. `swift run --traits Generator "Bol Advertising Generator" generate --description Tests/Fixtures/bulk-reporting.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
