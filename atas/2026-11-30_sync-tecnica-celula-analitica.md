# Ata — Sync Técnica Célula Analítica (CIA)

- **Data:** 2026-11-30
- **Participantes (convidados):** Elias Froehlich, Sandro Leal, Thiago Baptista, Aline Neves Franca, Danielle Arins, Marcelo Roque de Campos, Diogo Pagnot Goncalves
- **Área / sistema:** Célula Analítica — Geonat, GSP, Finanças 360, Pricing View, Marcas e Produtos, Samaúna Finanças, Cognates
- **Arquivo de origem:** `processadas/[CIA] Sync Técnica - Célula Analítica - 2026_11_30 11_23 GMT-03_00 - Anotações do Gemini.md` (anotações automáticas do Gemini)

## Contexto
Sync técnico semanal da célula: acesso e publicação do Geonat em produção, cronograma do GSP, deploys de Finanças 360 e Pricing View e pendências de outras frentes.

## Decisões
- **GSP:** refatoração e deploy adiados para o próximo ano, para evitar reprocessamento, custos e risco de quebrar o processo atual.
- **Pricing View:** as próximas versões terão versionamento de DDL com drop/recriação da tabela e carga condicional baseada na existência prévia de registros (contagem de linhas). Os parâmetros do job não devem ser alterados manualmente após o deploy.
- **Aprovações de release:** pedidos de acordo/homologação de apps que não são do Bruno (ex.: Pricing View) vão direto para o Elias, e não para a Larissa.
- **Geonat:** prioridade absoluta é colocar em produção. O Sandro deve focar só na pipeline do Geonat.

## Requisitos de dados levantados
- **Geonat:** solução testada localmente com tabelas e materialized views com sufixo `V2`. Após confirmação em testes, o sufixo `V2` será removido e as pipelines reprocessadas na esteira oficial.
- **Geonat (acesso):** telas da versão Latam abrem fora do padrão para o Lucas. O grupo de acesso correto ainda está indefinido (Gescon ou Gesc Espanac).
- **Geonat (ambiente local):** usar a extensão Gemini Code Assist no VS Code com a conta Natura. Nos arquivos de configuração, trocar a referência `cloud.md` por `agents.md`. O Elias já compartilhou a estrutura com o SPC e a base de conhecimento atualizada.
- **Finanças 360:** as materialized views criadas pelo Gold usam funções de segurança que a esteira cria por último. Opções em discussão: dois PRs separados, ou criar o schema sem permissão pública com acesso restrito por grupo, o que tornaria a função dispensável.
- **Marcas e Produtos (V0):** sem pendências técnicas, exceto os dados de faturamento em produção e o teste de acesso à Maia (apontada para produção por falta de créditos em dev). O acesso às tabelas do T360 exige chamado para os grupos corretos (ex.: cors product), a confirmar com Ricardinho ou Vitor.
- **Pricing View:** rodou em modo full por 3 dias após o deploy (Thiago + Aline). Foi pedida a mudança para incremental. O job falhava em dev por divergência de IAM/instance profile; o padrão ML Engineer foi validado em produção.
- **Faturamento (Dani):** trabalho limitado por falta de dados nas tabelas correspondentes.

## Ações
| Ação | Responsável | Prazo | Tarefa |
|---|---|---|---|
| Configurar Gemini Code Assist no VS Code (conta Natura) e trocar `cloud.md` → `agents.md` | Sandro | — | T-0007 |
| Publicar a pipeline do Geonat em produção | Sandro | — | T-0008 |
| Participar da reunião do GSP: questionar a data de 15/12 e os deploys parados | Sandro | — | T-0009 |
| Verificar a permissão de acesso ao Pricing View após o envio do link | Sandro | — | T-0010 |
| Reunião com o Lucas sobre acesso/comportamento do Geonat | Elias | 2026-11-30 (tarde) | T-0011 |
| Atualizar os materiais de Cognates no Drive | Elias | — | T-0012 |
| Cobrar o Vitor sobre regras e status do Samaúna Finanças | Elias | 2026-11-30 (tarde) | T-0013 |
| Conversar com a Aline sobre o problema do Git (pendência do Thiago) | Elias | — | T-0014 |
| Enviar a referência do repositório Gold ao Elias (views e funções de segurança do F360) | Thiago | — | T-0015 |
| Validar a ordem de execução da função de segurança e alinhar com o Alexandre | Thiago | — | T-0016 |
| Pedir acesso aos grupos de uso das tabelas do 360 e da Maia | Thiago | — | T-0017 |
| Enviar os e-mails de homologação ao Elias (apps que não são do Bruno) | Thiago | — | T-0018 |

## Dúvidas em aberto
- Geonat: qual é o grupo de acesso correto, Gescon ou Gesc Espanac? (T-0011)
- Geonat: quem executa a remoção do sufixo `V2` e o reprocessamento na esteira oficial? Há prazo para a produção? (T-0008)
- GSP: a data de 15/12 se mantém após o adiamento para o próximo ano? (T-0009)
- Finanças 360: dois PRs ou schema sem permissão pública (função de segurança dispensável)? (T-0016)
- Pricing View: como a versão atual passa para incremental, já que a orientação é não alterar parâmetros do job manualmente? (T-0019)
- Pricing View: quem envia o link de acesso? (T-0010)
- Uma demanda emergencial de um app de logística, com envolvimento da diretoria, pode ser direcionada ao Thiago. Sem detalhes nem ação definida.
