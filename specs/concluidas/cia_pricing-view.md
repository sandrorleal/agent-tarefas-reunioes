# Spec — CIA: Pricing View (carga e deploy)

- **Status:** Encerrada (Fora do meu escopo)
- **Solicitante(s):** não informado
- **Responsável técnico:** Thiago Baptista (desenvolvimento); Sandro Leal (verificação de acesso) [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Criada em / última atualização:** 2026-11-30 / 2026-11-30

## 1. Objetivo de negócio
Não informado na reunião. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 2. Consumidores
| Consumidor | Tipo (dashboard/relatório/API/modelo) | Usuários |
|---|---|---|
| Pricing View | Aplicativo | Não informados |

## 3. Fontes de dados
| Sistema / origem | Objeto (tabela, API, arquivo) | Forma de acesso | Observações |
|---|---|---|---|
| Não informado | — | Job | Rodou em modo full por 3 dias após o deploy (Thiago + Aline) [fonte: 2026-11-30_sync-tecnica-celula-analitica] |

## 4. Modelo de saída
- **Granularidade:** não informada.
- **Camada / destino:** não informado.

| Campo | Tipo | Descrição | Origem / regra |
|---|---|---|---|

## 5. Regras de negócio e cálculos
- RN-01: não alterar manualmente os parâmetros do job após o deploy em produção. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- RN-02: nas próximas versões, versionar a DDL com drop e recriação da tabela. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- RN-03: a carga é condicional à existência prévia de registros na tabela (contagem de linhas). Faz full quando vazia e incremental quando já há dados. Detalhe a confirmar em D-02. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 6. Frequência, SLA e volumetria
- **Atualização:** hoje em modo full; foi pedida a mudança para incremental. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Disponível até:** não informado.
- **Histórico / carga inicial:** carga full já executada (3 dias).
- **Volume estimado:** não informado.

## 7. Qualidade de dados
- Checks: não definidos.

## 8. Segurança e LGPD
- Dados pessoais/sensíveis: não informado.
- Quem pode acessar: o job falhava em dev por divergência de políticas IAM/instance profile. O padrão ML Engineer foi validado em produção, e as políticas foram criadas pela Aline. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- A homologação/acordo de release vai para o Elias, e não para a Larissa. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 9. Fora de escopo
- 

## 10. Dúvidas em aberto
| # | Dúvida | Para quem | Status | Resposta [fonte] |
|---|---|---|---|---|
| D-01 | Como a versão atual passa para incremental sem alterar os parâmetros do job manualmente? Só em uma nova versão? | Elias / Thiago | Aberta (T-0019) | |
| D-02 | A regra exata da carga condicional (limiar da contagem, comportamento do drop) foi confirmada? | Thiago | Aberta (T-0019) | |
| D-03 | Quem envia o link de acesso para a verificação de permissão? | Thiago | Aberta (T-0010) | |
| D-04 | Como o IAM em dev fica alinhado ao padrão ML Engineer de produção? | Elias / Aline | Aberta (T-0014) | |

## Histórico
| Data | Alteração | Fonte |
|---|---|---|
| 2026-11-30 | Criação | 2026-11-30_sync-tecnica-celula-analitica |
| 2026-11-30 | Encerrada: Fora do meu escopo | usuário |
