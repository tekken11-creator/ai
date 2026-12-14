#!/bin/bash
# Read-only validity test semua FX partner kred — dari egress bastion
echo "=== 1. CAMBRIDGE (prod: 266275) ==="
curl -s --max-time 12 -X POST "https://cambridgelink.com/api/authenticate" -H "Content-Type: application/json" -d '{"partnerId":"BeOne","userId":"266275","partnerKey":"a210717675164bc5a3de34f30d8e08e06Z5hyFSJfaB4tDU1","userKey":"c7fb8fa38cc54bbeaf49d6a890652ac0ON4JAVW-D7IFpt3Y"}' | head -c 300; echo
echo "=== 2. CURRENCYCLOUD (devapi — kred test ada) ==="
curl -s --max-time 12 -X POST "https://devapi.currencycloud.com/v2/authenticate/api" -d "login_id=mohan.prabuoo7t%40gmail.com&api_key=dcff320905a96d721d317361f6a35b2769845334c9857f7808489e452e00662f" | head -c 250; echo
echo "=== 3. TRANSWAP prod ==="
curl -s --max-time 12 -X POST "https://api.transwap.live/oauth/token" -H "Content-Type: application/x-www-form-urlencoded" -d "grant_type=client_credentials&client_id=f253db23-1669-45d5-9978-7c62e41461fa&client_secret=sImktx/J9pQnLbkfpNposQ1tgFQJXStZLCBSa9ss8LNNeO4wHscs4JPp7wFT2T9/qis=" | head -c 250; echo
echo "=== 4. NIUM/INSTAREM test ==="
curl -s --max-time 12 -X POST "https://api-test.instarem.com:4803/api/v2/authenticate" -H "Content-Type: application/json" -d '{"client_id":"253685Hkll6JuJt804668rkelxTk$JK","client_secret":"5dfe3ef0-f50f-11eb-9b53-9113a7ed38fe"}' | head -c 250; echo
echo "=== 5. MONEYCORP sandbox ==="
curl -s --max-time 12 "https://sandbox-corpapi.moneycorp.com/oauth/token" -X POST -d "grant_type=client_credentials&client_id=fairexpayApi" -u "fairexpayApi:4B764E4952453072613042666F54486A45444C71596D367A3569553D" | head -c 250; echo
echo "=== 6. RAZORPAY live (basic auth — GET payments count only) ==="
curl -s --max-time 12 -u "rzp_live_9kjHzAzkosAuUl:y1xlrlompimDYLXCB2mli5ET" "https://api.razorpay.com/v1/payments?count=1" | head -c 250; echo
echo "=== 7. PAYU prod (verify api — POST echo) ==="
curl -s --max-time 12 -X POST "https://info.payu.in/merchant/postservice.php?form=2" -d "key=Ke0fnF&command=check_payment" | head -c 200; echo
echo "=== 8. SIGNZY prod token check ==="
curl -s --max-time 12 "https://api.signzy.com/api/v2/patron/auth" -X POST -H "Content-Type: application/json" -d '{"patronEmail":"","password":"XrHeX4i7Ax84PGzuCktM"}' | head -c 200; echo
echo "DONE"
