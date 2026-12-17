#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
node -e "const d=JSON.parse(require('fs').readFileSync('public/data.json','utf8')); if(!d.updatedAt||!d.totals||!Array.isArray(d.platforms)) throw new Error('data.json incompleto'); console.log('data.json válido:', d.updatedAt)"
git add public/data.json
if git diff --cached --quiet; then
  echo "Nenhuma mudança em public/data.json."
  exit 0
fi
git commit -m "Atualiza métricas $(date +%F-%H%M)"
git push origin main
echo "Atualização enviada. O Render fará deploy automático."
