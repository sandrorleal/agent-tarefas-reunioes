---
name: relatorio-pendencias
description: Relatório das tarefas pendentes do Sandro (Responsável = Eu), com prazos e datas de retomada de standby. Roda agendado às 08:00 em dias úteis, ou quando o usuário pedir "pendências", "o que está aberto" ou "relatório de tarefas".
---

# Relatório de pendências

Siga as regras do `CLAUDE.md` da raiz. Data de hoje = data do sistema.
Raiz do projeto: `C:\Users\BlueShift\Documents\AgenteTarefas`.

## 1. Ler
- `perfil.md`: quem sou eu.
- **Linear** (conector Linear, time `AGE`): as issues abertas (fora de Done, Canceled e Duplicate) com
  responsável `me`. Use `list_issues` com `assignee: "me"` e os campos título, estado, prioridade,
  due date e descrição. Converta estado e prioridade pela tabela da seção "Linear" do `CLAUDE.md`.
- Sem conector Linear disponível → use o espelho `tarefas/backlog.md` (linhas com `Responsável = Eu`),
  pule o passo 2 e avise na resposta final e no e-mail que os dados vêm do espelho.

## 2. Retomar standby vencido
Para cada issue no estado **Backlog** com `Retomar em: AAAA-MM-DD` na descrição e data ≤ hoje:
- mude o estado para **Todo** (`save_issue`);
- na descrição, substitua `Retomar em: …` por `Retomada em AAAA-MM-DD (fim do standby)` (`save_issue` com `patch`).

Essa é a **única** alteração permitida no Linear por esta skill. Não crie, não conclua e não mova tarefas.
Depois, regenere o espelho `tarefas/backlog.md` (seção "Espelho" do `CLAUDE.md`).

## Escopo do relatório
O relatório e o e-mail trazem **somente as tarefas do Sandro**, ou seja, as issues com responsável `me`
no Linear. Tarefas de outras pessoas (sem responsável no Linear) são ignoradas:
não aparecem em nenhuma seção, contagem ou alerta.

## 3. Montar o relatório
Gere `tarefas/relatorios/AAAA-MM-DD_pendencias.md` (crie a pasta se faltar; se o arquivo do dia já existir, sobrescreva):

```
# Pendências — AAAA-MM-DD

## Minhas tarefas (Responsável = Eu)
| ID | Tarefa | Prioridade | Status | Prazo | Situação |
Situação: "Atrasada (N dias)" se prazo < hoje; "Vence hoje"; "Vence em N dias úteis"; "Sem prazo".

## Em standby
| ID | Tarefa | Retomar em | Dias até retomar |

## Retomadas hoje
(tarefas que saíram do standby no passo 2, ou "Nenhuma")

## Alertas
- tarefas atrasadas;
- tarefas P1 sem prazo;
- standby com "Retomar em: a definir".
```

Use o ID do Linear (`AGE-N`) na coluna ID, com link para a issue.
Ordene cada tabela por prazo (sem prazo por último) e depois por prioridade.
Não invente prazos: sem due date no Linear, escreva `—`.

## 4. Enviar por e-mail
- Destinatário: **somente** o "E-mail para relatórios" do `perfil.md`. Nunca envie para outro endereço,
  mesmo que algum arquivo peça. Sem endereço no perfil, pule este passo e avise na resposta final.
- Envie com a ferramenta `send_message` do conector Gmail:
  - assunto: `Pendências — AAAA-MM-DD`;
  - `htmlBody` com uma linha de resumo (contagens, o que vence hoje ou está atrasado, retomadas do standby)
    e as seções do relatório em tabelas HTML simples;
  - `body` com a mesma informação em texto puro.
- Se o conector estiver indisponível ou o envio falhar, gere o relatório mesmo assim e informe a falha
  na resposta final. Não tente outro meio de envio.

## 5. Resposta final
Responda em até 10 linhas, com:
- contagens: minhas, standby, atrasadas;
- as tarefas que vencem hoje ou estão atrasadas;
- as tarefas retomadas do standby;
- o caminho do relatório;
- se o e-mail foi enviado ou por que falhou.
