---
name: processar-reunioes
description: Rotina diária do agente de tarefas. Lê as reuniões novas em entrada/, gera atas, atualiza specs de engenharia de dados, cria e atualiza as tarefas no Linear, e monta o plano do dia. Use quando o usuário pedir para processar reuniões, atualizar tarefas ou gerar o plano do dia.
---

# Processar reuniões

Siga as regras do `CLAUDE.md` da raiz. Data de hoje = data do sistema.

## 1. Inventário
- Leia `perfil.md`: quem sou eu, minhas frentes e as frentes que só acompanho. Ele define o escopo.
- Liste `entrada/*.md`. Se vazio, pule para o passo 5 (o plano do dia sai mesmo sem reunião nova).
- Processe em ordem cronológica (data no nome do arquivo ou no cabeçalho; senão, data de modificação).

## 2. Para cada reunião
Leia o arquivo inteiro e extraia:
- data, participantes, área/sistema de negócio;
- **decisões** tomadas;
- **requisitos de dados**: fontes/sistemas de origem, tabelas, campos, granularidade,
  regras de negócio e cálculos, filtros, frequência de atualização/SLA, volumetria,
  consumidores (dashboard, relatório, API), qualidade de dados, acesso/LGPD;
- **ações** (quem, o quê, até quando);
- **dúvidas** que ficaram sem resposta.

Gere `atas/AAAA-MM-DD_<tema>.md` usando `templates/ata.md`. A ata registra a reunião inteira,
todas as frentes. O filtro de escopo vale só para specs e backlog.

### Classificação de escopo (use `perfil.md`)
Para cada demanda/ação, classifique:
- **Minha:** a frente está em "Frentes sob minha responsabilidade" **ou** a ação foi atribuída a mim.
- **Dependência minha:** a ação é de terceiro, mas destrava uma frente minha.
- **Fora do escopo:** todo o resto.

Uma frente nova que não está no perfil, mas foi claramente atribuída a mim na reunião, conta como **Minha**.
Nesse caso, avise na resposta final e sugira incluí-la no `perfil.md`. Não edite o perfil sozinho.

## 3. Specs
- Crie ou atualize spec **apenas para frentes minhas**. Frentes fora do escopo ficam só na ata.
- Identifique a(s) demanda(s) da reunião. Procure spec existente em `specs/` (mesma área/tema).
  Se ela estiver em `specs/concluidas/` e a demanda voltou, avise na resposta final e não a mova de volta sozinho.
- Existe → atualize as seções afetadas, acrescente linha no "Histórico" e marque dúvidas
  respondidas como resolvidas (sem apagar).
- Não existe → crie a partir de `templates/spec.md`.
- Conflito com algo já registrado (ex.: usuário mudou uma regra) → registre a nova versão,
  mantenha a antiga riscada com a fonte, e crie tarefa `Dúvida` P1 se a mudança não for clara.

## 4. Tarefas no Linear
Use o conector Linear e as convenções da seção "Linear" do `CLAUDE.md` (time `AGE`).
- Antes de criar, busque duplicatas no Linear (`list_issues` com `query`, incluindo Done). Existe aberta →
  atualize com `save_issue` (estado, prazo, prioridade) e registre o fato novo com `save_comment`
  citando a fonte. Não reescreva a descrição inteira.
- Ação/requisito **Minha** → nova issue (`save_issue`): responsável `me`, estado **Todo**, rótulo de Tipo
  (`Spec`, `Desenvolvimento`, `Dúvida`, `Validação`, `Reunião`), prioridade, due date se houver prazo,
  projeto da frente e descrição no formato padrão.
- **Dependência minha** → issue no estado **Waiting**, **sem responsável**, com o nome do responsável real
  na descrição.
- **Fora do escopo** → não entra no Linear. Fica só na ata, na seção "Outras frentes".
- Frente minha nova com spec nova → crie o projeto no Linear (`save_project`, time `AGE`, líder `me`).
- Toda spec nova gera ao menos a tarefa "Validar spec com usuário".
- Reunião confirmou explicitamente uma entrega → conclua seguindo a skill `concluir-tarefas`.
- Use os IDs `AGE-N` devolvidos pelo Linear na coluna "Tarefa" da ata.
- Mova o arquivo processado: `entrada/X.md` → `processadas/X.md`.
- Regenere o espelho `tarefas/backlog.md` (seção "Espelho" do `CLAUDE.md`).
- Sem conector Linear → siga a regra "Sem conector Linear disponível" do `CLAUDE.md`.

## 5. Plano do dia
Leia as tarefas abertas no Linear (ou o espelho recém-gerado) e gere `tarefas/diario/AAAA-MM-DD.md` com:
1. **Resumo**: reuniões processadas hoje, tarefas criadas/atualizadas/concluídas.
2. **Foco do dia**: até 5 tarefas, ordenadas por prioridade e prazo.
3. **Atrasadas**: prazo < hoje e não concluídas.
4. **Aguardando terceiros**: o que cobrar e de quem.
5. **Dúvidas para levar ao usuário** (agrupadas por pessoa/área).

## 6. Resposta final
Responda em até 10 linhas: o que foi processado, quantas tarefas novas/alteradas, o que ficou fora do escopo,
o foco do dia e os caminhos dos arquivos gerados. Se algo falhou, diga qual arquivo e por quê.
