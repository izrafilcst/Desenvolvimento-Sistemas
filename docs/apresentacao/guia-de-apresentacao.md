# Guia de apresentação: Demo Day, 15/12/2026 (10 min)

Deck: `docs/apresentacao/slides-campo.html` (17 slides). Escrito em 16/11/2026.

## Para que serve este guia

As falas já existem: estão nas notas do deck (tecla N) e no `roteiro-demo-day.md`, cada uma com a fonte. Este guia não as repete. Ele acrescenta o que faltava para você **justificar** em vez de só **descrever**:

- o **porquê** de cada escolha, em uma frase que cabe no tempo do slide;
- o **conceito** explicado em linguagem simples, para quando alguém perguntar;
- o que **mostrar no sistema** e o que dizer enquanto mostra;
- o que **não afirmar**, porque o repositório não sustenta.

As linhas que começam com `>` são falas novas, na sua voz. Quando um slide já tem fala nas notas, a nova **substitui a leitura do que está na tela**, não se soma a ela (ver "Orçamento de tempo").

## 1. Qual roteiro vale para este deck

| Arquivo | Para quê | Vale para o `slides-campo.html`? |
|---|---|---|
| `roteiro-demo-day.md` | Demo Day, 15/12, 10 min, 17 slides | **Sim.** É a base: a ordem dos blocos, as falas, as fontes, a preparação e o Plano B |
| `roteiro-5min.md` | Aula 14, 10/11, 5 min, 6 slides | **Não.** Cita os slides 1, 5 e 6 de outro deck, e a data já passou. Não mexi nele (o próprio `roteiro-demo-day.md` diz que ele não muda) |
| `guia-de-apresentacao.md` (este) | O porquê, os conceitos e o que mostrar | Sim, por cima do roteiro |

Se a apresentação for de 5 minutos com este deck, use o anexo no fim.

## 2. A linha mestra

Se você se perder, volte a esta sequência. Cada slide de decisão responde à pergunta que o anterior deixou:

1. **Vi um problema nos meus projetos e não o confirmei com ninguém** (slides 1 e 2).
2. **Transformei isso em quatro apostas que se medem** (3).
3. **Cortei o que exigia hardware ou outro sistema** (4). Daí vêm as três decisões:
   - o perfil do operador é permanente e a inscrição guarda o que muda (ADR-001), e isso deixou em aberto qual banco usar;
   - o prazo (9 dias, sozinho) escolheu Flask e SQLite, e o banco relacional **fechou** a dúvida do ADR-001: R2 e R3 viram UNIQUE (ADR-002);
   - sem gateway real, o contrato do sinal tinha de ser o menor possível: HTTP (ADR-003).
4. **Provei ao vivo e por teste** (8 a 13).
5. **Disse o que falta** (14 a 16).

A frase que amarra os ADRs, para dizer na passagem do slide 5 ao 6 e do 6 ao 7:

> O ADR-001 deixou uma pergunta, qual banco. O ADR-002 responde. E o recorte, sem hardware, é o que pede o ADR-003.

## 3. Dois modos de falar

| No slide | No sistema |
|---|---|
| Você **explica**: contexto, decisão, o que descartou, o preço | Você **cala e mostra**: uma frase curta por ação |
| Não leia o que está na tela. A plateia lê mais rápido do que você fala | Na troca de aba, diga **o que vão olhar**, não o que você está fazendo |
| Termine cada ADR com o preço que você pagou | Termine cada demo voltando ao slide: o passo 2 mostra o resultado |

| Tempo | Slides | Onde você está |
|---|---|---|
| 0:00–1:00 | 1, 2 | slide |
| 1:00–1:55 | 3, 4 | slide |
| 1:55–4:05 | 5, 6, 7 | slide (justificar) |
| 4:05–5:15 | 8 | slide → aba Charlie → slide |
| 5:15–6:30 | 9 | slide → aba Bravo → slide |
| 6:30–7:10 | 10 | slide → aba anônima e terminal → slide |
| 7:10–8:25 | 11, 12, 13 | slide |
| 8:25–8:55 | 14 | slide |
| 8:55–10:00 | 15, 16 | slide |
| depois | 17 | perguntas |

Os tempos dos blocos são os do `roteiro-demo-day.md`. A divisão **por slide** dentro de cada bloco (nos cartões da seção 5 e na cola da seção 6) é minha, e é só uma sugestão.

## 4. Controles do deck

Lidos no script do `slides-campo.html`.

