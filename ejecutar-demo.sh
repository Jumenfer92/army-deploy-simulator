#!/usr/bin/env bash
# Demostracion automatica del simulador S.I.D.E.
set -euo pipefail
cd "$(dirname "$0")"

if [[ ! -x ./despliegue_tanques ]]; then
  export PATH="${PWD}/.toolchain/gnat-x86_64-linux-15.2.0-1/bin:${PATH}"
  make
fi

printf '9\n\n12\n\n13\n2\n3\n\n14\n\n0\n' | ./despliegue_tanques

if [[ -f informe_despliegue.txt ]]; then
  echo ""
  echo "=== informe_despliegue.txt ==="
  cat informe_despliegue.txt
fi
