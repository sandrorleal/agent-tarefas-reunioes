# Spec — CIA: Finanças 360 (deploy da camada de dados)

- **Status:** Encerrada (Fora do meu escopo)
- **Solicitante(s):** não informado
- **Responsável técnico:** Thiago Baptista [fonte: 2026-11-30_sync-tecnica-celula-analitica]
- **Criada em / última atualização:** 2026-11-30 / 2026-11-30

## 1. Objetivo de negócio
Não informado na reunião. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 2. Consumidores
| Consumidor | Tipo (dashboard/relatório/API/modelo) | Usuários |
|---|---|---|
| Finanças 360 | Não informado | Não informados |

## 3. Fontes de dados
| Sistema / origem | Objeto (tabela, API, arquivo) | Forma de acesso | Observações |
|---|---|---|---|
| Repositório Gold | Materialized views + funções de segurança | Esteira de deploy | As MVs dependem de funções de segurança que a esteira cria por último [fonte: 2026-11-30_sync-tecnica-celula-analitica] |

## 4. Modelo de saída
- **Granularidade:** não informada.
- **Camada / destino:** Gold (materialized views). [fonte: 2026-11-30_sync-tecnica-celula-analitica]

| Campo | Tipo | Descrição | Origem / regra |
|---|---|---|---|

## 5. Regras de negócio e cálculos
- RN-01: as funções de segurança precisam existir antes da criação das MVs que as usam. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 6. Frequência, SLA e volumetria
- **Atualização:** não informada.
- **Disponível até:** não informado.
- **Histórico / carga inicial:** não informado.
- **Volume estimado:** não informado.

## 7. Qualidade de dados
- Checks: não definidos.

## 8. Segurança e LGPD
- Dados pessoais/sensíveis: não informado.
- Quem pode acessar: há uma alternativa em avaliação, criar o schema sem permissão pública e restringir o acesso por grupo, o que tornaria a função de segurança dispensável. [fonte: 2026-11-30_sync-tecnica-celula-analitica]

## 9. Fora de escopo
- 

## 10. Dúvidas em aberto
| # | Dúvida | Para quem | Status | Resposta [fonte] |
|---|---|---|---|---|
| D-01 | Dois PRs separados (funções primeiro) ou schema sem permissão pública com acesso por grupo? | Elias / Alexandre Mid | Aberta (T-0016) | |

## Histórico
| Data | Alteração | Fonte |
|---|---|---|
| 2026-11-30 | Criação | 2026-11-30_sync-tecnica-celula-analitica |
| 2026-11-30 | Encerrada: Fora do meu escopo | usuário |
