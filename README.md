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