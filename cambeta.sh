#!/bin/bash
BP="$1"; BU="$2"
B1="{\"assertion\":\"$BP\",\"grant_type\":\"urn:ietf:params:oauth:grant-type:jwt-bearer\"}"
R1=$(curl -s --max-time 15 -X POST "https://beta.cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/json" -H "CMG-AccessToken: toBeDiscontinued" -d "$B1")
TOK=$(echo "$R1" | grep -o '"access_code" *: *"[^"]*"' | cut -d'"' -f4)
if [ -z "$TOK" ]; then echo "BETA-PARTNER: $(echo "$R1" | head -c 150)"; exit 1; fi
echo "BETA partner token OK"
B2="{\"assertion\":\"$BU\",\"grant_type\":\"urn:ietf:params:oauth:grant-type:jwt-bearer\"}"
R2=$(curl -s --max-time 12 -X POST "https://beta.cambridgelink.com/api/partner/oauth2/userToken" -H "Content-Type: application/json" -H "CMG-AccessToken: $TOK" -d "$B2")
if echo "$R2" | grep -q access_code; then
  echo "BETA user token OK — kred BETA VALID"
else
  echo "BETA-USER: $(echo "$R2" | head -c 150)"
fi
