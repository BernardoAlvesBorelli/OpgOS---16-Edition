#!/bin/bash

OUTPUT="projeto_contexto.txt"

echo "--- CONTEXTO DO PROJETO OpgOS ---" > $OUTPUT
echo "Gerado em: $(date)" >> $OUTPUT
echo -e "=================================\n" >> $OUTPUT

# Busca recursiva por .asm, Makefile e .sh (excluindo o próprio output)
find . -type f \( -name "*.asm" -o -name "Makefile" -o -name "*.sh" \) ! -name "$OUTPUT" | while read -r file; do
    echo "ARQUIVO: $file" >> $OUTPUT
    echo "---------------------------------" >> $OUTPUT
    cat "$file" >> $OUTPUT
    echo -e "\n\n" >> $OUTPUT
done

echo "Contexto gerado com sucesso em $OUTPUT"