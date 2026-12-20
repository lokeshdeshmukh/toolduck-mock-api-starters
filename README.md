# ToolDuck Mock API Starters

Production-ready starter templates and client examples (`cURL`, `TypeScript`, `Android Kotlin Retrofit`, `iOS Swift Codable`, `Flutter/Dart`) for testing loading states, HTTP errors, dynamic response templates, and latency before your real backend exists.

> Built for use with the free **[ToolDuck Mock API](https://toolduck.in/mock-api/)** (`10` projects, up to `50` endpoints per project, `10` scenarios per endpoint, `2,000` requests/day, permissive CORS, request logging with masked `Authorization`/`Cookie` headers).

---

## Why Use Scenario-Driven Mock Endpoints?

Instead of hardcoding dummy JSON inside your frontend or mobile app, point your dev build at a real HTTPS base URL (`https://toolduck.in/mock/<your-project-id>`):

- **Simulate Real Network Latency:** Configure `100 ms – 5 s` response delays to verify skeletons, loading spinners, and request timeouts.
- **Test Failure Paths Without Editing Backend Code:** Switch any endpoint between `200 OK`, `401 Unauthorized`, `422 Validation Error`, or `503 Service Unavailable` using the `X-Mock-Scenario` request header or `?__scenario=` query param.
- **Echo & Generate Dynamic Payloads:** Return fresh IDs and request values per call using built-in tokens.

---

## Supported Dynamic Tokens

| Token | Output Example | Common Use Case |
| :--- | :--- | :--- |
| `{{uuid}}` | `9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d` | Unique resource / order IDs |
| `{{timestamp}}` | `1797311440` | Created / updated timestamps |
| `{{random.integer}}` | `4821` | Random counts, scores, or quantities |
| `{{path.id}}` | `42` (from `/users/42`) | Echoing REST path parameters |
| `{{query.page}}` | `2` (from `?page=2`) | Echoing pagination / search filters |
| `{{body.name}}` | `"Ada Lovelace"` | Echoing POST/PUT JSON request fields |

---

## Quickstart (3 Minutes)

1. Open **[https://toolduck.in/mock-api/](https://toolduck.in/mock-api/)** and create a workspace (temporary guest mode or free sign-in to keep projects permanently).
2. Add an endpoint such as `GET /users/:id` or `POST /orders`, optionally pasting JSON from [`templates/`](./templates).
3. Add a scenario (for example, slug `server-error` returning HTTP `500` or `rate-limited` returning HTTP `429`).
4. Copy one of the starter clients in [`examples/`](./examples), replace `<PROJECT_BASE_URL>` with your Mock API base URL, and run it:
   - [`examples/curl/test-scenarios.sh`](./examples/curl/test-scenarios.sh)
   - [`examples/typescript-fetch/mockClient.ts`](./examples/typescript-fetch/mockClient.ts)
   - [`examples/android-kotlin-retrofit/MockApiService.kt`](./examples/android-kotlin-retrofit/MockApiService.kt)
   - [`examples/ios-swift-codable/MockApiClient.swift`](./examples/ios-swift-codable/MockApiClient.swift)
   - [`examples/flutter-dart/mock_api_client.dart`](./examples/flutter-dart/mock_api_client.dart)
5. Inspect incoming requests and headers in your Mock API **Request Log**.

---

## Companion Browser Utilities (No Uploads, Zero Signup)

Need typed models from your JSON response bodies before writing client code?
- **[JSON to TypeScript](https://toolduck.in/json-to-typescript/)** — Interfaces & type aliases
- **[JSON to Kotlin](https://toolduck.in/json-to-kotlin/)** — Data classes with null-safety
- **[JSON to Swift](https://toolduck.in/json-to-swift/)** — `Codable` structs with `CodingKeys`
- **[JSON to Dart](https://toolduck.in/json-to-dart/)** — Flutter classes with `fromJson` / `toJson`
- **[JSON Formatter & Validator](https://toolduck.in/json-formatter/)** & **[cURL Parser](https://toolduck.in/curl-parser/)**

---

## License

MIT — see [LICENSE](./LICENSE).
