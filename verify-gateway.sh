#!/usr/bin/env bash
set -e

GATEWAY_URL="http://localhost:8080"
VALID_KEY="valid-secret-key-123"

echo "=================================================="
echo "  Lab 03: API Gateway & Rate-Aware Routing Verification  "
echo "=================================================="
echo ""

echo "1. Checking Gateway Health (Unauthenticated)..."
curl -s -i "$GATEWAY_URL/health" | head -n 8
echo ""

echo "2. Calling /api/v1/orders WITHOUT API Key (Expect 401 Unauthorized)..."
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$GATEWAY_URL/api/v1/orders")
echo "HTTP Status Code: $HTTP_CODE"
if [ "$HTTP_CODE" -eq 401 ]; then
  echo " PASS: 401 Unauthorized enforced at Gateway edge."
else
  echo " FAIL: Expected 401, got $HTTP_CODE"
fi
echo ""

echo "3. Calling /api/v1/orders WITH valid API Key (Expect 200 OK)..."
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" -H "X-API-Key: $VALID_KEY" "$GATEWAY_URL/api/v1/orders")
echo "HTTP Status Code: $HTTP_CODE"
if [ "$HTTP_CODE" -eq 200 ]; then
  echo " PASS: Orders service upstream routed successfully."
else
  echo " FAIL: Expected 200, got $HTTP_CODE"
fi
echo ""

echo "4. Calling /api/v1/users WITH valid API Key (Expect 200 OK)..."
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" -H "X-API-Key: $VALID_KEY" "$GATEWAY_URL/api/v1/users")
echo "HTTP Status Code: $HTTP_CODE"
if [ "$HTTP_CODE" -eq 200 ]; then
  echo " PASS: Users service upstream routed successfully."
else
  echo " FAIL: Expected 200, got $HTTP_CODE"
fi
echo ""

echo "5. Flooding Gateway to Test Rate Limiting (Expect 429)..."
for i in {1..15}; do
  CODE=$(curl -s -o /dev/null -w "%{http_code}" -H "X-API-Key: $VALID_KEY" "$GATEWAY_URL/api/v1/orders")
  echo "Request #$i -> Status $CODE"
done