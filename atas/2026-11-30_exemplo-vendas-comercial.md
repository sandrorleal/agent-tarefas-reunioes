# Ata — Indicadores de vendas (EXEMPLO)

- **Data:** 2026-11-30
- **Participantes:** Ana (Comercial), Bruno (Controladoria), Engenharia de Dados
- **Área / sistema:** Comercial / ERP
- **Arquivo de origem:** `processadas/2026-11-30_exemplo-vendas-comercial.md`

## Contexto
O relatório semanal de vendas por região é montado manualmente no Excel. O Comercial quer um painel com atualização diária.

## Decisões
- Granularidade: dia × região × vendedor.
- Venda conta apenas quando faturada; pedidos cancelados ficam de fora; valor líquido sem impostos (Controladoria).
- Dados disponíveis até 07h (reunião comercial diária às 08h).
- Nome do vendedor pode aparecer; CPF não.

## Requisitos de dados levantados
- Pedidos: ERP, tabela de pedidos.
- Clientes e região: ERP, cadastro de clientes.
- Meta mensal: planilha mantida pela Carla.

## Ações
| Ação | Responsável | Prazo | Tarefa |
|---|---|---|---|
| Enviar planilha de metas | Carla (via Ana) | 2026-12-02 | T-0002 |
| Definir profundidade do histórico com a diretoria | Ana | — | T-0003 |
| Escrever especificação | Engenharia de Dados | 2026-12-03 | T-0001 |
| Validar especificação com Comercial e Controladoria | Ana, Bruno | 2026-12-04 | T-0004 |

## Dúvidas em aberto
- Quanto histórico carregar?
- Formato, granularidade e frequência de atualização da planilha de metas (meta por região? por vendedor?).
- A data de referência da venda é a do pedido ou a do faturamento?
