#!/bin/bash
ARCHIVO="contrato_proveedor_2025.pdf"
HASH_ORIGINAL=$(sha256sum $ARCHIVO | awk '{print $1}')
echo "[ANTES] SHA-256: $HASH_ORIGINAL"
echo "X" >> $ARCHIVO
HASH_MODIFICADO=$(sha256sum $ARCHIVO | awk '{print $1}')
echo "[DESPUÉS] SHA-256: $HASH_MODIFICADO"
if [ "$HASH_ORIGINAL" != "$HASH_MODIFICADO" ]; then
  echo "[!] ALERTA: El documento ha sido MODIFICADO. Integridad comprometida."
else
  echo "[OK] Documento íntegro."
fi