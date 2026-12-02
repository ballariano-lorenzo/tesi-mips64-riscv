#!/usr/bin/env bash
# Verifica locale di EduMIPS64 + estensione RISC-V.
# Uso: ./verifica_locale.sh /percorso/riscv_cumulativa.patch /percorso/cartella_con_p7
# Requisiti: git, JDK 17, connessione a Internet (Gradle scarica le dipendenze).
set -euo pipefail
PATCH="$(realpath "$1")"
PROGS="$(realpath "${2:-.}")"
WORK="${WORK:-$HOME/tesi-verifica}"

mkdir -p "$WORK" && cd "$WORK"
[ -d edumips64 ] || git clone https://github.com/EduMIPS64/edumips64.git
cd edumips64
git checkout -f v1.4.0
git clean -fdq
git apply --check "$PATCH"
git apply "$PATCH"
git status --short | wc -l

echo "== 1. Suite di test completa (originale + nuovi) =="
./gradlew test --console=plain

echo "== 2. Jar senza documentazione =="
./gradlew noHelpJar --console=plain
JAR="$(ls out/edumips64-*-nohelp.jar | head -1)"
echo "Jar: $JAR"

echo "== 3. Shell: MIPS64 (predefinito) =="
printf 'load %s/p7_mips.s\nrun\nshow registers\nexit\n' "$PROGS" \
  | java -jar "$JAR" --headless --no-banner

echo "== 4. Shell: RISC-V con --isa =="
printf 'load %s/p7_riscv.s\nrun\nshow registers\nexit\n' "$PROGS" \
  | java -jar "$JAR" --headless --no-banner --isa riscv64

echo "== 5. Shell: cambio ISA con il comando isa =="
printf 'isa\nisa riscv64\nisa\nload %s/p7_riscv.s\nrun\nshow registers\nisa mips64\nisa\nisa arm\nexit\n' "$PROGS" \
  | java -jar "$JAR" --headless --no-banner

echo "Fatto. Report dei test: out/reports/tests/test/index.html"
