#!/usr/bin/env bash
set -euo pipefail

qr_img="${1:?Usage: $0 <qr-image-path>}"
uri="$(zbarimg -q --raw "$qr_img" | tr -d '\r\n')"
[[ "$uri" == oktaverify://* ]] || { echo "Expected oktaverify:// URI, got: $uri" >&2; exit 1; }

# Extract user label from authority and query params (t, f, s)
label="${uri#oktaverify://}"; label="${label%%/*}"
query="${uri#*\?}"
declare -A p
IFS='&' read -ra kv <<< "$query"
for pair in "${kv[@]}"; do p["${pair%%=*}"]="${pair#*=}"; done

token="${p[t]:?Missing t param}"
auth_id="${p[f]:?Missing f param}"
base_url="${p[s]:?Missing s param}"
base_url="${base_url//%3A/:}"; base_url="${base_url//%2F//}"
host="${base_url#https://}"

# Fetch last RSA signing key (kid, n) from org JWKS
jwks="$(curl -fsSL "$base_url/oauth2/v1/keys")"
kid="$(jq -r '.keys[-1].kid' <<< "$jwks")"
mod_n="$(jq -r '.keys[-1].n' <<< "$jwks")"

# Build enrollment payload with jq
body="$(jq -n \
  --arg aid "$auth_id" \
  --arg kid "$kid" \
  --arg mod_n "$mod_n" \
  '{
    authenticatorId: $aid,
    key: "okta_verify",
    methods: [{type: "totp", isFipsCompliant: true, supportUserVerification: false}],
    device: {
      displayName: "pass-otp",
      platform: "ANDROID",
      osVersion: "25",
      manufacturer: "unknown",
      model: "Linux",
      clientInstanceBundleId: "com.okta.android.auth",
      clientInstanceVersion: "7.17.1",
      clientInstanceDeviceSdkVersion: "DeviceSDK 0.19.0",
      clientInstanceKey: {
        kty: "RSA", alg: "RS256", use: "sig", e: "AQAB\n",
        kid: $kid, n: $mod_n,
        "okta:kpr": "SOFTWARE", "okta:isFipsCompliant": true
      }
    }
  }')"

echo $body

# Exchange OTDT token for TOTP sharedSecret
resp="$(curl -fsSL -X POST "$base_url/idp/authenticators" \
  -H "Accept: application/json; charset=UTF-8" \
  -H "Content-Type: application/json; charset=UTF-8" \
  -H "Authorization: OTDT $token" \
  --data "$body")"

secret="$(jq -r '.. | .sharedSecret? // empty' <<< "$resp" | head -n1)"
[[ -n "$secret" ]] || { echo "No sharedSecret returned:" >&2; jq . <<< "$resp" >&2; exit 1; }

echo "otpauth://totp/Okta:${label}?secret=${secret}&issuer=${host}&digits=6&period=30" 
# | pass otp insert ORG/USR
