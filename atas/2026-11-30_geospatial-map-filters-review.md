# Ata — Geospatial Map Filters Review (Geonat)

- **Data:** 2026-11-30
- **Participantes (identificados pelo Wispr):** Sandro Leal, Leonardo Arroyo Santos, Lucas Alves, Speaker 2 e Speaker 3 (não identificados). O Elias é citado pelo nome na conversa ([13:31], [23:41], [28:40]), mas não aparece como falante identificado.
- **Área / sistema:** Geonat — versão Latam
- **Arquivo de origem:** `processadas/2026-11-30_geospatial-map-filters-review.md` (Notetaker do Wispr Flow)

> **Qualidade da transcrição:** a identificação de falantes não é confiável. O resumo atribui ações ao "Speaker 2",
> que não aparece na transcrição, e o "Speaker 3" reúne falas de pessoas diferentes. Em [01:49], uma fala rotulada
> "Sandro Leal" pergunta "Ele está aí, Sandro?". As ações de "Speaker 2" ficaram com o responsável **não identificado**.

## Contexto
Revisão dos ajustes visuais do Geonat (camada de municípios e KPIs sobrepostos ao mapa), da governança de acesso
que muda com a subida da versão Latam e dos próximos passos do produto.

## Decisões
- Ajustes visuais (camada de município e KPIs) sobem junto com a versão Latam. [08:04]
- O acesso ao Geonat passa a ser **por grupo** a partir da versão Latam; quem não estiver no grupo perde o acesso. Hoje está em "all account users". [24:18–24:54]
- Lista inicial de acesso: diretoria e área de excelência (Brasil e outros países). Lista grande não é problema. [21:05–21:35]
- Novos usuários entram no grupo via chamado com texto padrão; aprovação costuma levar cerca de dois dias. [19:14], [25:02]
- Novas demandas serão entregues em pacotes pequenos (ex.: cinco tópicos), testadas e subidas continuamente. [27:00–27:39]
- O feedback dos usuários é centralizado no Leonardo, que faz a triagem antes do backlog. [41:11]
- A estruturação de um hub com módulos (estrutura comercial, simulação de raio) fica para depois da versão Latam em produção. [30:06]

## Requisitos de dados levantados
- **Mapa:** mostrar a camada de limites de município só ao descer até o nível município. Hoje ela aparece já no segundo mapa (mercado → GV), polui o visual e escurece as cores no zoom out. O contorno principal deve ser o da GV ou do setor. [02:47–07:37]
- **KPIs:** com três mapas abertos em notebook a 100% de zoom, o painel de indicadores cobre o mapa. Solução: ajuste de tamanho por configuração de tela (navegador), redução dos KPIs grandes (percentual de atividade, consultoras ativas) e opção de esconder/mostrar. [09:04–15:55]
- **Segurança:** um terceiro com acesso ao workspace de produção viu dados de receita da Natura no Geonat, o que gerou cobrança na sexta. [19:42–20:20]
- **Produção:** objetivo de iniciar dezembro com a versão Latam em produção. Nesta semana, término do Data Quality e aprovações para a subida. [24:25], [31:11–31:18]
- **Data Quality e documentação:** "O Sandro aí está trabalhando na parte de finalizando os Data Qualitys, aí a documentação." [31:11]
- **IBGE:** a Pesquisa de Orçamento Familiar saiu na sexta (renda média, aluguel). É preciso checar se mudaram as versões dos dados. Aviso dirigido ao Sandro. [39:05–40:12]
- **Gini integrada** (chat que reflete no mapa) já está na versão Latam. [34:58]

## Ações
| Ação | Responsável | Prazo | Tarefa |
|---|---|---|---|
| Verificar se a POF do IBGE alterou versões dos dados usados no Geonat | Sandro (aviso dirigido a ele em [39:05]; resumo atribui a Speaker 2) | — | T-0023 |
| Finalizar Data Quality e documentação do Geonat para a subida Latam | Sandro | essa semana (até 2026-12-04) | T-0024 |
| Exibir camada de município só no nível município e ajustar KPIs (tamanho + esconder/mostrar) | Speaker 2 (não identificado) | com a versão Latam | T-0025 |
| Enviar caminho do chamado, nome do grupo e texto padrão de solicitação de acesso | Speaker 2 (não identificado) | — | T-0026 |
| Gerar e enviar a lista inicial de usuários (diretoria e excelência) | Leonardo Arroyo Santos | — | T-0027 |
| Pesquisar e enviar a configuração em polegadas da tela do notebook | Leonardo Arroyo Santos | — | — |
| Enviar e-mail de divulgação do Geonat com instruções de chamado | Leonardo Arroyo Santos | hoje ou amanhã de manhã | — |
| Centralizar dúvidas e sugestões dos usuários e registrar no backlog do produto | Leonardo Arroyo Santos | contínuo | — |
| Enviar o vídeo da versão Latam apresentado à arquitetura da Databricks | Speaker 2 (não identificado) | — | — |

## Dúvidas em aberto
- Quem é o "Speaker 2" responsável pelos ajustes visuais, pelo caminho do chamado e pelo vídeo? (T-0025, T-0026)
- A verificação do IBGE é do Sandro ou do Speaker 2? (T-0023)
- O standby da T-0008 (até 02/12) também vale para o Data Quality e a documentação? (T-0024)
- Esta reunião é a "reunião com o Lucas sobre acesso/comportamento do Geonat" prevista na T-0011?
- Qual é o nome do grupo de acesso já configurado? Ele responde a dúvida "Gescon ou Gesc Espanac"? (spec D-01)

## Outras frentes (fora do meu escopo)
- **Roadmap de geomarketing (Geonat, futuro):** raio de atendimento, zona de influência, lat long, camada de e-commerce somada a venda direta e varejo. Hub com módulos separados. Depois da versão Latam.
- **Minha Loja:** correlação dos dados das lojas com as consultoras (backlog do Diogo).
- **Portal varejo:** estudo para migrar os dashboards de Tableau do varejo.
- **Logística:** agenda nesta semana sobre atendimento e entregas (lat long).
- **Adesão:** se os usuários preferirem Tableau ou planilhas, o foco muda para analytics mais específicos.
