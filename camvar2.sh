#!/bin/bash
PJ="$1"; U1="$2"; U2="$3"; U3="$4"; U4="$5"
B1="{\"assertion\":\"$PJ\",\"grant_type\":\"urn:ietf:params:oauth:grant-type:jwt-bearer\"}"
R1=$(curl -s --max-time 15 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/json" -H "CMG-AccessToken: toBeDiscontinued" -d "$B1")
TOK=$(echo "$R1" | grep -o '"access_code" *: *"[^"]*"' | cut -d'"' -f4)
echo "partner-TOK OK"
i=0
for UJ in "$U1" "$U2" "$U3" "$U4"; do
  i=$((i+1))
  B2="{\"assertion\":\"$UJ\",\"grant_type\":\"urn:ietf:params:oauth:grant-type:jwt-bearer\"}"
  R2=$(curl -s --max-time 12 -X POST "https://cambridgelink.com/api/partner/oauth2/userToken" -H "Content-Type: application/json" -H "CMG-AccessToken: $TOK" -d "$B2")
  if echo "$R2" | grep -q access_code; then
    echo "VARIANT-$i SUCCESS"
    UT=$(echo "$R2" | grep -o '"access_code" *: *"[^"]*"' | cut -d'"' -f4)
    echo "=== SPOT QUOTE INR→IDR (read-only) ==="
    curl -s --max-time 15 "https://cambridgelink.com/api/266275/0/quotes/spot?buyCurrency=IDR&sellCurrency=INR&lockable=true" -H "CMG-AccessToken: $TOK" -H "Authorization: Bearer $UT" | head -c 600; echo
    break
  else
    echo "VARIANT-$i: $(echo "$R2" | head -c 100)"
  fi
done
