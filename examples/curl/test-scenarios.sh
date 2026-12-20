#!/usr/bin/env bash
# Quick scenario smoke test against a ToolDuck Mock API project
# Create your base URL at https://toolduck.in/mock-api/

set -euo pipefail

BASE_URL="${MOCK_BASE_URL:-https://toolduck.in/mock/abc123}"

echo "1) Default happy path (GET /users?page=2)"
curl -i -sS "$BASE_URL/users?page=2"
echo -e "\n"

echo "2) Trigger named failure scenario via X-Mock-Scenario header"
curl -i -sS -H "X-Mock-Scenario: server-error" "$BASE_URL/users?page=2"
echo -e "\n"

echo "3) POST payload with dynamic body/UUID echo"
curl -i -sS -X POST "$BASE_URL/orders" \
  -H "Content-Type: application/json" \
  -d '{"name":"Ada Lovelace","plan":"pro"}'
echo ""