| Tecla ou gesto | O que faz |
|---|---|
| `→` `↓` `PageDown` `Espaço` `Enter` | Avança. No slide de demo (8, 9, 10), o primeiro avanço vai do **passo 1 ao passo 2**; só o seguinte troca de slide |
| `←` `↑` `PageUp` `Backspace` | Volta |
| `Home` `End` | Primeiro e último |
| `#8` no endereço | Abre direto o slide 8 (`slides-campo.html#8`) |
| `N` | Liga e desliga as notas |
| `E` | Liga a edição do texto na tela, **gravada no navegador** |
| Clique | Clique nos 75% da direita avança; nos 25% da esquerda volta |

Cuidados:

- **As notas não ficam numa janela à parte.** Aparecem embaixo, na mesma janela do slide. Se o projetor espelhar a tela, a plateia vê. Use `N` só no ensaio e leve a cola (seção 6) no papel ou no celular.
- **Clicar no slide avança.** Não clique na tela para "focar" a janela depois de voltar da demo; use o teclado.
- **Não aperte `E` sem querer.** O que for digitado fica gravado nesse navegador e reaparece no dia.
- O deck tem uma trava: dois comandos em menos de 0,4 s valem um. Um duplo clique do passador não pula o passo 2.
- Plano B em PDF: `Ctrl+P` imprime um slide por página, com as demos já no passo 2. Pelo código do deck; **teste na véspera** e guarde o PDF.

## 5. Os slides, um a um

### Slide 1 · MeshTracker Central (0:00–0:30)

- **Na tela:** o título, os dois problemas e o aviso "Sinais simulados. Problema ainda não confirmado com a federação."
- **Por que abrir assim:** o aviso na primeira tela protege tudo o que vem depois. Cada afirmação seguinte soa como aposta, não como fato. É o princípio 5 do `PRODUCT.md`: o limite é dito como limite.
- **Diga o de sempre (notas).** Acrescente só isto, no lugar de repetir o texto do slide:

> Os dois problemas saíram de olhar para os meus próprios projetos, não de uma pesquisa.

- **Não diga:** "os organizadores sofrem com...", "o problema real é...". Ninguém da federação validou.

### Slide 2 · A central que faltava (0:30–1:00)

- **Na tela:** operational-command → MeshTracker Central → dispositivo MeshTracker; "Nesta demo: sem integração, sem dispositivo, sinais simulados".
- **Porquê:** a malha de rádio dá uma visão local, porque cada dispositivo só enxerga os vizinhos que alcança e esquece quem some por 2 minutos (`docs/proposta.md`). Falta um lugar onde o organizador veja o conjunto. Esse lugar é a central.
- **Conceito:** *LoRa* é um rádio de longo alcance e baixa taxa de dados; *malha* (mesh) é quando os dispositivos se repassam os pacotes. Basta isso. Não entre em firmware.
- **Não diga:** que integra o operational-command ou que usa o dispositivo. A ligação, nesta demo, é só o desenho.

### Slide 3 · Quatro hipóteses (1:00–1:30)

- **Na tela:** H1 a H4, com **3 min** e **10 s** em destaque; H3 e H4 "medido por teste".
- **Por que hipóteses:** uma hipótese é uma aposta com um jeito de saber se você errou (a coluna "Saberemos quando" da Ficha 11). Por isso duas têm tempo e duas têm teste.
- **Por que H1 vem primeiro:** é pré-requisito da H2. Sem inscrição não há o que rastrear. A prioridade é risco × incerteza: H1 e H2 valem 9, H3 vale 4, H4 vale 2 (`docs/hipoteses-e-incrementos.md`).

> A H1 vem primeiro porque é pré-requisito: sem inscrição, não há o que rastrear.

- **Cuidado:** 3 min e 10 s são **metas**, não resultados. O que existe medido são 554 ms e 94 ms, de script.

### Slide 4 · O recorte (1:30–1:55)

- **Na tela:** Dentro (três incrementos, com datas) e Fora (MQTT, gateway real, ordens, objetivos, topologia, integração).
- **O critério do corte, em uma frase:**

> O que exige hardware, infraestrutura ou outro sistema ficou fora. Eram 9 dias até o primeiro incremento, e eu trabalho sozinho.

- **Reserva:** a avaliação pesa o Book em 60% e o MVP em 40%, então o MVP não podia consumir o tempo do Book (ADR-002, Contexto). Cada incremento termina num go/no-go (Ficha 12).
- **Antes de apresentar:** confira no `docs/backlog.md` (linha D) se a trilha dos 10 pontos e o CSV ficaram de fora ou entraram, e ajuste a linha "Desejável" do slide.

