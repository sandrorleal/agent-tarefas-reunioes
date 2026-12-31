# Backlog

Última atualização: 2026-12-31

> Espelho gerado do Linear (time `AGE`). Não editar à mão: a fonte da verdade é o Linear.

| ID | Tarefa | Tipo | Prioridade | Status | Responsável | Prazo | Spec | Fonte | Notas |
|---|---|---|---|---|---|---|---|---|---|
| AGE-7 | T-0023 · Verificar se a nova POF do IBGE (renda média, aluguel) alterou versões dos dados usados no Geonat | Validação | P3 | A fazer | Eu (com Elias) | — | specs/cia_geonat.md | 2026-11-30_geospatial-map-filters-review | Responsabilidade conjunta Sandro + Elias. A POF foi divulgada na sexta |
| AGE-8 | T-0025 · Ajustes visuais da versão Latam: camada de município só no nível município; KPIs com tamanho por tela e esconder/mostrar | Desenvolvimento | P2 | Aguardando usuário | Elias | — | specs/cia_geonat.md (RN-02, RN-03) | 2026-11-30_geospatial-map-filters-review | Sobe junto com a versão Latam. Depende da medida em polegadas do notebook (Leonardo) |
| AGE-9 | T-0026 · Enviar caminho do chamado, nome do grupo e texto padrão para pedir acesso ao Geonat | Dúvida | P2 | Aguardando usuário | Elias | — | specs/cia_geonat.md (D-01) | 2026-11-30_geospatial-map-filters-review | O acesso passa a ser por grupo com a versão Latam. Responde parte da spec D-01 |
| AGE-11 | T-0012 · Atualizar os materiais da frente Cognates no Drive | Spec | P3 | Aguardando usuário | Elias | — | — | 2026-11-30_sync-tecnica-celula-analitica |  |
| AGE-12 | T-0013 · Cobrar o Vitor sobre regras e status do Samaúna Finanças | Dúvida | P3 | Aguardando usuário | Elias (cobrar o Vitor) | 2026-11-30 | — | 2026-11-30_sync-tecnica-celula-analitica | Sem retorno do Vitor desde o dia 20 |
| AGE-13 | T-0017 · Pedir acesso aos grupos de uso das tabelas do 360 e da Maia | Desenvolvimento | P3 | Aguardando usuário | Thiago | — | — | 2026-11-30_sync-tecnica-celula-analitica | Via chamado (ex.: cors product); confirmar os grupos com Ricardinho/Vitor |
| AGE-14 | T-0018 · Enviar os e-mails de homologação ao Elias (apps que não são do Bruno) | Validação | P3 | Aguardando usuário | Thiago | — | — | 2026-11-30_sync-tecnica-celula-analitica | Novo fluxo: aprovações vão ao Elias, e não à Larissa |
| AGE-15 | T-0001 - Ajustes dos IDNs das tabelas de transação do Vision 360 | Dúvida | P3 | Bloqueada | Eu | — | — | — |  |
| AGE-16 | T-0002 - Refatorar Produto Venda Direta GSP | Dúvida | P3 | Bloqueada | Eu | — | — | — | Reapontar origens (migração GSP para Scylla), validar e publicar em PRD |
| AGE-21 | Abrir o deploy da V2 do Geonat | Desenvolvimento | P1 | Aguardando usuário | Eu | 2027-01-04 | specs/cia_geonat.md | 2026-12-08_geonat-geomkt | Deixar o deploy aberto para seguir logo após o deploy dos arquivos manuais. Relacionada a AGE-5. Lembrar o Vitor de escolher o TL |
| AGE-22 | Analisar filtros do app Geonat: mercado mostra só 2 opções; GV/setor com "código / nome" e campo de busca | Desenvolvimento | P2 | Aguardando usuário | Diogo Pagnot Goncalves | — | specs/cia_geonat.md | 2026-12-08_geonat-geomkt | Apontado pelo Leonardo. O Diogo verifica se é do app ou da base; se da base, aciona o Sandro |
| AGE-26 | Corrigir o cálculo de mediana por ciclo do Geonat (divergência no Data Quality entre países) e testar com o Sandro | Desenvolvimento | P2 | Aguardando usuário | Elias | — | specs/cia_geonat.md | 2026-12-14_sync-tecnica-celula-analitica | O Elias corrige a regra e testa a execução junto com o Sandro |
| AGE-27 | Receber o e-mail de de acordo do Elias quando o Data Quality do Geonat ficar verde | Validação | P2 | Aguardando usuário | Elias | — | specs/cia_geonat.md | 2026-12-14_sync-tecnica-celula-analitica | Depende da correção da mediana por ciclo (AGE-26) |
| AGE-28 | Atualizar o Diogo sobre a nova estrutura de dados da Espanha no Geonat | Reunião | P3 | Aguardando usuário | Eu | 2027-01-07 | specs/cia_geonat.md | 2026-12-14_sync-tecnica-celula-analitica | Informar ao Diogo se houve avanço na preparação da nova estrutura da Espanha |
| AGE-31 | Definir quem alinha com o Diogo as novas visões (indicadores) do Geonat | Dúvida | P3 | A fazer | Eu | — | specs/cia_geonat.md (D-06) | 2026-12-14_sync-tecnica-celula-analitica | Ação ficou sem responsável na reunião |
| AGE-32 | Melhoria de performance pipeline do Geonat | — | P3 | Standby | Eu | — | — | — | Retomar em: a definir (sem marcação na descrição). Testar num_workers: 8 em dev, reduzir shuffle.partitions, avaliar Spot e Photon |
| AGE-33 | Atualizar, validar e subir o app Geonat em produção após a carga dos dados da V2 | Desenvolvimento | P2 | Aguardando usuário | Diogo Pagnot Goncalves | 2027-01-07 | specs/cia_geonat.md | 2026-12-17_geonat-geomkt | Depois que o Sandro subir os dados (AGE-21). Previsão 07/01; pior cenário 12/01 |
| AGE-34 | Pedir à área os testes de login e navegação no Geonat com o acesso por grupo | Validação | P3 | Aguardando usuário | Leonardo Arroyo Santos | — | specs/cia_geonat.md | 2026-12-17_geonat-geomkt | Chamado de acesso concluído. Prazo não definido |
