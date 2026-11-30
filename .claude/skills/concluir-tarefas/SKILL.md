---
name: concluir-tarefas
description: Dá baixa em tarefas no Linear, uma a uma ou por spec inteira, e registra o histórico em tarefas/concluidas/AAAA-MM.md. Também sincroniza o que o usuário marcou como Done direto no Linear. Use quando o usuário disser "concluir AGE-7", "concluir T-0008", "dar ok na T-0010", "terminei a AGE-12", "arquivo cia_pricing-view pode concluir por completo", "encerrar spec X", "não é meu", "sincronizar concluídas" ou pedir para arquivar tarefas concluídas.
---

# Concluir tarefas

Siga as regras do `CLAUDE.md` da raiz (inclusive a seção "Linear"). Data de hoje = data do sistema.

## Entrada
- O usuário informa um ou mais IDs e, opcionalmente, uma nota de entrega
  (ex.: "AGE-5 — subiu na esteira, validado com o Elias").
  - `AGE-N` → identificador do Linear.
  - `T-XXXX` (ID da v1) → procure no Linear a issue cujo título começa com `T-XXXX ·`.
- **Modo sincronização:** o usuário pede "sincronizar concluídas"/"arquivar concluídas", ou marcou issues
  como Done direto no Linear. Liste as issues do time `AGE` em Done (`list_issues`, `state: Done`) e trate as
  que ainda não estão em `tarefas/concluidas/`.
- Se o usuário descrever a tarefa sem o ID, procure a correspondente no Linear e confirme o ID com ele
  antes de concluir.

## Passos
1. Para cada ID pedido, leia a issue no Linear (`get_issue`):
   - Não existe → informe e não altere nada.
   - Já está em Done → só garanta o registro do passo 3.
   - Aberta → siga para o passo 2.
2. No Linear:
   - mude o estado para **Done** (`save_issue`);
   - adicione um comentário (`save_comment`): `Entrega: <nota do usuário>` ou `Entrega: Confirmado pelo usuário`,
     com `[fonte: usuário AAAA-MM-DD]`.
3. Registre no histórico: abra (ou crie a partir de `templates/concluidas.md`) `tarefas/concluidas/AAAA-MM.md`
   do mês corrente e acrescente uma linha com as colunas do template (ID = `AGE-N`; status `Concluída`;
   `Concluída em` = hoje; `Entrega` = a nota). Não repita uma issue que já está no arquivo.
4. Efeitos colaterais:
   - Se outra issue aberta depende da concluída (citada na descrição ou nas relações "blocked by"),
     comente nela: `AGE-N concluída em AAAA-MM-DD`. Não mude o estado dela por conta própria.
   - Se a tarefa for do tipo `Dúvida` ligada a uma spec e o usuário informou a resposta, atualize a
     tabela "Dúvidas em aberto" da spec (status `Resolvida`, resposta com `[fonte: usuário AAAA-MM-DD]`)
     e acrescente uma linha no "Histórico". Sem resposta informada, não altere a spec.
5. Se o plano do dia (`tarefas/diario/<hoje>.md`) já existir, marque as tarefas concluídas nele
   com ~~riscado~~ e o sufixo `✔`.
6. Regenere o espelho `tarefas/backlog.md` (seção "Espelho" do `CLAUDE.md`).

## Modo spec inteira
Use quando o usuário citar um arquivo de spec, ex.: "arquivo cia_pricing-view pode concluir por completo"
ou "cia_financas-360 não é meu".

1. Localize `specs/<nome>.md`. Aceite o nome sem extensão e com pequenas variações. Se houver
   ambiguidade, pergunte.
2. Defina o motivo pelas palavras do usuário:
   - "concluir", "entregue", "finalizado" → motivo `Entregue`;
   - "não é meu", "fora do meu escopo", "outra pessoa cuida" → motivo `Fora do meu escopo`;
   - não ficou claro → use `Encerrada pelo usuário`.
3. Liste no Linear as issues abertas do projeto da frente (ou, sem projeto, as que citam `specs/<nome>.md`).
   - Se **alguma** tiver responsável `me` e o motivo for `Fora do meu escopo`, mostre essas tarefas
     ao usuário e pergunte se elas também saem. Uma ação atribuída a mim pode continuar valendo
     mesmo com a frente sendo de outra pessoa. Conclua o resto e espere a resposta para essas.
   - Nos demais casos, conclua todas sem perguntar.
4. Conclua cada issue como nos passos 2 e 3 acima, com `Entrega` = motivo e nota do usuário, se houver.
5. No Linear, atualize o projeto da frente (`save_project`): estado `Completed` se o motivo for `Entregue`;
   nos demais casos, `Canceled`.
6. Na spec, troque o **Status** para `Encerrada (<motivo>)` e acrescente uma linha no "Histórico":
   `AAAA-MM-DD | Encerrada: <motivo> | usuário`.
7. Mova o arquivo `specs/<nome>.md` para `specs/concluidas/<nome>.md` (crie a pasta se faltar).
   As atas que citam o caminho antigo não são editadas.
8. Se a frente estiver em "Frentes sob minha responsabilidade" do `perfil.md` e o motivo for
   `Fora do meu escopo`, sugira ao usuário remover a frente do perfil. Não edite o perfil sozinho.
9. Regenere o espelho `tarefas/backlog.md`.

## Resposta final
Responda em até 5 linhas: as tarefas concluídas (IDs do Linear), o arquivo de histórico e a spec movida,
quais IDs não foram encontrados, o que ficou aguardando confirmação e quantas tarefas continuam abertas.