### Slide 5 · ADR-001, perfil permanente e inscrição por operação (1:55–2:35)

- **Na tela:** Decidi, Contexto, Descartei, Na demo e nos testes.
- **Fale o porquê, em vez de ler o contexto:**

> O perfil é o cadastro que não muda. A inscrição é o que muda a cada operação: time, classe, dispositivo e consentimento. O consentimento fica na inscrição porque a posição é dado pessoal: quem não se inscreve numa operação não é rastreado nela.

- **Conceito, ADR:** *Architecture Decision Record*. Um registro curto, feito na hora da decisão, com contexto, decisão e consequências (o mínimo, segundo o guia da AWS citado nos ADRs); aqui acrescentei as alternativas e a justificativa. Serve para o que o código não conta: por que Flask? por que HTTP? Se a decisão mudar, nasce outro ADR e o antigo fica "Substituído".
- **Preço (reserva):** mais entidades e mais telas; preciso de um identificador estável do operador e não sei se a federação tem número de registro (dúvida em aberto 3).
- **Cuidado com a base teórica:** o ADR cita o CEUBOOK (2024), e o próprio ADR diz "ainda não li o capítulo". Se perguntarem em que se baseou: "a decisão vem do problema do recadastro; o CEUBOOK foi indicado pela aula e eu ainda não li o capítulo".

### Slide 6 · ADR-002, Flask e SQLite (2:35–3:20)

- **Na tela:** Decidi, rotas → serviços → repositório, Contexto, Descartei, Na demo e nos testes, Preço.
- **Fale o porquê:**

> Escolhi a stack que eu consigo terminar e testar sozinho. A avaliação pesa o Book em 60% e o MVP em 40%, e o MVP não podia comer o tempo do Book.

> E o banco relacional fechou a dúvida do ADR-001: R2 e R3 viram restrição UNIQUE. O banco recusa o duplicado mesmo que o meu código falhe.

- **Conceitos:**
  - *UNIQUE*: o banco se recusa a gravar duas linhas com o mesmo par de valores. R2 é (operador, operação); R3 é (operação, dispositivo). O serviço ainda transforma a recusa numa mensagem na página; o banco é a última barreira (`src/schema.sql`).
  - *Camadas*: **rotas** recebem o HTTP e não têm regra; **serviços** (`servicos.py`) têm a regra; **repositório** tem todo o SQL. Por isso a regra roda no pytest sem subir servidor, com um SQLite temporário.
  - *Consulta a cada 3 s* (em vez de WebSocket): o navegador pergunta à API de tempos em tempos (`INTERVALO_MS = 3000` em `mapa.js`); no WebSocket, o servidor empurraria a mudança.
- **Preço, em voz alta:** sem WebSocket não há tempo real por empurrão; trocar de banco depois exige migração; SQLite sem ORM atende ao consumo pequeno (um organizador, até uns 10 operadores simulados), não a muitos acessos simultâneos.
- **Argumento seu, não escrito no ADR (use só se perguntarem):** o menor limite do sistema é 60 s, então 3 s de atraso não muda o estado que o organizador vê.
- **Reserva:** a stack é da mesma família do modelo OS_OFB do professor (Flask, SQLite, `servicos.py`, pytest), então a Definição de Pronto vale sem adaptação.
- **Base teórica que você pode citar:** Sommerville (2018), seções 2.3.2, 5.4.2 e 6.3.1. **Só ele.** Pressman, Cohn e Gothelf e Seiden aparecem no seu documento como não lidos.

### Slide 7 · ADR-003, HTTP no lugar de MQTT (3:20–4:05)

- **Na tela:** `POST /api/v1/sinais`, os códigos 401, 202, 200 e 201, Contexto, Descartei, Na demo e nos testes.
- **Fale o porquê:**

> A pergunta era: qual é o menor contrato que leva o sinal até a regra e ao mapa? HTTP com JSON. Quem sabe fazer um POST, até o curl, consegue testar.

> O preço: sem a garantia de entrega do MQTT, quem evita o sinal repetido sou eu. Essa é a regra R8.

