---
name: concluir-tarefas
description: Dá baixa em tarefas do backlog, uma a uma ou por spec inteira. Move as tarefas para tarefas/concluidas/AAAA-MM.md e, no caso de spec inteira, a spec para specs/concluidas/. Use quando o usuário disser "concluir T-0007", "dar ok na T-0010", "terminei a T-0008", "arquivo cia_pricing-view pode concluir por completo", "encerrar spec X", "não é meu" ou pedir para arquivar tarefas concluídas.
---

# Concluir tarefas

Siga as regras do `CLAUDE.md` da raiz. Data de hoje = data do sistema.

## Entrada
- O usuário informa um ou mais IDs (ex.: `T-0007, T-0010`) e, opcionalmente, uma nota de entrega
  (ex.: "T-0008 — subiu na esteira, validado com o Elias").
- Também há modo varredura: o usuário pede "arquivar concluídas" ou editou o backlog à mão
  e trocou o status para `Concluída`. Nesse caso, pegue todas as linhas com status `Concluída`.
- Se o usuário descrever a tarefa sem o ID, procure a correspondente no backlog e confirme o ID com ele
  antes de mover.

## Passos
1. Leia `tarefas/backlog.md`. Para cada ID pedido:
   - Não existe no backlog → verifique se já está em `tarefas/concluidas/`. Informe em qual situação
     ela está e não altere nada.
   - Existe → siga para o passo 2.
2. Abra (ou crie a partir de `templates/concluidas.md`) o arquivo do mês corrente:
   `tarefas/concluidas/AAAA-MM.md`.
3. Copie a linha da tarefa para esse arquivo:
   - mantenha todas as colunas originais;
   - status = `Concluída`;
   - preencha `Concluída em` com a data de hoje;
   - preencha `Entrega` com a nota do usuário, ou `Confirmado pelo usuário` se não houver nota.
4. Remova a linha de `tarefas/backlog.md` e atualize "Última atualização".
5. Efeitos colaterais:
   - Se outra tarefa do backlog depende da concluída (citada em Notas, ex.: "Pré-requisito da T-0015"),
     acrescente na nota dela: `T-XXXX concluída em AAAA-MM-DD`. Não mude o status dela por conta própria.
   - Se a tarefa for do tipo `Dúvida` ligada a uma spec e o usuário informou a resposta, atualize a
     tabela "Dúvidas em aberto" da spec (status `Resolvida`, resposta com `[fonte: usuário AAAA-MM-DD]`)
     e acrescente uma linha no "Histórico". Sem resposta informada, não altere a spec.
6. Se o plano do dia (`tarefas/diario/<hoje>.md`) já existir, marque as tarefas concluídas nele
   com ~~riscado~~ e o sufixo `✔`.

## Modo spec inteira
Use quando o usuário citar um arquivo de spec, ex.: "arquivo cia_pricing-view pode concluir por completo"
ou "cia_financas-360 não é meu".

1. Localize `specs/<nome>.md`. Aceite o nome sem extensão e com pequenas variações. Se houver
   ambiguidade, pergunte.
2. Defina o motivo pelas palavras do usuário:
   - "concluir", "entregue", "finalizado" → motivo `Entregue`;
   - "não é meu", "fora do meu escopo", "outra pessoa cuida" → motivo `Fora do meu escopo`;
   - não ficou claro → use `Encerrada pelo usuário`.
3. Liste no backlog todas as tarefas com `Spec = specs/<nome>.md`.
   - Se **alguma** tiver `Responsável = Eu` e o motivo for `Fora do meu escopo`, mostre essas tarefas
     ao usuário e pergunte se elas também saem. Uma ação atribuída a mim pode continuar valendo
     mesmo com a frente sendo de outra pessoa. Mova o resto e espere a resposta para essas.
   - Nos demais casos, mova todas sem perguntar.
4. Mova cada tarefa como nos passos 2 a 4 acima, com `Entrega` = motivo e nota do usuário, se houver.
5. Na spec, troque o **Status** para `Encerrada (<motivo>)` e acrescente uma linha no "Histórico":
   `AAAA-MM-DD | Encerrada: <motivo> | usuário`.
6. Mova o arquivo `specs/<nome>.md` para `specs/concluidas/<nome>.md` (crie a pasta se faltar).
   As atas que citam o caminho antigo não são editadas.
7. Se a frente estiver em "Frentes sob minha responsabilidade" do `perfil.md` e o motivo for
   `Fora do meu escopo`, sugira ao usuário remover a frente do perfil. Não edite o perfil sozinho.

## Resposta final
Responda em até 5 linhas: as tarefas movidas, os arquivos de destino (tarefas e spec), quais IDs
não foram encontrados, o que ficou aguardando confirmação e quantas tarefas continuam abertas no backlog.
