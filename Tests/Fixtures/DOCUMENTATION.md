# What bol's documentation adds

What the API descriptions leave out, in our own words, read on 2026-12-27. Pages are named relative to https://api.bol.com/retailer/public/Retailer-API/.

## Token

Pages: `authentication.html`, `credentials_for_advertising_api.html`, `v11/functional/advertising-api/aapi-overview.html`

- The token is asked for as for the Retailer API, but with credentials made for the Advertising API.
- `POST https://login.bol.com/token` with `Authorization: Basic`, the Base64 of client id, colon, client secret; `Accept: application/json`; and the form body `grant_type=client_credentials`.
- The answer holds `access_token` (a JWT), `token_type` `Bearer`, `expires_in` and `scope`. The example says 299 seconds; read `expires_in`, do not assume it.
- Keep a token until it ends. Asking for one per request can get the IP address blocked.

## Rate limits

Pages: `ratelimits.html`, `conventions.html`

- The limits in force are JSON, without a token, at https://api.bol.com/retailer/public/ratelimits: path pattern, methods, capacity and time window. The most specific path wins.
- On 2026-12-27 it gave, under `/advertiser/sponsored-products/`: campaign management and budget management 200 a minute each, performance reports 2 a second, bulk reports 25 a minute. Read them there; they change.
- Every answer carries `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`; compare names without regard to case. Over the limit: status 429 with `Retry-After` in seconds.

## Demo environment

Pages: `demo/demo.html`, `demo/v10-index.html`

- The demo pages list no advertising endpoint. The list of rate limits does name the path `/advertiser-demo/`, without any documentation that we found. Do not rely on it untested.

## Asynchronous processes

Pages: `v11/functional/advertising-api/generic-reporting/bulk-performance-reports.html`, `v10/functional/shared-api/process-status.html`

- A bulk report takes three steps. Ask for it and receive a `processStatusId`; follow that at `/shared/process-status` until `SUCCESS`; use its `entityId` as the report id to get a download address.
- The process status is part of version 10, so its media type differs from that of the version 11 calls around it.
- The download address works for 15 minutes; ask for a new one with the same report id.
- Start and end date both count. The period is at most 35 days and starts at most 12 months ago.
- bol may add columns to a CSV report at any position: read columns by name.

## Signed notifications

- The advertising pages describe none of their own. Subscriptions, and how their messages are signed, belong to the Retailer API: `v11/functional/subscriptions-api/subscriptions.html`.