- **Conceitos:**
  - *Código de resposta*: é o sistema dizendo o que fez com o sinal. **401** não sei quem é você (sem token). **202** recebi, mas não gravo (dispositivo não inscrito: só conta, R7). **200** já tinha (pacote repetido, R8). **201** gravei.
  - *Deduplicação*: reenviar o mesmo pacote (dispositivo + número do pacote) não cria posição nova. O banco garante com UNIQUE (inscrição, pacote).
  - *MQTT*: protocolo em que os dispositivos publicam mensagens num servidor intermediário, o *broker* (aqui seria o Mosquitto), com TLS e permissão por tópico. Sem gateway real, isso seria infraestrutura que não muda o que o organizador vê.
- **Argumento novo, ensaie antes de usar (use só se perguntarem "por que 202 e não um erro?"):** o dispositivo não fez nada errado; ele só não participa da operação. Um erro faria o gateway tentar de novo. O ADR não escreve isso; ele só fixa o 202.
- **Cuidado:** o MQTT "volta com o gateway real, por um novo ADR". Nada disso está pronto.

### Slide 8 · H1, inscrever sem recadastrar (4:05–5:15)

**Passo 1, no slide (até ~10 s).** Meta **3 min**. "Olhem o formulário, que não pede nome, e as três recusas."

- **Por que "não pede nome" importa:** é a prova do ADR-001. O operador já existe; a inscrição só pergunta o que muda.

**No sistema (aba Operação Charlie).** Uma frase por ação; o porquê vai na recusa:

| Ação | Diga | O que isso prova |
|---|---|---|
| Inscrever o Falcão | "Time, classe, dispositivo e consentimento. Nenhum dado pessoal." | R1, ADR-001 |
| Recusa 1: Falcão de novo | "Um operador, uma inscrição por operação. R2." | UNIQUE no banco |
| Recusa 2: Lobo com o MT-01 | "Um dispositivo, um dono por operação. R3." | UNIQUE no banco |
| Recusa 3: Lobo sem consentimento | "Sem consentimento, sem rastreio. R5." | a posição é dado pessoal |

- A recusa aparece **na própria página, em texto**, sem erro 500: é o princípio 2 do `PRODUCT.md`.
- **As três recusas não se cortam** (regra do roteiro). Se o tempo apertar, corte inscrições, não recusas.
- **Não dê F5** depois de uma recusa: reenvia o formulário.

**Passo 2, no slide.** "5 inscritos, nenhum cadastro refeito." R2, R3 e R5 em vermelho (vermelho só para recusa).

> Por script o fluxo levou 554 milissegundos. Isso mede o sistema, não uma pessoa. A meta de 3 minutos é para uma pessoa.

- **Cuidado:** são 31 ações; 3 min dividido por 31 dá uns 5,8 s por ação, margem pequena (`docs/evidencias/funcional.md`, seção 3). Só um ensaio cronometrado diz se a meta fecha. Se você o fizer, troque a fala pelo tempo medido.

### Slide 9 · H2, quem está perdido (5:15–6:30)

**Passo 1, no slide.** Meta **10 s**. Três coisas para olhar: a faixa de contagem, a Coruja com colchetes, o MT-99 só no contador de descartados.

- **Por que os colchetes e o texto "perdido":** o estado nunca depende só da cor (princípio 3 do `PRODUCT.md`). Quem não distingue vermelho de verde ainda lê.

**No sistema (aba mapa da Bravo).**

| Ação | Diga | O que isso prova |
|---|---|---|
| Mapa aberto, setas se movendo | "O mapa pergunta à API a cada 3 segundos. É o preço da stack." | ADR-002 |
| Faixa e marcador da Coruja | "Um perdido: a Coruja. O simulador parou o MT-03 de propósito. O rótulo diz há quanto tempo." | H2, R9 |
| Primeira linha da lista | "A lista põe os perdidos primeiro. É isso que faz a H2 caber em 10 segundos." | H2 |
| Contador de descartados | "O MT-99 não está inscrito: 202, descartado e só contado. R7. Pacote repetido, 200. R8." | ADR-003 |

- **Honestidade:** o perdido é **simulado**. O simulador parou o MT-03; ninguém se perdeu em campo.

**Passo 2, no slide.** A régua dos estados e o **R9: 39 testes**.

- **Conceitos:**
  - *Estado por tempo* (R9): o estado não é guardado; sai de "quanto tempo faz desde o último sinal". Sem sinal (nunca recebeu), ativo (até 60 s), atrasado (61 a 120 s), perdido (acima de 120 s). **60 s ainda é ativo; 120 s ainda é atrasado** (`estado_por_tempo` em `servicos.py`).
  - *Relógio injetado*: o "agora" é um parâmetro das funções. O teste avança o relógio sem esperar 2 minutos de verdade.
  - *Valor-limite*: testar um abaixo, no limite e um acima (59, 60, 61 e 119, 120, 121) é onde erros de "menor que / menor ou igual" aparecem.

