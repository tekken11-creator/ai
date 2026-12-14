#!/bin/bash
PJ=""
echo "=== STEP 1: partner token (iss=BeOne, HS256 PARTNER_KEY, aud=cambridgefx) ==="
RESP={"error":"jwt","error_description":"JWT token cannot be parsed"}
echo "" | head -c 400; echo
TOK=
if [ -n "" ]; then
  echo "=== STEP 2: user token (dengan partner token) ==="
  UJ=""
  R2={"message":"Authorization has been denied for this request."}
  echo "" | head -c 400; echo
  UT=
  if [ -n "" ]; then
    echo "=== STEP 3: link-balance (read-only! account 610266275000021011) ==="
    curl -s --max-time 12 "https://cambridgelink.com/api/266275/0/link-balance-accounts/610266275000021011" -H "Authorization: Bearer " | head -c 500
  fi
fi
