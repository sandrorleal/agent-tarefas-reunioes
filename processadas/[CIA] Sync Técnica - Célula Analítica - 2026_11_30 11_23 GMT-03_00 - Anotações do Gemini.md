nov. 30, 2026

## **\[CIA\] Sync Técnica \- Célula Analítica**

convidado [Danielle Arins](mailto:daniellearins.blueshift@natura.net) [Marcelo Roque De Campos](mailto:marcelocampos.blueshift@natura.net) [Thiago Baptista](mailto:thiagobaptista.hvar@natura.net) [Sandro leal](mailto:sandroleal.blueshift@natura.net) [Diogo Pagnot Goncalves](mailto:diogogoncalves.psw@natura.net) [Aline Neves Franca](mailto:alinefranca.blueshift@natura.net) [Elias froehlich](mailto:eliasfroehlich.psw@natura.net)

Anexos [\[CIA\] Sync Técnica - Célula Analítica](https://calendar.google.com/calendar/event?eid=bGc5YmYzaGZkNHE4OW5icTBmMTBnZGtsMzRfMjAyNjExMzBUMTQxNTAwWiBlbGlhc2Zyb2VobGljaC5wc3dAbmF0dXJhLm5ldA) [Anotações do Gemini](https://docs.google.com/document/d/1KXyslz-iWpxbkVm0DNrNS-Xr2aUh4q_kUMrjgokUvx0/edit?usp=meet_tnfm_calendar)

Registros da reunião [Transcrição](https://docs.google.com/document/d/1kg4p--YYayMpbTA4zaMU3tUJdk4D6tK6EDCyHXCJDj0/edit?usp=drive_web&tab=t.5rk8z1ud959w) 

### **Resumo**

Revisão do Geonat e cronograma do GSP com foco na produção e ajustes técnicos.

**Alinhamento de acesso e Geonat**  
Discussão sobre problemas de acesso ao Geonat e configuração local com Gemini Code Assist.

**Prorrogação do cronograma**  
Prorrogação do cronograma do GSP para evitar custos e retrabalho.

**Deploy e melhorias**  
Ajustes de deploy e permissões para Finanças 360 e Pricing View.

### **Decisões**

## Alinhada

* **Adiamento da refatoração e deploy do GSP** Ficou alinhado entre os participantes adiar a refatoração e o deploy do GSP para o próximo ano visando evitar reprocessamento e custos desnecessários.

* **Padronização de DDL e carga no Pricing View** Ficou definido que as próximas versões do Pricing View adotarão versionamento de DDL com recriação de tabela e lógica de carga condicional baseada na contagem de linhas.

* **Direcionamento de aprovações de release para Elias** Ficou estabelecido que as solicitações de acordo para releases de aplicativos que não sejam do Bruno devem ser encaminhadas diretamente a Elias para evitar atrasos operacionais.

### **Próximas etapas**

## **[Elias froehlich](mailto:eliasfroehlich.psw@natura.net)**

- [ ] **Participar de reunião com Lucas** para alinhar as questões de acesso e comportamento do Geonat durante a tarde.

- [ ] **Atualizar os materiais da frente de Cognates** no repositório do Google Drive para refletir as atualizações recentes.

- [ ] **Cobrar o Vitor** sobre as regras e o status do projeto Samaúna Finanças nesta tarde.

- [ ] **Conversar com a Aline** sobre o problema do Git para entender como foi resolvido e solucionar a pendência técnica de Thiago.

## **[Sandro leal](mailto:sandroleal.blueshift@natura.net)**

- [ ] **Configurar a extensão do Gemini Code Assist** no VS Code da máquina corporativa para integrar com a conta da Natura.

- [ ] **Participar da reunião do GSP** para questionar sobre a data de 15 de dezembro e os deploys parados.

- [ ] **Verificar a permissão** de acesso ao pricing view após o envio do link.

## **[Thiago Baptista](mailto:thiagobaptista.hvar@natura.net)**

- [ ] **Enviar a referência do repositório Gold** para Elias verificar o código das views e funções de segurança do Finanças 360\.

- [ ] **Validar a ordem de execução da função** e comentar no grupo com o Alexandre se necessário após confirmar os detalhes discutidos.

- [ ] **Pedir acesso aos grupos de uso** das tabelas do 360 e da Maia para conseguir realizar os testes necessários.

- [ ] **Enviar os e-mails de homologação** para Elias nos aplicativos que não pertencem ao Bruno, a fim de agilizar as aprovações.

### **Detalhes**

**Acesso ao Geonat e Alinhamento com Lucas**: Elias froehlich e Sandro leal discutiram problemas de acesso relatados por Lucas referente à versão da Latam do Geonat, cujas telas estariam abrindo fora do padrão esperado. Elias froehlich planejou conversar com Lucas à tarde para esclarecer os grupos de acesso, avaliando se o grupo adequado seria o Gescon ou o Gesc Espanac ([00:00:18](?tab=t.5rk8z1ud959w#heading=h.yzydnpoqynmg)).

---

**Configuração Local do Geonat com Gemini Code Assist**: Sandro leal relatou impedimentos ao tentar usar o Geonat em ambiente antigo com acesso controlado ([00:02:31](?tab=t.5rk8z1ud959w#heading=h.hua4vmwpm1zb)), enquanto Elias froehlich orientou a utilizar a extensão do Gemini Code Assist no VS Code conectada à conta da Natura ([00:03:41](?tab=t.5rk8z1ud959w#heading=h.7nc3iwj62xvz)). Elias froehlich explicou que já compartilhou uma estrutura contendo o SPC e a base de conhecimento atualizada com os agentes e skills mais recentes ([00:04:57](?tab=t.5rk8z1ud959w#heading=h.m2yo567ukogi)). Para viabilizar o uso local, Sandro leal deve substituir nos arquivos de configuração a referência de cloud.md para agents.md ([00:05:59](?tab=t.5rk8z1ud959w#heading=h.1djdk43paft0)).

---

**Prorrogação do Cronograma do GSP**: Sandro leal abordou a proximidade do prazo do GSP em 15 de dezembro e sugeriu pausar os deploys e reprocessamentos atuais para evitar custos desnecessários e retrabalho, já que os cálculos poderiam mudar. Elias froehlich concordou com a ponderação sobre os custos e o risco de quebrar o processo atual, alinhando que a refatoração e a subida de alterações fiquem para o próximo ano ([00:07:12](?tab=t.5rk8z1ud959w#heading=h.xe0zc72ap6if)).

---

**Atualizações e Publicação do Geonat em Produção**: Elias froehlich detalhou que a frente do Cognates possui atualizações pendentes de material no drive, mas a prioridade absoluta é colocar o Geonat em produção ([00:08:20](?tab=t.5rk8z1ud959w#heading=h.sio252t5u694)). Elias froehlich informou que já resolveu e testou localmente a aplicação utilizando tabelas e materialized views com o sufixo V2. Após confirmar o funcionamento em ambiente de testes, Elias froehlich instruiu que os sufixos V2 serão removidos e as pipelines reprocessadas na esteira oficial, orientando Sandro leal a focar estritamente na pipeline do Geonat ([00:10:08](?tab=t.5rk8z1ud959w#heading=h.1lj4tr7o1eoq)).

---

**Ordem de Execução de Deploy para Finanças 360**: Thiago Baptista relatou que o deploy da camada de dados do Finanças 360 esbarrou em uma questão de ordem de execução na esteira, pois as materialized views criadas pelo Gold utilizam funções de segurança que são geradas por último ([00:12:11](?tab=t.5rk8z1ud959w#heading=h.grhk48e8v11s)). Thiago Baptista levantou a necessidade de realizar dois Pull Requests separados para garantir a criação prévia das funções, enquanto Elias froehlich ponderou que, caso o esquema nasça sem permissões públicas e o acesso seja restrito por grupo posteriormente, a função de segurança pode ser dispensável ([00:17:16](?tab=t.5rk8z1ud959w#heading=h.prrgiws2tnjx)). Elias froehlich solicitou o link do código para validação e sugeriu alinhar a questão da ordem de execução com Alexandre Mid ([00:15:42](?tab=t.5rk8z1ud959w#heading=h.wjdt9rnargu2)) ([00:20:11](?tab=t.5rk8z1ud959w#heading=h.bmi0vtzagdba)).

---

**Permissões de Acesso para Marcas e Produtos**: Thiago Baptista explicou que apontou a Maia para o ambiente de produção para contornar problemas de créditos em desenvolvimento, mas esbarrou em restrições de acesso a tabelas específicas do T360 ([00:21:16](?tab=t.5rk8z1ud959w#heading=h.yl2dk2w6x3pu)). Elias froehlich esclareceu que o acesso exige a abertura de solicitação de chamado para obtenção de permissão nos grupos corretos, como o cors product, recomendando confirmar os grupos de uso com Ricardinho ou Vitor ([00:22:21](?tab=t.5rk8z1ud959w#heading=h.79ql4ygfgmet)). Thiago Baptista confirmou que, à exceção da dependência dos dados de faturamento em produção e do teste de acesso à Maia, a versão V0 de Marcas e Produtos está sem pendências técnicas ([00:25:04](?tab=t.5rk8z1ud959w#heading=h.77djicemi7h4)).

---

**Estratégia de DDL e Deploy do Pricing View**: Thiago Baptista informou que o Pricing View rodou com sucesso em modo full por três dias após o deploy realizado em conjunto com Aline, e solicitou a alteração para o modo incremental ([00:25:54](?tab=t.5rk8z1ud959w#heading=h.bspfgoyx7b9r)). Elias froehlich orientou que, em boas práticas de produção, os parâmetros de job não devem ser alterados manualmente após o deploy, sugerindo para as próximas versões a criação de uma nova versão de DDL com comando de drop e recriação condicional baseada na existência prévia de registros na tabela ([00:26:57](?tab=t.5rk8z1ud959w#heading=h.o5xdydtrptgx)). Thiago Baptista planeja implementar melhorias no aplicativo em versões incrementais futuras ([00:29:08](?tab=t.5rk8z1ud959w#heading=h.tn917z40acli)) ([00:31:15](?tab=t.5rk8z1ud959w#heading=h.atj1t99923pb)).

---

**Demandas Pendentes do Samaúna Finanças**: Elias froehlich relatou que tentou contato sem retorno desde o dia 20 com Vitor para obter posicionamento sobre o Samaúna Finanças, especificamente sobre regras forçadas e a real necessidade do aplicativo em relação ao uso do dashboard. Elias froehlich planejava cobrar um posicionamento de Vitor durante a tarde e alinhar o direcionamento das demandas ([00:32:14](?tab=t.5rk8z1ud959w#heading=h.xyw6j7qarbwp)).

---

**Configuração de Permissões e IAM no Pricing View**: Thiago Baptista apontou que o job do Pricing View não funcionava em desenvolvimento devido a divergências nas políticas de IAM e perfis de instância, utilizando o padrão ML Engineer que foi validado em produção ([00:33:26](?tab=t.5rk8z1ud959w#heading=h.268dzeo57diu)) ([00:36:07](?tab=t.5rk8z1ud959w#heading=h.i6gsx064i0ex)). Elias froehlich e Sandro leal verificaram as políticas criadas por Aline, e Thiago Baptista testou executar o processo localmente após ajustar o parâmetro run as para seu próprio nome ([00:34:38](?tab=t.5rk8z1ud959w#heading=h.1u5m5qwfvcq9)) ([00:39:08](?tab=t.5rk8z1ud959w#heading=h.od3lsyfimgx3)). Elias froehlich comprometeu-se a verificar com Aline os detalhes do versionamento no Git para resolver eventuais bloqueios na configuração da equipe ([00:40:12](?tab=t.5rk8z1ud959w#heading=h.l5zci8gfuxf8)).

---

**Novas Demandas e Fluxo de Aprovações**: Elias froehlich alertou sobre a iminência de uma demanda emergencial envolvendo um aplicativo de logística com forte envolvimento da diretoria, que poderá ser direcionada a Thiago Baptista caso necessário. Sandro leal pontuou que os trabalhos de Dani no faturamento continuam limitados pela falta de dados nas tabelas correspondentes ([00:42:42](?tab=t.5rk8z1ud959w#heading=h.8n135a5sb0dz)). Por fim, Elias froehlich orientou que as solicitações de acordo e homologação de releases de aplicativos, como o Pricing View, sejam enviadas diretamente para ele em vez de Larissa para evitar gargalos operacionais e atrasos decorrentes do backlog ([00:44:07](?tab=t.5rk8z1ud959w#heading=h.89ql7w4oj28k)).

*Revise as anotações do Gemini para checar se estão corretas. [Confira dicas e saiba como o Gemini faz anotações](https://support.google.com/meet/answer/14754931)*

*Como está a qualidade de **destas observações?** [Responda a uma breve pesquisa](https://google.qualtrics.com/jfe/form/SV_5bXzKQfylMIhSXc?confid=CDbgIGzWLdqK87Kl5yeKDxIUOAIIigIgABgFCA&detailLevel=standard&hasImages=False&entryPoint=footerMain&isGoogler=False&lang=pt-BR) para nos dar seu feedback, incluindo o quanto as observações foram úteis para o que você precisa.*