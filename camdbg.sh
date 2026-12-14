#!/bin/bash
PJ="$1"
echo "--- POST partner token verbose ---"
curl -sv --max-time 15 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/x-www-form-urlencoded" --data-urlencode "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer" --data-urlencode "assertion=$PJ" 2>&1 | tail -15
