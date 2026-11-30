# Spec — CIA: Geonat (publicação em produção)

- **Status:** Rascunho
- **Solicitante(s):** Elias Froehlich (direcionamento técnico) [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Responsável técnico:** Sandro Leal [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Criada em / última atualização:** 2026-11-30 / 2026-11-30

## 1. Objetivo de negócio
Colocar o Geonat em produção, definido como prioridade absoluta da frente. O objetivo de negócio do app não foi detalhado (ver D-03). [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 2. Consumidores
| Consumidor | Tipo (dashboard/relatório/API/modelo) | Usuários |
|---|---|---|
| Geonat — versão Latam | Aplicativo | Lucas (relatou o problema de acesso); demais não informados [fonte: 2026-11-30_sync-tecnica-celula-analitica] |

## 3. Fontes de dados
| Sistema / origem | Objeto (tabela, API, arquivo) | Forma de acesso | Observações |
|---|---|---|---|
| Não informado | Tabelas e materialized views com sufixo `V2` | Pipelines na esteira oficial | Testadas localmente pelo Elias [fonte: 2026-11-30_sync-tecnica-celula-analitica] |

## 4. Modelo de saída
- **Granularidade:** não informada.
- **Camada / destino:** tabelas e materialized views do Geonat sem o sufixo `V2` após a validação em testes. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

| Campo | Tipo | Descrição | Origem / regra |
|---|---|---|---|

## 5. Regras de negócio e cálculos
- RN-01: após confirmar o funcionamento em testes, remover o sufixo `V2` das tabelas e MVs e reprocessar as pipelines na esteira oficial. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 6. Frequência, SLA e volumetria
- **Atualização:** não informada.
- **Disponível até:** não informado.
- **Histórico / carga inicial:** reprocessamento das pipelines na esteira oficial. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Volume estimado:** não informado.

## 7. Qualidade de dados
- Checks: não definidos.

## 8. Segurança e LGPD
- Dados pessoais/sensíveis: não informado.
- Quem pode acessar: grupo a definir entre Gescon e Gesc Espanac (ver D-01). [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 9. Fora de escopo
- 

## 10. Dúvidas em aberto
| # | Dúvida | Para quem | Status | Resposta [fonte] |
|---|---|---|---|---|
| D-01 | Qual é o grupo de acesso correto para a versão Latam: Gescon ou Gesc Espanac? | Elias / Lucas | Aberta (T-0011) | |
| D-02 | Quem executa a remoção do `V2` e o reprocessamento? Qual é o prazo para a produção? | Elias | Aberta (T-0008) | |
| D-03 | Objetivo de negócio, consumidores, SLA e checks de qualidade | A definir | Aberta | |

## Histórico
| Data | Alteração | Fonte |
|---|---|---|
| 2026-11-30 | Criação | 2026-11-30_sync-tecnica-celula-analitica |
