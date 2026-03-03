#!/bin/bash

LOG_FILE="compilacao.log"

echo "--- Iniciando Build: $(date) ---" | tee $LOG_FILE

make clean 2>&1 | tee -a $LOG_FILE
make 2>&1 | tee -a $LOG_FILE

MAKE_RET=${PIPESTATUS[0]}

chmod +x context.sh
./context.sh

if [ $MAKE_RET -eq 0 ]; then
    echo -e "\n[OK] Build concluido. Rodando OpgOS..." | tee -a $LOG_FILE
    # Usando o arquivo de imagem completo
    qemu-system-x86_64 -drive format=raw,file=OpgOS.bin
else
    echo -e "\n[ERRO] Falha na compilação." | tee -a $LOG_FILE
fi