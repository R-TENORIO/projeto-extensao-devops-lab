#!/usr/bin/env bash
cd "$(dirname "$0")/.."
OUT="evidencias/00-check-$(date +%F_%H%M).txt"; ok=0
{
echo "=== Verificação de ambiente - $(date) ==="
lsb_release -d
for cmd in docker git curl openssl; do
  if command -v "$cmd" >/dev/null; then echo "OK    $cmd: $($cmd --version 2>&1 | head -1)"; else echo "FALTA $cmd"; ok=1; fi
done
docker compose version >/dev/null 2>&1 && echo "OK    docker compose" || { echo "FALTA docker compose"; ok=1; }
docker info >/dev/null 2>&1 && echo "OK    docker sem sudo" || { echo "ALERTA docker exige sudo ou está parado"; ok=1; }
echo "RAM livre: $(free -h | awk '/Mem/{print $7}') | Disco livre: $(df -h / | awk 'NR==2{print $4}')"
} | tee "$OUT"
exit $ok