> Esperar dois minutos a cada teste seria inviável. Por isso o "agora" é um parâmetro, e os testes avançam o relógio nos limites: 59, 60, 61, 119, 120 e 121.

- **Se perguntarem por que 60 s e 120 s:** o 120 s casa com os 2 minutos em que o dispositivo esquece quem some (proposta), mas **não há justificativa escrita** para esses números nem teste com organizador. Diga que são configuráveis (`MESHTRACKER_ATRASADO_S` e `MESHTRACKER_PERDIDO_S`).

### Slide 10 · H3 e H4, observador e API (6:30–7:10)

**Passo 1, no slide.** Dois lados: H3 no navegador, H4 no terminal.

**No sistema.**

| Onde | Ação | Diga | O que isso prova |
|---|---|---|---|
| Aba anônima (observador) | mostrar a Bravo | "O observador vê lista e mapa. Não tem botão de iniciar, alterar ou inscrever." | R10 |
| Terminal | `pytest ... -k observador_recebe_403` | "Como a tela não tem formulário, o 403 aparece no teste. Toda escrita dele é recusada. Passou." | R10 no servidor |
| Terminal | curl 1, sem token | "Sem token, 401." | R11 |
| Terminal | curl 2, com token | "Com token, 201." | H4 |
| Terminal | curl 2 de novo | "O mesmo sinal, 200: duplicado." | R8 |

- **Conceitos:**
  - **401 e 403 são diferentes.** 401: não sei quem é você (sem token). 403: sei quem é, mas você não pode (o observador tentando escrever).
  - *Esconder o botão não é segurança.* O servidor recusa a escrita do observador mesmo se alguém montar a requisição na mão. Por isso o teste vale mais do que a tela.
- **Por que H4 importa:** se o simulador e o curl usam só a API, trocar a fonte (app de celular, gateway) não muda a regra.
- **Cuidado:** use só o MT-01 no curl. O MT-03 reviveria o perdido.

**Passo 2, no slide.** Os quatro códigos, com 403 e 401 em vermelho (recusas).

### Slide 11 · Testes por regra (7:10–7:50)

- **Na tela:** **528 testes**, 66 de segurança, e barras de R1 a R11.
- **Fale o porquê, antes do número:**

> O número não é o ponto. O ponto é que cada regra tem testes com o nome dela, de 4 na R5 a 39 na R9, a do tempo.

- **Pergunta que pode vir: "as barras somam 148, não 528".** Está certo. As barras contam só os testes com o prefixo da regra (`test_r9_`...). O resto cobre rotas, API, segurança, simulador e telas. Por arquivo, contados em 16/11: `test_api` 109, `test_servicos_inc2` 90, `test_seguranca` 66, `test_servicos` 63, `test_rotas` 54, `test_visual` 54, `test_rotas_acesso` 38, `test_simulador` 26, `test_funcional` 21, `test_demo_seed` 7.
- **Por que a R9 é a mais alta, e o que o 39 quer dizer:** boa parte são **casos parametrizados**: o mesmo teste roda com 59, 60, 61, 119, 120 e 121 s, e de novo com outros limites configurados (10 e 25, 300 e 900, 10 e 20). O pytest conta cada caso como um teste. Se perguntarem, diga isso: são 39 testes coletados, não 39 comportamentos diferentes.
- **Antes de apresentar:** o `--collect-only` conta testes, não prova que passam. Rode `python -m pytest -q` inteiro (leva ~1 min) e confira "passed".

### Slide 12 · Revisão de segurança (7:50–8:10)

- **Na tela:** S-1 a S-5, todos de severidade baixa; quatro corrigidos, um aceito.
- **Fale o porquê:**

> Revisei porque o sistema guarda a posição de uma pessoa. Quatro achados eu corrigi. O quinto eu aceitei de propósito, e isso também é uma decisão: o token na linha de comando fica no histórico, e o Guia manda usar a variável de ambiente.

