#!/bin/bash

LOG_FILE="compilacao.log"

# Limpa o log e adiciona o cabeçalho inicial
echo "--- Iniciando Build: $(date) ---" | tee $LOG_FILE

# Executa o make clean (2>&1 junta erros e saída padrão, tee mostra e grava)
make clean 2>&1 | tee -a $LOG_FILE

# Executa o make
# Usamos tee -a para anexar ao log sem apagar o que o 'clean' fez
make 2>&1 | tee -a $LOG_FILE

# Captura o retorno do comando 'make' especificamente
MAKE_RET=${PIPESTATUS[0]}

# Independente de erro, executa o context.sh
chmod +x context.sh
./context.sh

if [ $MAKE_RET -eq 0 ]; then
    echo -e "\n[OK] Compilação bem sucedida! Iniciando QEMU..." | tee -a $LOG_FILE
    qemu-system-x86_64 -drive format=raw,file=bootloader.bin
else
    echo -e "\n[ERRO] Falha na compilação. Verifique as mensagens acima." | tee -a $LOG_FILE
fi