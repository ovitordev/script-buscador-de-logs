#!/bin/bash

# Solicita o endereço de e-mail do remetente
echo ""
echo "Digite o e-mail do remetente (from):"
read email

# Pergunta a data no formato AAAAMMDD
echo ""
echo "Digite a data da busca (Formato: AAAAMMDD - Ex: 20260602):"
read data

# Ajusta a data (+1 dia) devido à forma como os logs são armazenados
data_ajustada=$(date -d "$data + 1 day" +%Y%m%d)

echo ""
echo "Buscando logs na tela para o e-mail: $email na data: $data..."
echo "---------------------------"
echo ""

# Pesquisa nos arquivos compactados e exibe remetente, destinatário e assunto
zcat /caminho/para/os/logs*$data_ajustada*.gz | grep "from=<*$email*>" | grep 'Subject:'

echo ""
echo "---------------------------"
echo "Busca finalizada."
echo "