- **Conceitos:** *bandit* lê o código Python procurando padrões inseguros; *pip-audit* confere as dependências contra vulnerabilidades conhecidas. S-3: o tempo da resposta do login revelava quais usuários existem (com login inexistente a resposta levava ~0,12 ms, contra ~128 ms com login válido), e a correção confere a senha contra um hash falso. S-4: o simulador seguia um redirecionamento levando o token junto.
- **Cuidado:** "nenhuma vulnerabilidade conhecida" vale para 08/11. Rode de novo na véspera (comandos no `roteiro-demo-day.md`, "Preparação", item 3).
- **Limite da revisão (`docs/evidencias/seguranca.md`):** o modelo de ameaça é um notebook que só escuta em `127.0.0.1`. Não é uma revisão para expor o sistema na internet, e a pasta `scripts/` e as bibliotecas em `static/vendor/` ficaram de fora.

### Slide 13 · Reprodução pelo Guia (8:10–8:25)

- **Na tela:** clone limpo → venv novo → só o Guia; 08/11 (382 testes, travou no PowerShell) e 10/11 (528 testes, nenhum passo travou).
- **Fale o porquê:**

> Isso é o critério do Incremento 3: se só eu consigo rodar, o projeto não está pronto. Refiz com as telas novas: 528 testes passaram. Quem reproduziu fui eu.

- **Ressalva que o seu próprio documento faz:** a reprodução de 10/11 foi feita **por você com um agente**, não por outra pessoa (`docs/evidencias/reproducao-v1.md`). Se perguntarem "alguém de fora seguiu o Guia?", a resposta é não. O item 6 da Definição de Pronto ("outra pessoa consegue executar") fica com ressalva.
- **Atenção:** a fala do slide 13 no `roteiro-demo-day.md` é a de 08/11 e **está desatualizada**. Vale a das notas do deck.

### Slide 14 · O que mudou desde a Aula 14 (8:25–8:55)

- **Na tela:** a mesma tela de mapa antes e agora, com três marcas.
- **Fale o porquê:**

> Mudou a identidade: moldura preta, faixa com a contagem por estado, colchetes no perdido. Não mudou a regra, e os botões têm os mesmos nomes.

- **Reserva, se perguntarem por que esse visual:** direção que você confirmou em 08/11, "briefing tático pré-missão" sobre a base do deck suíço, sem nada copiado de jogos e sem armas, insígnias ou brasões (`PRODUCT.md`, Brand Commitments). Os colchetes servem ao estado: o perdido se vê sem depender da cor.

### Slide 15 · Limites (8:55–9:30)

- **Na tela:** "Validação com a federação: ainda não aconteceu e não tem data" e três linhas.
- **Por que abrir com o limite maior:** dito por você, vira honestidade; descoberto por outro, vira falha. É o princípio 5 do `PRODUCT.md`.
- **Conceito, LGPD:** posição de uma pessoa identificável é dado pessoal. O que o sistema **faz**: exige consentimento por inscrição (R5), nunca grava a posição de quem não está inscrito (R7), deixa o observador só ler (R10). O que **falta**: o prazo de guarda das posições (dúvida em aberto 2).
- **Não diga** "está de acordo com a LGPD". Diga as três medidas e o que falta.
- **A federação não se corta**, nem com o tempo apertado.

### Slide 16 · Próximos passos (9:30–10:00)

- **Na tela:** app de celular e gateway MQTT → o mesmo contrato HTTP → MeshTracker Central; "Nada disso está pronto".
- **Por que o desenho é este:** é a consequência do ADR-003. O contrato HTTP é o que torna barato trocar a fonte do sinal (H4).
- **Por que a federação vem primeiro:** é o que falta para saber se o problema é real; sem isso, crescer o escopo é crescer sobre uma aposta.
- **Não diga** que testou com dispositivo real: não testou.

### Slide 17 · Obrigado, perguntas (depois dos 10 min)

- Quatro pistas na tela: código (tag `v1.0`, planejada), API, Guia, evidências.
- As perguntas mais prováveis estão no `roteiro-demo-day.md`, seção "Perguntas prováveis", com fonte. As novas estão na seção 7 deste guia.

## 6. Cola de bolso (imprima uma página)

