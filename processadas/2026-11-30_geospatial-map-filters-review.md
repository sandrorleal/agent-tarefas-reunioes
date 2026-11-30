# Geospatial Map Filters Review

## Summary
### Flow Summary
Ajustes visuais do Geonat (camada de municípios e KPIs sobrepostos) sobem com a versão Latam, prevista para início de dezembro; o acesso passa a ser por grupo, exigindo lista de usuários e chamado.

### Mapa: linhas de município
- Os limites de município (tracejado preto) aparecem já no segundo mapa, poluindo o visual e escurecendo as cores no zoom out.
- Ao abrir de mercado para GV, as linhas dão a impressão de não estar vendo por GV; o contorno principal deveria ser o da GV ou setor.
- Pedido: mostrar a camada de município só ao descer até o nível município, onde também aparecem os resultados por município.
- Diogo havia começado esse ajuste antes das férias, mas não finalizou; a prioridade na época foi corrigir o bug do mapa vermelho.

### KPIs sobrepostos ao mapa
- Com três mapas abertos no notebook em zoom 100%, o painel branco de indicadores fica em cima do mapa; em 80% ou menos se ajusta.
- Responsividade pura deixa as letras minúsculas em telas pequenas (meta, percentual da meta), por isso a alternativa é um botão de esconder/mostrar.
- Os KPIs grandes (percentual de atividade, consultoras ativas) poderiam ser reduzidos uns 10 pontos; a configuração será ajustada pelo navegador, considerando os notebooks padrão da Natura.

### Governança de acesso ao Geonat
- Hoje o Geonat está em all account users: qualquer usuário do Databricks acessa, o que gerou cobrança na sexta após um terceiro ver dados de receita.
- Com a subida da versão Latam, o acesso passa a ser por grupo; quem não estiver no grupo perde o acesso.
- Lista inicial: diretoria e área de excelência (Brasil e outros países), que já têm acesso a dados sensíveis; lista grande não é problema.
- Novos usuários pedirão inclusão no grupo via chamado com texto padrão; aprovações costumam levar cerca de dois dias.
- Há preocupação com a resistência a chamados na Natura, então as instruções devem ir bem mastigadas no e-mail de divulgação.

### Roadmap e evolução do produto
- Após a versão Latam, o deploy fica simples e rápido, permitindo entregas contínuas em pacotes pequenos.
- Evoluções de geomarketing em pauta: raio de atendimento, zona de influência, lat long, camada de e-commerce somada a venda direta e varejo.
- Proposta de um hub com módulos separados (estrutura comercial, simulação de raio) para não aumentar a complexidade da tela principal; será estruturado após a Latam entrar em produção.
- A Gini integrada, que responde no chat e reflete no mapa, já está na versão Latam.
- Outras frentes conectáveis: dados do Minha Loja, portal varejo (migração do Tableau) e logística.
- A adesão dos usuários é o fator decisivo: se preferirem Tableau ou planilhas, o foco muda para analytics mais específicos.

### Dados do IBGE
- A Pesquisa de Orçamento Familiar do IBGE saiu na sexta, com renda média e aluguel atualizados; é preciso checar se mudou versões dos dados.

### Próximos Passos
- (LEONARDO ARROYO SANTOS) Pesquisar e enviar a configuração em polegadas da tela do notebook
- (LEONARDO ARROYO SANTOS) Gerar e enviar a lista inicial de usuários (diretoria e excelência) para inclusão no grupo
- (LEONARDO ARROYO SANTOS) Enviar e-mail de divulgação do Geonat com instruções de chamado para quem não tiver acesso
- (LEONARDO ARROYO SANTOS) Centralizar dúvidas e sugestões dos usuários, filtrar e registrar no backlog
- (Speaker 2) Exibir camada de município só no nível município, junto com a versão Latam
- (Speaker 2) Ajustar tamanho dos KPIs por configuração de tela e adicionar opção de esconder/mostrar
- (Speaker 2) Enviar caminho do chamado, nome do grupo e texto padrão para solicitação de acesso
- (Speaker 2) Enviar o vídeo da versão Latam apresentado à equipe de arquitetura da Databricks
- (Speaker 2) Verificar se a nova pesquisa do IBGE alterou versões dos dados usados

### Decisões Tomadas
- Novas demandas serão entregues em pacotes pequenos (ex.: cinco tópicos), testadas e subidas continuamente.
- Feedback dos usuários será centralizado em LEONARDO ARROYO SANTOS, que faz a triagem antes do backlog.

