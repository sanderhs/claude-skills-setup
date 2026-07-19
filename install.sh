#!/usr/bin/env bash
# Instala meus marketplaces + plugins do Claude Code (skills, comandos e agentes).
# Uso: ./install.sh
set -euo pipefail

echo "==> Adicionando marketplaces..."
claude plugin marketplace add https://github.com/affaan-m/ECC.git
claude plugin marketplace add thedotmack/claude-mem

echo "==> Instalando plugins..."
claude plugin install ecc@ecc
claude plugin install claude-mem@thedotmack

echo
echo "Pronto! Abra o Claude Code e rode /plugin para confirmar que ecc e claude-mem estão ativos."
echo "As skills (296 no total) vêm dentro dos plugins — não precisa instalar uma a uma."