| Tempo | Slide | Onde | Ação | Frase-chave |
|---|---|---|---|---|
| 0:00 | 1 | slide | começar | "Não confirmei isso com a federação." |
| 0:30 | 2 | slide | `→` | "Nesta demo, a ligação é só o desenho." |
| 1:00 | 3 | slide | `→` | "H1 vem primeiro: sem inscrição, não há o que rastrear." |
| 1:30 | 4 | slide | `→` | "Fora: o que exige hardware, infraestrutura ou outro sistema." |
| 1:55 | 5 | slide | `→` | "Perfil permanente, inscrição guarda o que muda." |
| 2:35 | 6 | slide | `→` | "O banco fechou a dúvida do ADR-001: UNIQUE." |
| 3:20 | 7 | slide | `→` | "O menor contrato. O preço: a deduplicação é minha, R8." |
| 4:05 | 8 | slide, **aba Charlie**, slide | `→` · Falcão · 3 recusas · 4 inscrições · voltar · `→` | "R2, R3, R5." |
| 5:15 | 9 | slide, **aba Bravo**, slide | `→` · apontar faixa, Coruja, contador · voltar · `→` | "Perdido: mais de 120 s." |
| 6:30 | 10 | slide, **aba anônima + terminal**, slide | `→` · pytest · curl 1 · curl 2 · curl 2 · voltar · `→` | "401, 201, 200." |
| 7:10 | 11 | slide | `→` | "Cada regra tem testes com o nome dela." |
| 7:50 | 12 | slide | `→` | "O quinto eu aceitei de propósito." |
| 8:10 | 13 | slide | `→` | "Quem reproduziu fui eu." |
| 8:25 | 14 | slide | `→` | "Mudou a identidade, não a regra." |
| 8:55 | 15 | slide | `→` | "A federação: não aconteceu, sem data." |
| 9:30 | 16 | slide | `→` | "Nada disso está pronto." |
| 10:00 | 17 | slide | `→` | "Obrigado." |

## 7. Perguntas difíceis que o roteiro não cobre

As 12 respostas do `roteiro-demo-day.md` continuam valendo. Estas são novas.

| Pergunta | Resposta curta | Fonte |
|---|---|---|
| As barras somam 148 e a suíte tem 528. Por quê? | As barras contam só o prefixo da regra. O resto é rotas, API, segurança, simulador e telas | contagem de 16/11, seção do slide 11 |
| Por que 60 s e 120 s? | O 120 s casa com o esquecimento do dispositivo; os números são meus, configuráveis, sem teste com organizador | `docs/proposta.md`; R9 |
| Por que não WebSocket? | Um organizador, uns 10 dispositivos, consulta a cada 3 s. O preço é não ter empurrão do servidor | ADR-002 (Consequências) |
| O SQLite aguenta? | Aguenta o consumo previsto: um organizador, uma operação por vez, até uns 10 operadores simulados. Não é para muitos acessos simultâneos | ADR-002 (Contexto, Consequências) |
| Por que 202 e não um erro para o não inscrito? | O ADR fixa o 202 e a contagem (R7). A razão de ser 202 é um argumento novo (ver slide 7); ensaie antes | ADR-003 |
| Os 554 ms e 94 ms provam a H1 e a H2? | Não. Medem o fluxo no sistema, não uma pessoa. A meta humana só se confirma com ensaio cronometrado | `docs/evidencias/funcional.md`, seção 3 |
| Em que livros se baseou? | Sommerville, que li nas seções 2.3.2, 5.4.2 e 6.3.1. O CEUBOOK foi indicado pela aula, e eu não li o capítulo. Os demais autores das Fichas não li | `docs/hipoteses-e-incrementos.md`; ADR-001 |
| Alguém de fora reproduziu o Guia? | Não. Reproduzi eu, com um agente. O item 6 da Definição de Pronto fica com ressalva | `docs/evidencias/reproducao-v1.md` |
| Cumpriu os go/no-go? | Confirme no Book (Ficha 16) antes de responder. Em `docs/hipoteses-e-incrementos.md` consta só que nenhum havia sido registrado até 01/11 | `docs/hipoteses-e-incrementos.md` |

## 8. O que não dizer

| Não diga | Diga |
|---|---|
| "A federação validou" ou "os organizadores precisam" | "Não confirmei com a federação" |
| "Testei com o dispositivo" | "Os sinais são simulados" |
| "O organizador levou X segundos" | "O script levou 554 ms; a meta humana é 3 min" (ou o tempo do ensaio, se existir) |
| "Li Pressman, Cohn, Gothelf e Seiden" | Só Sommerville (2.3.2, 5.4.2, 6.3.1) |
| "Outra pessoa reproduziu o Guia" | "Eu reproduzi, com um agente" |
| "Está de acordo com a LGPD" | "Exige consentimento, não grava quem não está inscrito, observador só lê; falta o prazo de guarda" |
| "Integra o operational-command" | "Nesta demo, não integra" |
| "O MQTT já funciona" | "Volta com o gateway real. Nada disso está pronto" |

