# Spec — Comercial: Vendas por região (EXEMPLO)

- **Status:** Encerrada (Encerrada pelo usuário)
- **Solicitante(s):** Ana (Comercial), Bruno (Controladoria)
- **Responsável técnico:** Engenharia de Dados
- **Criada em / última atualização:** 2026-11-30 / 2026-11-30

## 1. Objetivo de negócio
Substituir o relatório manual semanal de vendas por região (Excel) por um painel com atualização diária, usado na reunião comercial das 08h. [fonte: 2026-11-30_exemplo-vendas-comercial]

## 2. Consumidores
| Consumidor | Tipo | Usuários |
|---|---|---|
| Painel de vendas diário | Dashboard | Comercial, Controladoria |

## 3. Fontes de dados
| Sistema / origem | Objeto | Forma de acesso | Observações |
|---|---|---|---|
| ERP | Tabela de pedidos | A definir | Nome físico da tabela a levantar |
| ERP | Cadastro de clientes (inclui região) | A definir | |
| Planilha de metas | Planilha mantida pela Carla | A definir | Chega até 2026-12-02 |

## 4. Modelo de saída
- **Granularidade:** uma linha por dia × região × vendedor. [fonte: 2026-11-30_exemplo-vendas-comercial]
- **Camada / destino:** a definir.

| Campo | Tipo | Descrição | Origem / regra |
|---|---|---|---|
| data_referencia | date | Data da venda | ver dúvida #3 |
| regiao | string | Região do cliente | ERP.clientes |
| vendedor_nome | string | Nome do vendedor | ERP; sem CPF (RN-04) |
| valor_liquido | decimal | Vendas faturadas sem impostos | RN-01..03 |
| meta_mes | decimal | Meta do mês | Planilha de metas; ver dúvida #2 |

## 5. Regras de negócio e cálculos
- RN-01: só considerar pedidos faturados. [fonte: 2026-11-30_exemplo-vendas-comercial]
- RN-02: excluir pedidos cancelados. [fonte: 2026-11-30_exemplo-vendas-comercial]
- RN-03: valor líquido, sem impostos. [fonte: 2026-11-30_exemplo-vendas-comercial]
- RN-04: não expor CPF do vendedor. [fonte: 2026-11-30_exemplo-vendas-comercial]

## 6. Frequência, SLA e volumetria
- **Atualização:** diária.
- **Disponível até:** 07h. [fonte: 2026-11-30_exemplo-vendas-comercial]
- **Histórico / carga inicial:** em aberto (dúvida #1).
- **Volume estimado:** a levantar.

## 7. Qualidade de dados
- Reconciliação do total líquido faturado com o relatório da Controladoria (sugestão — validar).

## 8. Segurança e LGPD
- Dados pessoais: nome do vendedor (permitido); CPF proibido.
- Quem pode acessar: a definir.

## 9. Fora de escopo
- 

## 10. Dúvidas em aberto
| # | Dúvida | Para quem | Status | Resposta [fonte] |
|---|---|---|---|---|
| 1 | Quanto histórico carregar? | Ana (diretoria) | Aberta | |
| 2 | Granularidade da meta (região, vendedor, ambos?) | Ana / Carla | Aberta | |
| 3 | Data de referência: pedido ou faturamento? | Bruno | Aberta | |

## Histórico
| Data | Alteração | Fonte |
|---|---|---|
| 2026-11-30 | Criação do rascunho | 2026-11-30_exemplo-vendas-comercial |
| 2026-11-30 | Encerrada: Encerrada pelo usuário | usuário |
