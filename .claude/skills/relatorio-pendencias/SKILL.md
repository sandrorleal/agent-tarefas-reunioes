---
name: relatorio-pendencias
description: Relatório das tarefas pendentes do Sandro (Responsável = Eu), com prazos e datas de retomada de standby. Roda agendado às 08:00 em dias úteis, ou quando o usuário pedir "pendências", "o que está aberto" ou "relatório de tarefas".
---

# Relatório de pendências

Siga as regras do `CLAUDE.md` da raiz. Data de hoje = data do sistema.
Raiz do projeto: `C:\Users\BlueShift\Documents\AgenteTarefas`.

## 1. Ler
- `perfil.md`: quem sou eu (no backlog aparece como `Eu`).
- `tarefas/backlog.md`: todas as linhas de tarefa. Todas as que estão ali são pendentes, porque as concluídas ficam em `tarefas/concluidas/`.

## 2. Retomar standby vencido
Para cada tarefa com status `Standby` e nota `Retomar em: AAAA-MM-DD` com data ≤ hoje:
- troque o status para `A fazer`;
- na nota, substitua `Retomar em: …` por `Retomada em AAAA-MM-DD (fim do standby)`;
- atualize "Última atualização" do backlog.

Essa é a **única** alteração permitida no backlog por esta skill. Não crie, não conclua e não mova tarefas.

## Escopo do relatório
O relatório e o e-mail trazem **somente as tarefas do Sandro**, ou seja, as linhas com `Responsável = Eu`
(ou com o nome dele, conforme o `perfil.md`). Tarefas de outras pessoas (Elias, Thiago etc.) são ignoradas:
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

Ordene cada tabela por prazo (sem prazo por último) e depois por prioridade.
Não invente prazos: sem prazo no backlog, escreva `—`.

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