## 9. Orçamento de tempo

O `roteiro-demo-day.md` fecha 1.173 palavras em 10 min (117 por minuto), com 59 s de folga. As falas novas **substituem** a leitura do contexto que já está nos slides 5, 6 e 7 (o corte de tempo do roteiro já manda dizer só a decisão e a alternativa descartada), e encurtam as falas dos slides 12, 13 e 14.

As linhas `>` deste guia somam **404 palavras**, mas a maioria troca uma linha das notas. Minha estimativa do **acréscimo líquido é de uns 50 palavras, perto de 25 s**, o que deixa uns 30 s dos 59 s de folga para cliques e troca de aba. É estimativa, não medida: **refaça a conta depois de escolher quais falas usar**, e confirme no ensaio cronometrado. Para recontar as linhas `>` deste arquivo, na raiz do repositório:

```bash
awk '/^### Slide|^## /{if(n)print n"\t"t; t=$0; n=0} /^> /{sub(/^> /,""); n+=NF} END{if(n)print n"\t"t}' docs/apresentacao/guia-de-apresentacao.md
```

Ordem de corte se estourar, da primeira para a última:

1. A frase do relógio injetado (slide 9, passo 2): volta nas perguntas.
2. O terceiro curl (o 200), no slide 10.
3. O contexto dos ADRs: diga só a decisão, o que descartou e o preço.
4. O slide 14: diga "mudou a identidade, os botões são os mesmos".
5. **Nunca corte:** as três recusas, o limite da federação, o aviso de que os sinais são simulados.

## 10. Véspera e manhã (só o que o deck acrescenta)

O resto está em `roteiro-demo-day.md`, "Preparação".

- [ ] **Versionar o deck.** Hoje `slides-campo.html` e `vendor/ORIGEM.md` estão modificados e as **quatro fontes `.woff2` estão fora do git** (`git status`). O deck as lê de `vendor/fonts/`. Numa máquina sem elas, o texto cai na fonte padrão e a diagramação se desmancha. Faça o commit antes de levar o deck.
- [ ] Abrir `slides-campo.html` direto do arquivo, no projetor, em `#1`. Passar os 17 slides e os três passos 1→2 com o teclado.
- [ ] Conferir o que o deck já resolveu e o roteiro ainda marca como pendente: marcador 6 (528 testes, conferido em 16/11), 8 (reprodução, feita em 10/11) e 9 (prints em `docs/evidencias/v1/`, que existem: são 8).
- [ ] Conferir o que continua pendente: tag `v1.0` (1), trilha e CSV (2), tempos humanos de H1 e H2 (3 e 5), faixa com 1 perdido e 4 ativos (4), bandit e pip-audit de novo (7), suíte verde (10), situação da federação (11).
- [ ] **Ensaio cronometrado**, com gravação de tela. É ele que dá o tempo humano das metas de 3 min e 10 s e o vídeo do Plano B.
- [ ] Gerar e guardar o PDF do deck (`Ctrl+P`), como Plano B.
- [ ] O `roteiro-demo-day.md` está atrás do deck em três pontos: a fala do slide 13, os marcadores 8 e 9 e a nota de que `docs/evidencias/v1/` está vazia. Vale o deck.
- [ ] O `PRODUCT.md` ainda diz que o deck oficial é o suíço (`slides-suico.html`). Se for apresentar o Carta de Campo, atualize essa linha.

## Anexo: versão de 5 minutos com este deck

O `slides-campo.html` é de 10 minutos. Se a apresentação for de 5, o roteiro antigo (`roteiro-5min.md`) tem as falas, e estes são os slides, em ordem. Navegue com `#n` ou com as setas.

| Tempo | Slides | O que fazer |
|---|---|---|
| 0:00–0:30 | 1 | problema, usuário, "não confirmei com a federação" |
| 0:30–1:30 | 8 | H1 ao vivo, com as três recusas |
| 1:30–3:00 | 9 | mapa ao vivo, perdido, descartados |
| 3:00–3:45 | 10 | observador e API |
| 3:45–4:30 | 6, 7 | uma frase de decisão e uma de preço por ADR (o ADR-001 já saiu na demo da H1) |
| 4:30–5:00 | 15 | os limites; a federação não se corta |

Pule 2, 3, 4, 5, 11, 12, 13, 14, 16 e 17. Os slides 8, 9 e 10 abrem no passo 1 quando você chega por `#8`, `#9` ou `#10`.
