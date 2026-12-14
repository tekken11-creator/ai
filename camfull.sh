#!/bin/bash
PJ="$1"; UJ="$2"
# STEP 1: partner token
R1=$(curl -s --max-time 15 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/x-www-form-urlencoded" --data-urlencode "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer" --data-urlencode "assertion=$PJ")
TOK=$(echo "$R1" | grep -o '"access_code" *: *"[^"]*"' | cut -d'"' -f4)
[ -z "$TOK" ] && { echo "STEP1 FAIL"; exit 1; }
echo "STEP1: partner token OK (${#TOK} chars)"
# STEP 2: user token (Bearer partner)
R2=$(curl -s --max-time 15 -X POST "https://cambridgelink.com/api/partner/oauth2/userToken" -H "Content-Type: application/x-www-form-urlencoded" -H "Authorization: Bearer $TOK" --data-urlencode "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer" --data-urlencode "assertion=$UJ")
UT=$(echo "$R2" | grep -o '"access_code" *: *"[^"]*"' | cut -d'"' -f4)
[ -z "$UT" ] && UT=$(echo "$R2" | grep -o '"access_token" *: *"[^"]*"' | cut -d'"' -f4)
echo "STEP2 resp head: $(echo "$R2" | head -c 200)"
[ -z "$UT" ] && { echo "STEP2 FAIL — cek resp di atas"; exit 1; }
echo "STEP2: user token OK"
# STEP 3: link balance accounts (READ-ONLY)
echo "=== LINK BALANCE ACCOUNTS ==="
curl -s --max-time 15 "https://cambridgelink.com/api/266275/0/payment-link-balance-accounts?includeBalance=true" -H "Authorization: Bearer $UT" | head -c 700; echo
echo "=== BANK ACCOUNTS ==="
curl -s --max-time 15 "https://cambridgelink.com/api/266275/0/bank-accounts" -H "Authorization: Bearer $UT" | head -c 500
