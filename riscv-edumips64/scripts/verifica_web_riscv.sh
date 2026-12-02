#!/usr/bin/env bash
# Costruisce l'interfaccia web di EduMIPS64 con l'estensione RISC-V e prova il selettore dell'ISA.
# Uso: ./verifica_web_riscv.sh /percorso/riscv_cumulativa.patch /percorso/riscv_web.patch
# Requisiti: git, JDK 17, Node.js 20+ con npm, connessione a Internet.
# Il log completo finisce in $WORK/edumips64/out/verifica_web_riscv.log.
set -euo pipefail
P1="$(realpath "$1")"; P2="$(realpath "$2")"
WORK="${WORK:-$HOME/tesi-verifica}"
mkdir -p "$WORK" && cd "$WORK"
[ -d edumips64 ] || git clone https://github.com/EduMIPS64/edumips64.git
cd edumips64
git checkout -f v1.4.0 && git clean -fdq
git apply "$P1" && git apply "$P2"
mkdir -p out
{
  echo "== 1. Test Java (core + RISC-V) =="
  ./gradlew test --console=plain
  echo "== 2. Build web (GWT + webpack; senza documentazione, che richiede Python 3.12) =="
  ./gradlew war assembleWebApp --console=plain
  npm ci
  npm run build
  echo "== 3. Test Playwright dell'ISA =="
  npx playwright install chromium
  (cd out/web && python3 -m http.server 8080 >/dev/null 2>&1 & echo $! > ../server.pid)
  sleep 2
  npx playwright test riscv-isa --reporter=line || echo "TEST PLAYWRIGHT FALLITI"
  kill "$(cat out/server.pid)" || true
} 2>&1 | tee out/verifica_web_riscv.log
echo "Per provarlo a mano: cd $WORK/edumips64/out/web && python3 -m http.server 8080, poi apri http://localhost:8080"
