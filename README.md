# ToolDuck Mock API Starters

Production-ready starter templates and client examples (`cURL`, `TypeScript`, `Android Kotlin Retrofit`, `iOS Swift Codable`, `Flutter/Dart`) for testing loading states, HTTP errors, dynamic `$repeat` JSON payloads, webhooks, and latency before your real backend exists.

> Works immediately with **zero signup** on **[ToolDuck Mock API](https://toolduck.in/mock-api/)** — get a public HTTPS URL at `https://api.toolduck.in/mock/<project-id>` (24h guest mode or free sign-in for permanent projects with up to `10` projects, `50` endpoints/project, `10` scenarios/endpoint, and `2,000` requests/day).

---

## Why Use ToolDuck Mock API?

Instead of hardcoding static JSON inside your frontend or mobile app, point your dev build at a real HTTPS base URL (`https://api.toolduck.in/mock/<your-project-id>`):

- **No Signup Required to Start:** Create a live endpoint in 10 seconds using built-in **Starter API Packs** (`Auth Flow`, `E-commerce`, `Users CRUD`).
- **Dynamic Multi-Item Arrays (`$repeat`):** Expand JSON lists dynamically on every request with `{"$repeat": 5, "id": "{{index1}}", "email": "{{random.email}}"}` instead of copy-pasting mock objects.
- **Scenario Switching (`X-Mock-Scenario`):** Flip an endpoint between `200 OK`, `401 Unauthorized`, `422 Validation Error`, `429 Rate Limited`, or `503 Service Unavailable` via header (`X-Mock-Scenario`) or query (`?__scenario=`) without editing the route.
- **Webhook Bin & Live Request History:** Enable **Webhook Bin** mode to catch any unconfigured path with `200 OK`, inspect incoming request payloads & masked headers, and watch live 3-second auto-refresh logs.
- **Latency Simulation:** Configure `100 ms – 5 s` server delays to test skeletons, loading spinners, and client timeouts.
- **OpenAPI 3.0 & Postman v2.1 Export + Shareable Docs:** Export specs or share a read-only docs URL (`https://toolduck.in/mock-api/?docs=<project-id>`) with teammates.

---

## Supported Dynamic Tokens & Arrays

| Token / Directive | Output Example | Common Use Case |
| :--- | :--- | :--- |
| `{"$repeat": 5, ...}` | Array of 5 unique JSON objects | Generating lists, tables, and pagination |
| `{{index1}}` / `{{index}}` | `1`..`5` or `0`..`4` inside `$repeat` | Sequential mock record IDs |
| `{{uuid}}` | `9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d` | Unique resource / order IDs |
| `{{random.name}}` / `{{random.email}}` | `"Ada Patel"` / `"ada.patel14@example.com"` | Realistic user fixtures |
| `{{timestamp}}` / `{{iso}}` | `1797311440` / `2026-12-21T10:30:00+00:00` | Created / updated timestamps |
| `{{random.integer(1,100)}}` | `42` | Counts, stock quantities, ratings |
| `{{path.id}}` | `42` (from `/users/42`) | Echoing REST path parameters |
| `{{query.page}}` | `2` (from `?page=2`) | Echoing pagination / search filters |
| `{{body.name}}` | `"Ada Lovelace"` | Echoing POST/PUT JSON request fields |

---

## Quickstart (2 Minutes)

1. Open **[https://toolduck.in/mock-api/](https://toolduck.in/mock-api/)**, name a project, and choose a **Starter Pack** (`Demo`, `Auth`, `E-commerce`, or `Users CRUD`) — no account required.
2. Add or edit endpoints (`GET /users/:id`, `POST /orders`, etc.) or paste a JSON template from [`templates/`](./templates):
   - [`templates/repeat-array-pagination.json`](./templates/repeat-array-pagination.json)
   - [`templates/users-list-and-detail.json`](./templates/users-list-and-detail.json)
   - [`templates/ecommerce-checkout-scenarios.json`](./templates/ecommerce-checkout-scenarios.json)
3. Test directly inside the right-hand **Live Response** panel (or toggle **Webhook Bin: ON** to catch Stripe/GitHub/custom webhooks).
4. Copy one of the starter clients in [`examples/`](./examples), replace `<PROJECT_BASE_URL>` with your Mock API base URL (`https://api.toolduck.in/mock/<project-id>`), and run it:
   - [`examples/curl/test-scenarios.sh`](./examples/curl/test-scenarios.sh)
   - [`examples/typescript-fetch/mockClient.ts`](./examples/typescript-fetch/mockClient.ts)
   - [`examples/android-kotlin-retrofit/MockApiService.kt`](./examples/android-kotlin-retrofit/MockApiService.kt)
   - [`examples/ios-swift-codable/MockApiClient.swift`](./examples/ios-swift-codable/MockApiClient.swift)
   - [`examples/flutter-dart/mock_api_client.dart`](./examples/flutter-dart/mock_api_client.dart)
5. Export your collection via **Export OpenAPI 3.0** / **Export Postman v2.1**, or share the **Public Docs Link** with frontend/QA teammates.

---

## Companion Browser Utilities (No Uploads, Zero Signup)

Need typed models or HTTP debugging alongside your mock endpoints?
- **[JSON to TypeScript](https://toolduck.in/json-to-typescript/)** — Interfaces & type aliases
- **[JSON to Kotlin](https://toolduck.in/json-to-kotlin/)** — Data classes with null-safety
- **[JSON to Swift](https://toolduck.in/json-to-swift/)** — `Codable` structs with `CodingKeys`
- **[JSON to Dart](https://toolduck.in/json-to-dart/)** — Flutter classes with `fromJson` / `toJson`
- **[JSON Formatter & Validator](https://toolduck.in/json-formatter/)**, **[JSON Compare](https://toolduck.in/json-compare/)** & **[cURL Parser](https://toolduck.in/curl-parser/)**

---

## License

MIT — see [LICENSE](./LICENSE).
