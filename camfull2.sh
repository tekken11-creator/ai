#!/bin/bash
PJ="$1"; UJ="$2"
# STEP 1: partner token (body JSON + CMG-AccessToken toBeDiscontinued)
B1="{\"assertion\":\"$PJ\",\"grant_type\":\"urn:ietf:params:oauth:grant-type:jwt-bearer\"}"
R1=$(curl -s --max-time 15 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/json" -H "CMG-AccessToken: toBeDiscontinued" -H "cache-control: no-cache" -d "$B1")
TOK=$(echo "$R1" | grep -o '"access_code" *: *"[^"]*"' | cut -d'"' -f4)
[ -z "$TOK" ] && { echo "STEP1 FAIL: $R1" | head -c 300; exit 1; }
echo "STEP1: partner token OK"
# STEP 2: user token (CMG-AccessToken = PARTNER jwt!)
B2="{\"assertion\":\"$UJ\",\"grant_type\":\"urn:ietf:params:oauth:grant-type:jwt-bearer\"}"
R2=$(curl -s --max-time 15 -X POST "https://cambridgelink.com/api/partner/oauth2/userToken" -H "Content-Type: application/json" -H "CMG-AccessToken: $TOK" -H "cache-control: no-cache" -d "$B2")
UT=$(echo "$R2" | grep -o '"access_code" *: *"[^"]*"' | cut -d'"' -f4)
[ -z "$UT" ] && { echo "STEP2 FAIL: $(echo "$R2" | head -c 300)"; exit 1; }
echo "STEP2: user token OK"
# STEP 3: link balance (READ-ONLY — persis seperti app mereka)
echo "=== SPOT QUOTE SAMPLE (rate INR->IDR, read-only) ==="
curl -s --max-time 15 "https://cambridgelink.com/api/266275/0/quotes/spot?buyCurrency=IDR&sellCurrency=INR&lockable=true" -H "CMG-AccessToken: $TOK" -H "Authorization: Bearer $UT" | head -c 600; echo
echo "=== BANK ACCOUNTS (list) ==="
curl -s --max-time 15 "https://cambridgelink.com/api/266275/0/link-balance-accounts" -H "CMG-AccessToken: $TOK" -H "Authorization: Bearer $UT" | head -c 500