## Transcript
[01:45] Sandro Leal: O Lufe está com o salvador?
[01:46] LEONARDO ARROYO SANTOS:  Hã?
[01:46] Sandro Leal:  O Lufe está com o salvador?
[01:48] LEONARDO ARROYO SANTOS:  Isso aí, então.
[01:49] Sandro Leal:  Ele está aí, Sandro?
[01:50] LEONARDO ARROYO SANTOS:  Está.
[01:50] Sandro Leal:  Ah, está bom. Tá bom. Vou fechar a porta aqui.
[02:23] Speaker 3:  Boa tarde. Boa tarde. Boa tarde, pessoal.
[02:25] Speaker 3:  Boa tarde. Tudo bem?
[02:27] Speaker 3:  Beleza, e vocês? Tudo certo.
[02:32] Sandro Leal:  Tudo certo.
[02:35] Speaker 3:  Cara, na cesta lá deu certo aquele primeiro ajuste e ficou aquele outro que é o da questão da cidade lá, né, do tracejado.
[02:47] LEONARDO ARROYO SANTOS:  É, então, do... um ponto só que eu falei lá do tracejado, pelo que eu entendi ali, são os limites do município, né, que aparecem ali no mapa. O que é, pelo menos a impressão que eu fiquei ali, quando você vai... que nem, eu fiz um exemplo aqui, porque eu estava até gravando um pouco ali para mostrar um pouco das funcionalidades para a galera começar já a entrar aqui e tal. Dependendo do nível que você vai filtrando, fica... e dizer assim, se olhar para o mapa, é pequena
[03:14] LEONARDO ARROYO SANTOS:  região, tem tanto risco de município que quase que a cor, tipo, o verde fica quase que mais escuro do que deveria estar por conta que tem muita linha no preta, sabe? Tipo, o vermelho idem. Então, acho que fica muita informação no mapa e... sendo que ali o principal é o contorno da GV ou do... do setor, no caso, né.
[03:42] Speaker 3:  Consegue me ver o filtro aqui que estava... que você estava aplicando?
[03:47] LEONARDO ARROYO SANTOS:  Não, por exemplo, joga... pega... colore por algum indicador ali, talvez, sei lá, não sei, tanto faz.
[03:59] LEONARDO ARROYO SANTOS:  Aí, deixa eu carregar, aí a gente vai abrir, clicar e abrir o mapa a partir da GV.
[04:06] Speaker 3:  Se eu não me engano, coisa de setembro de produção... de produção. Tá. Beleza.
[04:13] LEONARDO ARROYO SANTOS:  Aí é que nem, esse aí está perfeito, está pelo contorno da GV. Aí vamos abrir... clica em alguma GV e abre um segundo mapa.
[04:22] LEONARDO ARROYO SANTOS:  Aí deixa por setor, no caso. Se for por GV, ele já vai ficar diferente.
[04:32] Speaker 3:  Vamos aí... um pouco mais... pode ser aqui. Tá. Beleza.
[04:39] LEONARDO ARROYO SANTOS:  É, essas linhazinhas pretas que eu digo, porque... e até nesse caso ainda, ainda é beleza, porque é isso, está mais claro, mas que nem, se você jogar para GV, no caso, volta para GV ali ou mercado, tanto faz. Quando a gente dá um zoom out, tipo, ele vai... as linhas ficam... quando a gente olha o mapa inteiro do Brasil, por exemplo, deixa no mercado e...
[05:04] Speaker 3:  Entendi. Eu que fica muito... meio que fica... não é que dá para ver, mas... Não, entendi.
[05:10] LEONARDO ARROYO SANTOS:  As linhas pretas, elas é, elas meio que dão uma visão diferente às vezes, tipo, por exemplo, se tivesse tudo dessa forma, um exemplo, né, ele parece menos amarelo do que outro amarelo, por causa das linhas pretas que estão no zoom out, ele fica meio que uma sujeira, digamos, visual, né.
[05:29] LEONARDO ARROYO SANTOS:  E aí, eu até estava pensando aqui, e aí eu estava... porque a gente... o que tem que eu pedi de a gente ter o último nível de abertura por município. Tanto é que se a gente clicar num setor e der mais um abrir mapa ali, né, abrir mais um mapa, ele vai até nível município.
[05:48] LEONARDO ARROYO SANTOS:  É uma coisa que eu estava pensando é que pode ser que para chegar nesse nível precise ter essa... talvez essa camada, e essa camada talvez precise ficar à mostra. É o que eu estava pensando aqui.
[06:03] LEONARDO ARROYO SANTOS:  Mas aí era mais isso, assim, se for possível não ficar à mostra assim, só realmente mostrar município quando a gente descer o nível município, melhor, do que já nessa segunda passada, né, digamos, do primeiro para o segundo mapa, ficar. Porque, por exemplo, que nem, clica ali, abre por mercado o primeiro mapa ali, só para eu mostrar exatamente o filtro que eu fiz.
[06:26] LEONARDO ARROYO SANTOS:  Aí clica na Amazônia ali, na Amazônia, e aí joga para GV do lado de cá.
[06:38] LEONARDO ARROYO SANTOS:  Tipo isso, sabe? Assim, parece que é... era para a gente estar vindo por GV.
[06:42] LEONARDO ARROYO SANTOS:  E aí, às vezes, essa forma que muda para cá dá uma bugada, visualmente falando, porque era para eu ver o contorno das GVs. Eu até entendo que, quando a gente olha aqui, tem cores que vão estar mais parecidas uma com a outra, e às vezes a gente não vai conseguir ver literalmente as divisões da GV.
[07:02] LEONARDO ARROYO SANTOS:  Mas essas linhas pretas dão uma confundida no visual, sabe? Parece que eu não estou meio que olhando por GV, por algum motivo.
[07:08] LEONARDO ARROYO SANTOS:  Porque está aparecendo a camada do município, né.
[07:13] Speaker 3:  Parece que está saindo do...
[07:18] LEONARDO ARROYO SANTOS:  E aí a ideia era essa, de só abrir essa camada de município e ficar visual quando a gente for para ela. Se eu quisesse, por exemplo, se de alguma forma eu estou querendo ver a GV por município, beleza, fica assim, porque é uma opção que eu fiz de descer o nível a nível município. Mas aqui a gente está olhando de mercado para GV, então eu não precisaria estar vendo os municípios aqui.
[07:37] LEONARDO ARROYO SANTOS:  Até porque, se eu passar o cursor, eu não consigo ver quanto que cada município tem de resultado, só vou conseguir ver quando eu descer para ele.
[07:44] Speaker 3:  Sim. E aí eu tenho que lhe estar mostrando. Tá.
[07:48] Speaker 3:  Não, eu entendi. Mas isso.
[07:52] Speaker 3:  Ah, isso aí eu já ajusto junto com a versão ali da Latam. Já agora, eu já faço um ajuste, já sobe junto com a versão da Latam, mas entendi o teu ponto.
[08:04] Speaker 3:  O Diogo até tinha começado a ajustar esse ponto aqui, no dia que ele saiu ali, ele me passou, até cheguei a ver alguns testes ali com ele. Sim.
[08:12] Speaker 3:  Mas ele não chegou a finalizar, porque ele queria fazer todos esses filtros de detalhamento, de zoom in, zoom out, até o devido detalhe. Eu vou pegar ali e aí eu já aplico.
[08:26] LEONARDO ARROYO SANTOS:  Sim. Não, eu tinha aplicado alguns pontos, e até eu lembro que eu reforcei com ele, que lembro também que foi logo no último dia, né, que... eu acho que foi no último dia, eu acho que foi na semana que voltou aquele bug que estava de você clicar, né, e não filtrar e ficar aquele mapa pintado de vermelho e tal. Eu até falei para ele, eu falei: "Ó, realmente prefiro que arrume esse bug desse mapa ficar vermelho, porque dá para a gente dar continuidade, celebrar o pessoal, depois
[08:49] LEONARDO ARROYO SANTOS:  a gente faz uns ajustes mais visuais", que é esse caso dessas linhas pretas. Tinha o caso dessa... da parte de baixo, né, da... eu não lembro se você estava no dia na reunião, eu acho que você não estava nesse dia que a gente falou sobre isso.
[09:01] Speaker 3:  Não estava, mas o Diogo me passou, a gente foi passando.
[09:04] LEONARDO ARROYO SANTOS:  De recolher. E aí também dessa questão dos KPIs de baixo, quando a gente filtra três mapas de uma vez, no Note, sem mudar o zoom da página, ele fica sobreposto. A tela... a telinha branca dos indicadores, ela fica em cima do mapa.
[09:25] Speaker 3:  Não sei nem se você está zoando, está em qual tela? É. Se você quiser, só compartilhar aqui depois para eu te mostrar como que fica visualmente.
[09:33] Speaker 3:  Dá uma compartilhada, porque aí eu vou ter que dar uma mexida aqui só na questão de tamanho de configuração de tela, só que eu preciso entender o comportamento, porque, por exemplo, eu estou aqui compartilhando agora uma tela de notebook normal, e está assim, né? Mas se quiser puxar isso.
[09:53] LEONARDO ARROYO SANTOS:  Sim. Deixa eu até mostrar aqui para mostrar, porque eu lembro que a gente até... um pontinho que eu trouxe, que eu falei para ele é que... e aí eu vou deixar no 100%, isso que eu falei, tá?
[10:18] LEONARDO ARROYO SANTOS:  Se eu deixar no... vou deixar aqui em 100%, tá bom aqui? O zoom normal, o padrão.
[10:29] LEONARDO ARROYO SANTOS:  A gente está aqui na ferramenta.
[10:35] LEONARDO ARROYO SANTOS:  Está aqui na ferramenta de ajornar. Beleza, vamos fazer os filtros.
[10:37] LEONARDO ARROYO SANTOS:  Eu vou fazer o primeiro filtro aqui, igual a gente estava fazendo aí, vou filtrar primeiro aqui, aí eu vou abrir aqui por GV. Aí está vendo como que a parte branca já está bem no meio do mapa.
[10:50] LEONARDO ARROYO SANTOS:  Mesmo que eu clique aqui, ele está centralizado, porque ele está centralizado mesmo, mas aqui já está bem no meio. Quanto mais eu... e se eu abrir mais um mapa aqui, tipo, ó, fica tudo de cima, está vendo?
[11:00] LEONARDO ARROYO SANTOS:  Tipo, está tudo em cima do outro. Completamente coberto.
[11:05] LEONARDO ARROYO SANTOS:  E aí ele até comentou na época, eu falei com ele sobre isso, e ele falou, ele falou: "Léo, pode ser que a gente não consiga dimensionar isso para ele diminuir a ponto de não ficar em cima, mas eu falei para ele que talvez uma saída seja... fosse um botão de recolher, sabe? Tipo, se ele realmente não tiver como a gente redimensionar, a
[11:25] Speaker 3:  gente vai botar um recolher. A princípio, a gente tem que botar, tipo, um... fica um cookiezinho, tipo assim, que ele olha para qual é que é o seu... a configuração da sua máquina ali pelo navegador, e... consegue ver de novo? Só um ponto aí, Léo?
[11:43] Speaker 3:  Olha de novo aí. Eu só quero ver um ponto aí, se você puder botar no 90 ou 80%, só para eu entender como é que fica.
[11:52] Speaker 3:  Sim. Aí no 80 ele ajusta, fica até mais... quer ver?
[11:56] Speaker 3:  Está vendo a tela já? Está vendo, né?
[11:57] Speaker 3:  Estou.
[12:01] LEONARDO ARROYO SANTOS:  Eu vou tirando o zoom, ele vai dando uma ajustada. Aqui eu estou no 80. Aqui eu estou no 70. 75, aqui eu estou no 67.
[12:09] Speaker 3:  Beleza. Mas o aplicativo teria que saber ajustar. Beleza.
[12:14] Speaker 3:  Você consegue depois só me citar qual é que é a configuração em polegadas dessa tua tela? Sim, sim.
[12:21] Speaker 3:  Eu vou pesquisar aqui. Eu acho que é 3 e alguma coisa, tá?
[12:24] Speaker 3:  Ah, não, beleza.
[12:27] LEONARDO ARROYO SANTOS:  Mas eu pesquiso aqui, eu mando certinho qual é a configuração. Mas era isso, uns pontos que a gente conversou lá, quando estava mostrando coisa.
[12:35] Speaker 3:  Léo, só para desculpa o interferir de falar. O Léo caiu? O Léo caiu.
[12:43] Speaker 3:  Caiu. Ele está do meu lado aqui.
[12:45] Speaker 3:  Reiniciou o dele e já volta. Tá.
[12:48] Speaker 3:  Eu ia pedir... eu ia só pedir para ele manter compartilhado, que eu ia só tirar um print para ver como é que fica no dele aí, porque eu ia... Ele vai tirar um print da sua tela e volta ao compartilhamento.
[12:59] Speaker 3:  Tá bom. Já consigo simular o teu teste.
[13:08] Speaker 3:  E aí eu volto o zoom normal, né? Zoom 100?
[13:10] Speaker 3:  Volta o zoom em 100. Aí eu tiro um printzinho aqui para ver se eu já consigo alguma forma de testar aqui o... aí, boa.
[13:26] Speaker 3:  Beleza.
[13:31] LUCAS ALVES:  O que eu tinha falado, Elias? Que... a gente era responsivo, mas aí não escapava de uma... visão muito pequenininha.
[13:46] LUCAS ALVES:  Perdão, muito bem rapidão. Estão me ouvindo?
[13:50] LUCAS ALVES:  É, tipo, quando a gente reajustava a tela numa tela pequena, a letra ficava minúscula, e não dava para enxergar aquela parte de baixo ali, meta, porcentual da meta, o izinho. E aí, acho que a alternativa vai ser nem ele ficar responsivo, né, porque daí vai cair nesse problema, mas ter essa opção de, tipo, hide show, sabe?
[14:10] LUCAS ALVES:  De poder, tipo, baixar ou subir isso aí. Mas se for responsivo, ele meio que fica muito pequenininho na hora que está para ficar visível o mapa, sabe?
[14:21] LUCAS ALVES:  Pelo menos era o que eu tinha falado.
[14:25] Speaker 3:  Tá. E olhando, por exemplo, nessa visão aí que o Léo está na tela e que está a tela dele em 100%, o tamanho desses KPIs aí entre os mapas, ele poderia ser reduzido? Por exemplo, o tamanho ali dos caracteres ali, e daqui a pouco um ponto, pelo menos esses grandes.
[14:50] Speaker 3:  Aonde você disse? Por exemplo, ali o percentual de atividade, consultoras ativas, esses caras aí.
[14:57] Speaker 3:  Por exemplo, a... poderia ser reduzido um pouco, né? Eu acho que está grande.
[15:01] Speaker 3:  Poderia baixar um pouquinho. Poderia baixar uns 10 pontos ali.
[15:10] Speaker 3:  Ele está aqui, se a gente for pensar na, sei lá, na caixinha dele aqui, né, ele está basicamente em um quarto do mapa aqui, né, se a gente fosse meio que jogar para cima, ele estaria basicamente no mapa. É, é que eu vou ter que...
[15:22] Speaker 3:  Exato. Eu vou ter que criar uma configuração aqui responsiva ao teste do lado do cliente aí, tá?
[15:32] Speaker 3:  Que no caso de vocês, a partir do que for a máquina, o navegador de vocês, eu vou fazendo a adequação, então um pouco o que tem para aplicativo por celular. A gente vai testar algumas configurações em cima disso aqui, pensando em telas.
[15:46] Speaker 3:  Meio que padrão, acho que as telas da Natura aí geralmente são os mesmos notebooks, né?
[15:55] Speaker 3:  Então, assim, vou dar uma configurada nesse ponto para já ser ajustado automaticamente e colocar isso conforme o Lucas falou, de pôr poder a opção de ali esconder, etc.
[16:12] Speaker 3:  Beleza. É isso.
[16:18] Speaker 3:  Eu queria perguntar para vocês, eu não lembro, não consegui olhar o grupo direito ali, não sei se o Sandro chegou a comentar. Da galera que vai consumir o aplicativo em produção, dentre aqueles grupos ali que vocês colocaram, que vocês estão dentro hoje, tem algum grupo onde, por exemplo, a galera já está em grande parte dentro deste grupo?
[16:47] Speaker 3:  Eu acho que aqui da nossa área é mais naquele L e MC. Deixa eu ver se é IMC mesmo, deixa eu ver cadê aqui o Leonardo.
[17:00] Speaker 3:  Leonardo. É isso.
[17:04] Speaker 3:  Cadê, cadê, cadê? É isso, da Hub Databricks, IMC e LO.
[17:09] Speaker 3:  Eu acho que a grande maioria da galera está nesse aí.
[17:15] Speaker 3:  Só que, por exemplo, os mercados não vão estar.
[17:22] Speaker 3:  Então vamos partir de um outro ponto. Vocês teriam alguma lista inicial da galera que precisaria acessar?
[17:29] Speaker 3:  Já podem passar os caras da Latam também.
[17:38] Speaker 3:  Hoje não é todo mundo que tem acesso ao Databricks? É, mas já foi barrado.
[17:46] Speaker 3:  Deu também um puxão de orelha na sexta final do dia. É porque meu receio é, tipo, a gente ou mandar uma lista muito grande que talvez a galera não vá usar, ou.
[17:58] Speaker 3:  Não tem problema. Está acontecendo gente que está pedindo acesso, sabe?
[18:01] Speaker 3:  Se não usar, não tem problema.
[18:06] Speaker 3:  O não usar não tem problema. Assim, eu prefiro botar a galera que precisa a gente já colocar, só que eu vou precisar inserir o pessoal num grupo e o pessoal vai precisar passar por uma governança padrão ali de acessos, tá?
[18:24] Speaker 3:  Até deixa eu testar uma outra situação aqui que talvez a gente consiga facilitar. É um ponto aqui.
[18:35] Speaker 3:  Para entender a governança. Um exemplo, tá?
[18:38] Speaker 3:  A gente construiu a lista e beleza, liberou para a galera ali. Ficou alguém para trás.
[18:44] Speaker 3:  Ou entrou uma outra pessoa em alguma área que eles pediam para ter acesso. Como que funcionaria essa?
[18:49] Speaker 3:  Teria que abrir um chamado? Teria... como funcionaria esse passo para ele conseguir entrar no grupo?
[18:54] Speaker 3:  Ou eu teria que pedir para mim e eu passar para você? Você pode... assim, você pode abrir um chamado lá.
[19:03] Speaker 3:  Vocês sabem lá para abrir o chamado para você inserir em um grupo? Eu mando o link.
[19:09] Speaker 3:  É. Mas é só... a gente vai... eu passo ali para vocês o nome do grupo.
[19:14] Speaker 3:  É só a galera pedir uma solicitação de chamado para ser inserido nesse grupo. A gente determina aqui um textinho padrão que o pessoal pode abrir.
[19:27] Speaker 3:  Se por acaso lá na área de governança o pessoal estiver com alguma dúvida, eles vão nos questionar diretamente. Se não, eles vão aprovar.
[19:34] Speaker 3:  Tá? É mais porque, tipo assim, pensa que cenário que já aconteceu, tá?
[19:42] Speaker 3:  Tem um cara terceiro, ele está fazendo uma POC aqui dentro do Databricks, ele tem acesso a... ficou com algum acesso ao workspace de produção. No Geonat ali está para todos os usuários, ele está vendo toda a receita, etc., da Natura no momento ali, toda aberta, está chegando a toda a estrutura ali.
[20:05] Speaker 3:  É por esse ponto, tá? Então.
[20:07] Speaker 3:  Sim. A ideia do Geonat era a gente deixar ele aberto para a galera ir consumindo, usando e passar os feedbacks, só que na sexta eu já... na sexta eu já tomei um puxão de orelha aí.
[20:20] Speaker 3:  E, cara, vamos... próxima release aí já vamos botar o grupo certinho.
[20:33] Speaker 3:  Deixa eu só ver, Léo. Não, beleza.
[20:35] Speaker 3:  Vamos nessa, pegar o caminho. O Léo está para mandar um e-mail que ele ia mandar hoje já, talvez mande amanhã de manhã, que é para, tipo, divulgar para geral essas operações que a gente fez no Geonat, que agora estão com a visão estrutura, que dá para fazer acesso de uma ponte de calor, a de ilha integrada, aí que vai na nossa parte interna também.
[20:51] Speaker 3:  A gente está montando um storytelling aqui para compartilhar por e-mail com a diretoria, que é de costume, né? Se o pessoal lançar alguma ferramenta ou alguma atualização de Dataviz, eles mandam para todo mundo.
[21:05] Speaker 3:  Aí a gente já mandaria e todo mundo da diretoria tem acesso, em tese, hoje. Mas aí o que a gente pode fazer é mandar para vocês essa lista de todos os e-mails da diretoria e pegar os e-mails da área de excelência como um todo, sabe?
[21:19] Speaker 3:  Aí pegar a excelência dos países, tipo Brasil e toda a Espana aí, os e-mails. Talvez fique uma lista grande, mas em tese é todo mundo que já tem acesso ilimitado a dados financeiros, dados que em tese são mais sensíveis, entre aspas, da nossa venda direta, sabe?
[21:35] Speaker 3:  Se for uma lista grande, não tem problema. O ideal é, assim, a gente seguir a regra da política que ele colocar.
[21:40] Speaker 3:  Não, beleza. Só me diz uma coisa, talvez eu já consiga facilitar essa lista.
[21:44] Speaker 3:  Qual é que é o nome daquele dashboard mesmo seu? Que eu não estou com ele aberto.
[21:48] Speaker 3:  Ou você tem no tablô?
[21:53] Speaker 3:  O pessoal deles, você falou da Espana? É.
[21:58] Speaker 3:  É... deixa eu ver.
[22:05] Speaker 3:  É Estrutura Comercial Espana, barra Espana.
[22:39] Speaker 3:  Tá. Deixa eu ver alguma coisa aqui.
[22:41] Speaker 3:  Aí vocês já me digam.
[22:54] Speaker 3:  É esse mapa de estruturas aqui, por acaso?
[23:02] Speaker 3:  Isso aí é do Brasil. Ah, e essa galera aqui do Brasil também precisa?
[23:09] Speaker 3:  Aham. Todos esses?
[23:12] Speaker 3:  Mas tem muita gente aí. É, então manda a galera de vocês.
[23:17] Speaker 3:  Não, a gente manda para vocês a lista de...
[23:24] Speaker 3:  Tá, eu mando. De excelência.
[23:26] Speaker 3:  Tá, beleza. Beleza, pode ser mais fácil.
[23:30] Speaker 3:  Daí eu já solicito o acesso aí de inserção dentro do Geonat aqui.
[23:41] Speaker 3:  Tem data, Elias, para ter que colocar essa governança, tipo essa trava de acesso por grupo? Ou é para um?
[23:50] Speaker 3:  Cara, eu... assim, eu já vou deixar... já está configurado aqui o grupo, tá? Aí é questão da galera lá inserir em governança, lá na gestão de acesso.
[24:01] Speaker 3:  Ah, hoje já está segregado em algum grupo. Sim.
[24:07] Speaker 3:  Eu mandei para uma galera de... eu mandei para uma galera de e-commerce e eles acessaram. Eles acessaram?
[24:15] Speaker 3:  Aham. Ah, tá, não, desculpa, pera aí.
[24:18] Speaker 3:  Hoje é que está em all account users. Qualquer pessoa dentro do Databricks consegue, né?
[24:23] Speaker 3:  Por hora está assim. Isso aqui acontece.
[24:25] Speaker 3:  Agora, essa semana, a gente está terminando aqui a questão do Data Quality e tudo para fazer as subidas e aguardando as aprovações para fazer a subida da Latam, tá? Entendi.
[24:35] Speaker 3:  Se eu fizer essa subida para a Latam, eu já estou com uma nova política configurada ali que vai ser por grupos, que é o que eu já tomei puxão de orelha semana passada. Cara, a próxima release a gente precisa inserir a galera nos grupos.
[24:48] Speaker 3:  Então eu já preciso estar com todas as galeras inseridas. Então em tese, essa semana já vai fechar.
[24:52] Speaker 3:  É isso, né? Tipo, o resumo é esse, né?
[24:54] Speaker 3:  Sim. A pessoa vai estar utilizando essa semana, sei lá, chega daqui a pouco sexta-feira, caiu o Geonat para a pessoa.
[25:00] Speaker 3:  Tá bom. Se ela não estiver no grupo.
[25:02] Speaker 3:  Mas aí, então, quanto antes eu abrir... cara, geralmente esses acessos aqui, assim, pedindo bênção do Papa e indo atrás, em dois dias a galera está respondendo. Tipo assim, terminando a lista.
[25:20] Speaker 3:  Tá bom. Você consegue mandar para a gente o caminho do chamado, as orientações?
[25:24] Speaker 3:  Porque daí nesse e-mail que o Léo mandar, ele já manda, tipo, quem não tiver acesso, fazer tal coisa. Porque a gente mandando a lista para vocês, para a diretoria, tipo, todo mundo da diretoria já vai ter acesso, beleza.
[25:37] Speaker 3:  Mas eventualmente outra pessoa quer acessar e aí já tem o passo a passo, o chamado, o motivo, o nome do grupo, tipo, enfim. Meio que isso mais mastigadinho aí.
[25:50] Speaker 3:  Sim. Tem gente que tem... tem gente que tem fobia de chamado, né?
[25:56] Speaker 3:  A experiência é tão bacana aqui na Natura sobre chamado que a galera às vezes prefere não ter acesso a algo porque o chamado demora horrores. Caraca, então eu já não aprendi que não dá para brigar por isso, que senão a gente não...
[26:12] Speaker 3:  Ah, não. Senão eles vão querer derrubar.
[26:16] Speaker 3:  Mas eu digo que, tipo, se a gente chama uma piadinha, ainda assim uma pessoa ou outra não vai querer... vai querer não usar. Então é bom a gente deixar redondinho para tentar facilitar e capturar o máximo de pessoas possíveis.
[26:32] Speaker 3:  Sim. Eu já pego um caminho certinho aqui, eu mando para vocês e mando um textinho meio padrão que a gente pode solicitar.
[26:43] Speaker 3:  Chamado de grupo... ah, esse aqui é um link diferente.
[26:52] Speaker 3:  Cara, aí outro ponto, assim, tá? Falando em próximos passos, aí o que a gente precisa combinar com vocês.
[27:00] Speaker 3:  Eu entendo que vão começar a surgir esses... a galera utilizando, podem começar a surgir novas demandas, tá? Então se vocês puderem segregar em vocês, avaliarem o que faz sentido, e aí a gente traz e faz uma combinação de pacotes de entrega.
[27:20] Speaker 3:  Então, cara, a gente pega lá cinco tópicos, vamos desenvolver isso aí e já botar para produção, tá? Porque a partir agora, desse momento que a gente subir essa versão da Latam, o processo de deploy ele para os próximos ele passa a ser extremamente simples e rápido, tá?
[27:39] Speaker 3:  Só que aí, cara, não vamos pegar uma série de coisas, o ideal é pegar ali um punhado, a gente faz, vocês testam, a gente já sobe. Vai fazendo um processo contínuo.
[27:49] Speaker 3:  Claro, vai depender daquilo que realmente faz sentido, né? Então acho que a gente pode já pensar e se organizar a seguirmos desta forma, tá?
[28:01] Speaker 3:  Não, super. A gente até já tinha pensado nisso mesmo, o Léo colocou lá para a galera usar mesmo, para dar sugestões, para ver usabilidade e centralizar nele.
[28:12] Speaker 3:  E aí, tipo, depois a gente faz uma triagem aqui para identificar o que faz sentido, o que não faz e... até a gente estava falando já com o Diogo na semana passada e o Sandro de algumas evoluções com analytics mais geomarketing mesmo, alguns indicadores de distância, de raio de atendimento, raio de atuação, colocando a lat long. Então são umas coisas que não estão nesse deploy em tese para todo mundo.
[28:40] Speaker 3:  Talvez. A gente até tinha falado de criar uma tela... não sei, tá, Elias, o que você acha?
[28:44] Speaker 3:  Para compartilhar contigo. Tivesse um front... como se fosse um hub, uma folha de rosto ali de dados, e a gente tivesse algumas caixinhas.
[28:54] Speaker 3:  E para mim, toda essa entrega que a gente fez até agora é um módulo de, tipo, estrutura comercial, sabe? É um módulo de analytics com mapa, sei lá.
[29:02] Speaker 3:  Aí o... que é o Geonat. Mas aí teria um, sei lá, um capítulo talvez de simulação de raio, sei lá, simulação de zona de influência.
[29:13] Speaker 3:  E talvez não deveria... seria difícil, ou são propósitos tão diferentes que é melhor a gente segregar em outro produto, mas que faz parte do Geonat, sabe? Que é uma inteligência geográfica ali, sabe?
[29:24] Speaker 3:  Então, por exemplo, esse ponto que a gente estava olhando com o Sandro e com o Diogo semana passada, a gente estava falando de raio e olhando dentro do raio quanto a CBSTIN, olhando alguns indicadores. Está por dentro de tudo.
[29:38] Speaker 3:  Está por dentro de tudo. Então nisso, tipo, não sei o que você acha, tipo, de... é um produto novo, é um outro deploy, ou seria um versionamento ali dentro?
[29:49] Speaker 3:  Porque eu acho que se a gente colocar, tipo, muita complexidade aí, quero dizer, tipo, ah, habilita ou desabilita a lat long, habilita ou desabilita a visão de raio, muda o tipo de mapa. Dentro da mesma tela, eu acho que a gente aumenta a complexidade de pessoas que talvez vão olhar só a receita por região, sabe?
[30:06] Speaker 3:  Sim, concordo. Eu conversei com o Diogo um pouco no dia que ele estava saindo, e a gente conversou um pouco disso no nosso backlog até, de depois que nós colocarmos essa versão da Latam ali em produção, em uso, a gente tem que dar um pé atrás e voltar e estruturar exatamente isso que você está falando.
[30:25] Speaker 3:  Ótimo. Não, beleza.
[30:26] Speaker 3:  Porque senão, assim, pô, a gente vai ter que fazer cada vez que a gente for apresentar o produto, falando na posição de vocês aí para o pessoal da área, porque vai consumir no dia a dia, cara, vocês vão precisar enviar um vídeo para a galera de como usa, de todos os filtros, e a galera ainda vai pedir uma reunião com vocês para uso. Então, como se...
[30:44] Speaker 3:  Tá. Aí, o Léo está fazendo esse diário do próprio Geonat como está hoje.
[30:46] Speaker 3:  O Léo fez um videozinho explicando as funcionalidades, gravou a tela. Mesmo sendo intuitivo, tipo, explorar os mapinhas, mudar o filtro, explicar o que funciona, a de ilha integrada.
[30:58] Speaker 3:  Enfim, ele já fez um videozinho disso, mas ainda assim faz sentido, sim, eu concordo. A gente... acho que em Espana a gente manda esse... a gente deploya em produção esse ano ainda?
[31:11] Speaker 3:  Sim, eu quero fazer. O Sandro aí está trabalhando na parte de finalizando os Data Qualitys, aí a documentação.
[31:18] Speaker 3:  A gente quer já agora iniciar dezembro colocando isso para produção, tá? Ótimo.
[31:26] Speaker 3:  Não, beleza, só para entender essa sensibilidade também. Eu fiz um... enfim, essa versão da Latam aí, cara, que a gente está falando, o pessoal da Databricks já estava sabendo, e semana passada eu tive um evento lá.
[31:42] Speaker 3:  E aí eu fiz um vídeo lá para a galera lá de arquitetura da Databricks lá, para dar um contexto. Deixa eu só ver onde é que está.
[31:52] Speaker 3:  E aí eu mando para vocês, aí vocês podem dar uma olhada. Porque ele é bem de uso, assim, bem como está sendo otimizado.
[32:01] Speaker 3:  Ótimo.
[32:06] Speaker 3:  Eventualmente a gente já usa até esse.
[32:10] Speaker 3:  Pode ser. Ele está bem em cima daquela versão lá que vocês... porque vocês falaram esse negócio do raio para o Diogo, e o Diogo já aplicou, tá?
[32:18] Speaker 3:  Eu não sei se vocês chegaram a ver lá. Sim, ele mostrou alguma coisa, mas aí a gente falou de várias outras coisas e ficou meio que para a volta das férias.
[32:27] Speaker 3:  Ah, não, beleza, sim. Mas eu já fiz aí o... depois vocês olham aí, mandem no chat, aí sugestões, se precisar alterar qualquer coisa a gente refaz aqui.
[32:40] Speaker 3:  Mas tem um pouco da ideia, assim, do... bem em cima disso que a gente está falando do vídeo aí, tá?
[32:49] Speaker 3:  Bom, beleza.
[32:53] Speaker 3:  Porque outros pontos que surgiram, assim, até olhando para as outras frentes que a gente está trabalhando e, enfim, talvez culmine aí com as áreas de vocês também. Eu estava olhando porque tem o aplicativo do Minha Loja aqui, tá?
[33:09] Speaker 3:  E a gente estava fazendo o correlacionamento das coisas. E o Diogo até botou aqui no backlog dele de, tipo, cara, eu tenho uma informação lá da loja, naquela visão lá que a gente provavelmente já apresentou para vocês, então já tem alguns valores das lojas mesmo.
[33:27] Speaker 3:  Daqui a pouco eu trouxer o dado do Minha Loja para entender. Beleza, eu tenho as consultoras, mas quem é que... o que mais eu tenho de informação a partir do Minha Loja e entra nesse pacotinho do Lucas, de, pô, entra nessa análise, entra nessa outra análise, entra nessa outra análise aqui.
[33:44] Speaker 3:  Então daqui a pouco eu tenho uma análise, assim, que eu consiga... aí, pô, a gente tem que expressar isso e pensar. Como é que eu coloco para ver todas essas frentes diferentes em um único local para entender como é que está esse meu comportamento?
[34:00] Speaker 3:  Foi um dos pontos ali que o Diogo até começou a dar uma olhada na aplicação, o que a gente precisaria. Mas aí, assim, são, enfim, evoluções, né?
[34:13] Speaker 3:  E aí a gente vai conversando.
[34:21] Speaker 3:  Falei montado. Não, fechou.
[34:23] Speaker 3:  Eu ia falar só do ponto do chat, não sei se vocês falaram já... chat não, a Gini, né, integrada. Vocês falaram no começo que vai trazer um pouquinho, mas o Diogo tinha feito um desenvolvimento que ela ficava na tela.
[34:37] Speaker 3:  Eu acho que você até estava numa reunião que ele apresentou para a gente, que ele abria um chat meio que em segundo plano ali na frente da tela, e eu escrevia nele e tal, fazia alguma pergunta, ele já refletia no mapa. Ele não estava abrindo mais um hiperlink em outro site.
[34:52] Speaker 3:  Eu confesso que eu não usei isso depois de produtizado. Eu lembro de usando isso antes.
[34:58] Speaker 3:  Ah, isso está na versão da Latam só, tá? Se vocês olharem esse vídeo, vocês vão até ver que nessa versão do vídeo aí eu...
[35:05] Speaker 3:  Já está assim. Já está assim, tá?
[35:08] Speaker 3:  E é esses pontinhos mais que a gente está tendo que testar bem aqui, documentar, etc. Então esse é o... são os BOs a mais aí, tá?
[35:20] Speaker 3:  Mas nesse do vídeo aí vocês vão ver que ele já está.
[35:26] Speaker 3:  Não, beleza, combinado. E aí, cara, estamos tentando acelerar tudo o que podemos aqui para dar uso, dar visão, dar... munir vocês, munir o negócio, o que mais precisar agregar, trazer para cá.
[35:43] Speaker 3:  E aí a gente... mas realmente o que mais precisa é daí o uso da galera, assim, também. É, eu acho que a gente tem que veicular isso logo para fazer barulho, para mostrar, porque é muito legal.
[35:57] Speaker 3:  A galera vê valor, começa a usar, e aí a gente vai ganhar força para fazer mais coisa, ou não, né? Tipo, às vezes fala: "puts, está legal, mas eu tenho esse número numa planilha que eu estou acostumado a usar a planilha".
[36:07] Speaker 3:  E aí, pô, a galera não vai comprar a ideia. Aí a gente fala: "não, nem vamos desenvolver mais, tipo, dash, visualização, vamos para uma parte mais específica porque a gente tem superinteresse em ter essas coisas".
[36:17] Speaker 3:  Tipo, esses analytics mais específicos, raios, growth. O pessoal do e-commerce queria somar a camada de e-commerce com venda direta, com varejo, e ver penetração.
[36:30] Speaker 3:  Pô, isso é muito legal, assim, sabe? E aí, tipo, eventualmente a galera prefere ainda usar Tableau, prefere ainda usar Sheets, e não venda tanto essa superplataforma de análise.
[36:43] Speaker 3:  Mas para a gente tem um supervalor, assim, sabe? É mais entrar nesse viés, sabe?
[36:52] Speaker 3:  Sim. E, cara, assim, Lucas, o Geonat foi praticamente a primeira aplicação ali para produção, tá?
[37:00] Speaker 3:  E aí, a partir disso, a gente tem outras coisas que estão vindo agora, que são complementares e vão de encontro a isso que você está falando. Então, pô, tem a frente do Minha Loja, tem a frente lá do pessoal do varejo, e eles são... a gente está num estudo aqui de trazer toda a parte do Tableau deles aqui para um portal varejo, que nós chamamos, tá?
[37:21] Speaker 3:  Então, assim, a gente já tem conhecimento de todos os dados que tem ali por trás, então começa a facilitar até para a gente poder auxiliar em como fazer esses comparativos, em como mostrar. Eu tenho uma agenda essa semana com o pessoal de logística, então é mais um ponto que vai, assim, encontra isso que você falou de, pô, lat long, onde eu estou atendendo, onde eu não estou atendendo, como é que está chegando, quando não está chegando.
[37:46] Speaker 3:  Então a gente começa a conectar todas as coisas. E aí a gente começa a ver também o que faz sentido daqui a pouco voltar aqui no Geonat.
[37:53] Speaker 3:  Então, assim, acho que esse é um dos maiores ganhos aí que a gente também pode ter para ter algo robusto. E se a galera não usar, a gente para de trabalhar para a galera e foca nos de vocês aí.
[38:07] Speaker 3:  Não, fechou, combinado, super de acordo. Porque pode ser que até para a nossa galera aqui não venda tanto, sabe?
[38:12] Speaker 3:  Tipo, a gente vai ter que testar a nossa habilidade. Eles gostarem, pô, está fazendo sentido, dá para atualizar, está legal, eu consigo ver, tipo, aí pode ser que venda.
[38:21] Speaker 3:  Porque senão o status quo ali ele ganha, né? Tipo, ah, eu tenho que fazer assim porque eu vou fazer diferente.
[38:26] Speaker 3:  Ah, eu tenho que entrar na Databricks, tenho que logar no SSO, o Tableau não precisa. Sabe?
[38:32] Speaker 3:  É fricção que nem considera como fricção, mas a gente sabe como é que é, né? Mas aí, assim, o Tableau vai morrer, então.
[38:40] Speaker 3:  Não, total, total. A galera precisa se adequar aí a alguma das soluções, que sejam apps, ou sejam dashboards da Databricks, alguma, assim.
[38:50] Speaker 3:  Aí o pessoal tem que começar a pensar nesse uso otimizado aí, enfim, o que faz mais sentido.
[38:59] Speaker 3:  Não, fechou. Super de acordo.
[39:05] Speaker 3:  Vou... opa, opa, Sandro, só para te avisar, tá?
[39:12] Speaker 3:  Estou tendo um radar. Saiu na... deixa eu só ver.
[39:23] Speaker 3:  A princípio, na sexta-feira saía o... pelo IBGE, a pesquisa de orçamento familiar.
[39:33] Speaker 3:  Então tem uma versão bem atualizada lá da renda média, aluguel, etc. A gente tem que só dar um update lá nas tarefas lá para ver isso aí, tá?
[39:48] LEONARDO ARROYO SANTOS:  Você chegou a rodar alguma coisa lá para ver isso?
[39:53] Speaker 3:  Não rodei, mas avisou meu alerta aqui.
[39:55] LEONARDO ARROYO SANTOS:  Boa.
[39:56] Speaker 3:  Eu preciso que... a gente precisa só dar uma olhada, tá?
[40:00] LEONARDO ARROYO SANTOS:  Top.
[40:01] Speaker 3:  Mas foi divulgado sexta-feira. Eu já vi aqui no link. Daí a gente dá um double check lá só para ver se não alterou versões lá de dados.
[40:12] LEONARDO ARROYO SANTOS:  Versões.
[40:15] Speaker 3:  Beleza?
[40:16] LEONARDO ARROYO SANTOS:  Beleza.
[40:21] Speaker 3:  Então tá, pessoal. É isso, eu acho. Não sei, Léo, você tem mais algum ponto aí?
[40:26] LEONARDO ARROYO SANTOS:  Não, não. Acho que é isso. Só depois manda o caminho lá do chamado para eu já ver como que eu vou fazer esse disparo aqui para a galera também já, por favor.
[40:34] LEONARDO ARROYO SANTOS:  Já está nesse e-mail de comunicação para todos, porque também já fica ali, aí, igual o Lucas falou, né? Do nosso lado fica essa questão de casa aí, tipo to-do de gerar essa lista aí da galera, né, do inicial, digamos assim, né?
[40:49] LEONARDO ARROYO SANTOS:  A gente vai tentar pegar todo mundo, mas pegar o primeiro grupo aí, geralzão. Mas a gente já manda o link com o chamado, caso o que acontece às vezes é: "puts, esqueceu de tal pessoa, mas eu tenho um analista aqui que deve usar mais", enfim.
[41:02] LEONARDO ARROYO SANTOS:  A gente já manda na comunicação, a gente já fica sempre fazendo esse bate-volta. Mas é isso, no mais eu acho que é isso aí.
[41:11] LEONARDO ARROYO SANTOS:  Eu até conversei com o Diogo antes de ele sair, o Lucas comentou agora, que é legal, assim, o que eu vou mandar ali também, que é centralizar em mim, assim, qualquer dúvida que eles tiverem, qualquer pitaco, qualquer ideia. E aí eu faço um primeiro filtro aqui de talvez, né, se é ou não válido, porque também faço o primeiro filtro, e aí a gente pode continuar cadastrando igual naquela lista que a gente tinha de backlog ali, e aí a gente vai andando com isso.
[41:41] LEONARDO ARROYO SANTOS:  Então, essa aí com o Diogo quando ele saiu de férias, eu falei que pode ser que até lá eu tenha liberado, e pode ser que até lá, quando você voltar de férias, a gente já tenha alguma coisa. Mas assim, total filtro, passo por uma peneira minha, eu vou subindo ali nesse backlog, e aí a gente vai tocando e vai vendo se tem habilidade, se acha legal, se não acha também, mas deixa combinado que seria dessa forma.
[42:05] Speaker 3:  Pode ser, combinado. Combinado e a gente segue assim daí.
[42:09] LEONARDO ARROYO SANTOS:  Boa.
[42:11] Speaker 3:  Beleza?
[42:12] LEONARDO ARROYO SANTOS:  Fechou.
[42:12] Speaker 3:  Tá. Valeu, Léo. Obrigado.
[42:14] LEONARDO ARROYO SANTOS:  Obrigado, viu?
[42:15] Speaker 3:  Obrigado a vocês. Valeu. Um abraço.
