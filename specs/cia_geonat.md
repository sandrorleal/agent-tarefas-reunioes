# Spec — CIA: Geonat (publicação em produção)

- **Status:** Rascunho
- **Solicitante(s):** Elias Froehlich (direcionamento técnico) [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Responsável técnico:** Sandro Leal [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Criada em / última atualização:** 2026-11-30 / 2026-11-30

## 1. Objetivo de negócio
Colocar o Geonat em produção, definido como prioridade absoluta da frente. O objetivo de negócio do app não foi detalhado (ver D-03). [fonte: 2026-11-30_sync-tecnica-celula-analitica]
A versão Latam é a que vai para produção, com meta de iniciar dezembro. [fonte: 2026-11-30_geospatial-map-filters-review]

## 2. Consumidores
| Consumidor | Tipo (dashboard/relatório/API/modelo) | Usuários |
|---|---|---|
| Geonat — versão Latam | Aplicativo | Lucas (relatou o problema de acesso); demais não informados [fonte: 2026-11-30_sync-tecnica-celula-analitica] |
| Geonat — versão Latam | Aplicativo | Lista inicial: diretoria e área de excelência (Brasil e outros países). Demais via chamado. [fonte: 2026-11-30_geospatial-map-filters-review] |

## 3. Fontes de dados
| Sistema / origem | Objeto (tabela, API, arquivo) | Forma de acesso | Observações |
|---|---|---|---|
| Não informado | Tabelas e materialized views com sufixo `V2` | Pipelines na esteira oficial | Testadas localmente pelo Elias [fonte: 2026-11-30_sync-tecnica-celula-analitica] |
| IBGE | Pesquisa de Orçamento Familiar (renda média, aluguel) | Não informado | Nova versão divulgada na sexta; checar se mudaram as versões dos dados (T-0023) [fonte: 2026-11-30_geospatial-map-filters-review] |

## 4. Modelo de saída
- **Granularidade:** não informada.
- **Camada / destino:** tabelas e materialized views do Geonat sem o sufixo `V2` após a validação em testes. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Níveis do mapa:** mercado → GV → setor → município. [fonte: 2026-11-30_geospatial-map-filters-review]

| Campo | Tipo | Descrição | Origem / regra |
|---|---|---|---|

## 5. Regras de negócio e cálculos
- RN-01: após confirmar o funcionamento em testes, remover o sufixo `V2` das tabelas e MVs e reprocessar as pipelines na esteira oficial. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- RN-02: a camada de limites de município só aparece no nível município. Nos demais níveis, o contorno principal é o da GV ou do setor. Sobe com a versão Latam (T-0025). [fonte: 2026-11-30_geospatial-map-filters-review]
- RN-03: o painel de KPIs ajusta o tamanho à configuração de tela e tem opção de esconder/mostrar; os KPIs grandes são reduzidos. Sobe com a versão Latam (T-0025). [fonte: 2026-11-30_geospatial-map-filters-review]
- RN-04: após a versão Latam, novas demandas são entregues em pacotes pequenos (ex.: cinco tópicos), testadas e subidas continuamente. Feedback dos usuários centralizado no Leonardo. [fonte: 2026-11-30_geospatial-map-filters-review]

## 6. Frequência, SLA e volumetria
- **Atualização:** não informada.
- **Disponível até:** meta de iniciar dezembro com a versão Latam em produção. [fonte: 2026-11-30_geospatial-map-filters-review]
- **Histórico / carga inicial:** reprocessamento das pipelines na esteira oficial. [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Volume estimado:** não informado.

## 7. Qualidade de dados
- Checks: em finalização pelo Sandro nesta semana, junto com a documentação (T-0024). Detalhes dos checks não informados. [fonte: 2026-11-30_geospatial-map-filters-review]

## 8. Segurança e LGPD
- Dados pessoais/sensíveis: o app expõe dados de receita da Natura. Um terceiro com acesso ao workspace de produção viu esses dados, o que gerou cobrança. [fonte: 2026-11-30_geospatial-map-filters-review]
- Quem pode acessar: ~~grupo a definir entre Gescon e Gesc Espanac (ver D-01)~~ [fonte: 2026-11-30_sync-tecnica-celula-analitica]
  Hoje: "all account users" (qualquer usuário do Databricks). A partir da versão Latam: só membros de um grupo já configurado. Inclusão via chamado com texto padrão; aprovação em cerca de dois dias (T-0026, T-0027). [fonte: 2026-11-30_geospatial-map-filters-review]

## 9. Fora de escopo
- Evoluções de geomarketing (raio de atendimento, zona de influência, lat long, camada de e-commerce) e hub com módulos: ficam para depois da versão Latam em produção. [fonte: 2026-11-30_geospatial-map-filters-review]

## 10. Dúvidas em aberto
| # | Dúvida | Para quem | Status | Resposta [fonte] |
|---|---|---|---|---|
| D-01 | Qual é o grupo de acesso correto para a versão Latam: Gescon ou Gesc Espanac? | Elias / Lucas | Aberta (T-0026; T-0011 concluída em 2026-11-30) | Parcial: o acesso será por um grupo já configurado; o nome será enviado junto com o caminho do chamado [fonte: 2026-11-30_geospatial-map-filters-review] |
| D-02 | Quem executa a remoção do `V2` e o reprocessamento? Qual é o prazo para a produção? | Elias | Aberta (T-0008) | Parcial: meta de iniciar dezembro; quem executa segue sem resposta [fonte: 2026-11-30_geospatial-map-filters-review] |
| D-03 | Objetivo de negócio, consumidores, SLA e checks de qualidade | A definir | Aberta | Parcial: consumidores iniciais definidos (seção 2) [fonte: 2026-11-30_geospatial-map-filters-review] |
| D-04 | Quem é o "Speaker 2" responsável pelos ajustes visuais e pelo caminho do chamado? | Sandro | Resolvida | Speaker 2 = Elias [fonte: usuário 2026-11-30] |

## Histórico
| Data | Alteração | Fonte |
|---|---|---|
| 2026-11-30 | Criação | 2026-11-30_sync-tecnica-celula-analitica |
| 2026-11-30 | Consumidores, governança de acesso, RN-02 a RN-04, fonte IBGE, meta de produção, Data Quality; D-01 a D-03 com resposta parcial; nova D-04 | 2026-11-30_geospatial-map-filters-review |
| 2026-11-30 | D-04 resolvida: Speaker 2 = Elias (T-0025, T-0026) | usuário 2026-11-30 |
