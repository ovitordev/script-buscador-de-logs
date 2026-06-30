# Zimbra Log Search Script

Shell Script desenvolvido para automatizar a busca de logs de e-mails em servidores Zimbra.

## Descrição

Este script solicita o endereço de e-mail do remetente e uma data de referência, ajusta automaticamente a data utilizada na pesquisa e realiza a busca nos arquivos de log compactados do servidor.

Os resultados exibem informações relevantes das mensagens encontradas, como:

- Data e horário
- Remetente
- Destinatário
- Assunto

## Tecnologias

- Bash
- GNU grep
- zcat
- Linux
- Zimbra

## Como utilizar

Execute o script:

```bash
chmod +x busca-logs.sh
./busca-logs.sh
```

Informe:

- E-mail do remetente
- Data no formato `AAAAMMDD`

O script realizará automaticamente a pesquisa nos logs do servidor.

## Observações

Este projeto foi desenvolvido para uso interno em ambiente Zimbra e possui dependências específicas da infraestrutura onde é executado.

## Configuração

O script foi desenvolvido para um ambiente com Zimbra e utiliza o caminho de logs configurado na infraestrutura onde foi criado.

Caso seja utilizado em outro ambiente, ajuste a linha responsável pela leitura dos arquivos de log conforme a estrutura do servidor.

Exemplo:

```bash
zcat /caminho/para/os/logs/*.gz
```

## Exemplo de execução

```text
$ ./busca-logs.sh

Digite o e-mail do remetente (from):
teste@empresa.com

Digite a data da busca (Formato: AAAAMMDD - Ex: 20260602):
20260602

Buscando logs na tela para o e-mail: teste@empresa.com na data: 20260602...
---------------------------

Jun 03 10:15:42 from=<teste@empresa.com> to=<usuario@empresa.com> Subject: Teste de envio

---------------------------
Busca finalizada.
```
