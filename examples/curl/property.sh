#!/usr/bin/env bash
# LaEncontre Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/laencontre/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.laencontre.com.pe/inmueble/64ef-ab3e-1a1ad10-56bb4fe8e7c3-755f
