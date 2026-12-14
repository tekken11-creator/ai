#!/bin/bash
JWT=""
echo "=== CAMBRIDGE partner oauth2 token (JWT sign) ==="
curl -s --max-time 12 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/json" -d "{\"jwt\":\"eyJhbGciOiAiSFMyNTYiLCAidHlwIjogIkpXVCJ9.eyJpc3MiOiAiQmVPbmUiLCAic3ViIjogImEyMTA3MTc2NzUxNjRiYzVhM2RlMzRmMzBkOGUwOGUwNlo1aHlGU0pmYUI0dERVMSIsICJpYXQiOiAxNzk3MjIwODA2fQ.RGFxfaNRaDb50Yy4YdCxNvJAL_L6U1TmfMtH6WWLY_s\"}" | head -c 300; echo
echo "=== CAMBRIDGE partner oauth2 token (client_credentials) ==="
curl -s --max-time 12 -X POST "https://cambridgelink.com/api/partner/oauth2/token" -H "Content-Type: application/x-www-form-urlencoded" -d "grant_type=client_credentials&client_id=BeOne&client_secret=a210717675164bc5a3de34f30d8e08e06Z5hyFSJfaB4tDU1&user_name=266275_API_User&user_key=c7fb8fa38cc54bbeaf49d6a890652ac0ON4JAVW-D7IFpt3Y" | head -c 300
