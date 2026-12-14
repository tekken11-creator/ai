#!/bin/bash
echo "=== T1: partner token (jwt-bearer, partner_key sign, iss=BeOne) ==="
curl -s --max-time 12 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/x-www-form-urlencoded" --data-urlencode "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer" --data-urlencode "assertion=" | head -c 350; echo
echo "=== T2: partner token (jwt-bearer, user_key sign) ==="
curl -s --max-time 12 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/x-www-form-urlencoded" --data-urlencode "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer" --data-urlencode "assertion=" | head -c 350
