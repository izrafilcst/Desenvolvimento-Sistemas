# MeshTracker Central

Painel web para acompanhar ao vivo a posição e o estado dos operadores em operações de airsoft, a partir da rede LoRa do MeshTracker (nesta demo, com sinais simulados). É o meu projeto do Ciclo 2 de Desenvolvimento de Sistemas (Engenharia de Computação, CEUB, 2026/2).

**Aluno:** Rafael Alves de Sousa Costa · **RA:** 22304563

## Por que este projeto existe

Nas operações de airsoft da Federação do Distrito Federal e entorno, o organizador precisa inscrever os jogadores e acompanhar o que acontece em campo. Eu desenvolvo o operational-command, um sistema web para gerir operações, e o MeshTracker, um dispositivo com GPS e rádio LoRa que forma uma rede entre os jogadores sem depender de internet. Faltava ligar os dois.

Dois problemas me motivaram. O primeiro é que, sem um perfil permanente, o operador teria de se cadastrar de novo a cada operação, mesmo sendo a mesma pessoa. O segundo é que, pelo desenho do firmware, cada dispositivo só enxerga os vizinhos que alcança e esquece quem some por 2 minutos, então o organizador não tem uma visão geral. Ainda não conversei com a federação sobre isso: é o que percebo olhando para o meu próprio projeto.

## Em que ponto está

Book v1 revisado em 01/11/2026: o escopo foi recortado para caber nos incrementos do Ciclo 2 (ADR-002 e ADR-003).

Em 08/11/2026 ficou pronta a demo do MVP para a Aula 14 (10/11), no branch `demo/mvp-10-11`. Ela já cobre os três incrementos: cadastro permanente do operador, operação com situação, inscrição por operação, sinais filtrados e sem duplicata, estado do operador, mapa ao vivo, papel de observador, API `/api/v1` com token e Guia de reprodução. As regras R1 a R11 têm testes. Os operadores são simulados; a validação foi feita só pelo autor. A tag `v1.0` fica para a entrega do Incremento 3, em 08/12.

## O que entra em cada incremento

- **Incremento 1 (até 10/11):** cadastro permanente do operador, operação com situação e inscrição por operação (time, classe, dispositivo e consentimento), com as regras R1 a R6 testadas e os dados persistidos no SQLite.
- **Incremento 2 (até 24/11):** simulador, sinais só de dispositivos inscritos e sem duplicata, estado do operador (ativo, atrasado ou perdido), mapa ao vivo e papel de observador (regras R7 a R10).
- **Incremento 3 (até 08/12):** API `/api/v1` documentada, com token do gateway (R11), Guia de reprodução e release v1.0.

O Demo Day é em 15/12.

## O que fica de fora

MQTT, gateway real, ordens, objetivos, topologia da malha e integração com o operational-command. Exigem hardware, infraestrutura ou outro sistema, e a troca de stack e de contrato está registrada nos ADR-002 e ADR-003.

## Como executar

Com Python 3.12 ou mais novo, num ambiente virtual, o projeto instala, testa e roda com três comandos:

```
pip install -r requirements.txt
python -m pytest -q
python src/app.py
```

O app abre em http://127.0.0.1:5000. A API está documentada em [docs/api.md](docs/api.md), e o [Guia de reprodução](docs/guia-de-reproducao.md) traz cada passo com a explicação e os problemas comuns.

### Tutorial: ligar o sistema com o mapa ao vivo (Linux)

Você vai usar dois terminais: um para o app e outro para o simulador. Os comandos são de bash e valem também para macOS e Git Bash. Eu os rodei num Linux com Python 3.12.3. No Windows, a versão do PowerShell está no fim desta seção.

Precisa de Python 3.12 ou mais novo com o módulo `venv`. No Debian e no Ubuntu, se o `python3 -m venv` reclamar do `ensurepip`, instale com `sudo apt install python3-venv`.

**1. Na primeira vez, prepare o ambiente** (na raiz do repositório, terminal 1):

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python -m pytest -q
```

Todos os testes devem passar: a última linha é só `N passed`. A suíte leva mais de um minuto.

**2. Gere o token do gateway.** O token é a senha que o simulador (e, depois, o gateway real) usa para mandar sinais à API. O app e o simulador precisam do mesmo valor, e ele não fica guardado em arquivo nenhum, só na variável de ambiente do terminal:

```bash
export MESHTRACKER_TOKEN="$(python -c 'import secrets; print(secrets.token_urlsafe(24))')"
echo "$MESHTRACKER_TOKEN"
```

O `echo` mostra o valor para você copiá-lo para o terminal 2. Sem token, o app sobe, mas a API de sinais responde sempre 401 (R11).

**3. Na primeira vez, crie os dados da demo** (o seed não usa o token):

```bash
python src/demo_seed.py
```

O seed cria 5 operadores e as operações Alfa (encerrada), Bravo (em curso, alimentada pelo simulador) e Charlie (planejada e vazia). Ele também cria os usuários `organizador` e `observador` e imprime as senhas **uma única vez**: anote-as agora, porque o banco guarda só o hash e não dá para ler a senha depois. Para escolher as senhas em vez de aceitar as geradas, veja [Valores que você gera ou descobre](#valores-que-você-gera-ou-descobre).

**4. Terminal 1, o app** (o mesmo terminal dos passos anteriores, que já tem o ambiente e o token):

```bash
python src/app.py
```

O aviso `WARNING: This is a development server` é esperado. Deixe o terminal aberto.

**5. Terminal 2, o simulador:**

```bash
cd caminho/do/repositório
source .venv/bin/activate
export MESHTRACKER_TOKEN="o-mesmo-token"
python src/simulador.py --url http://127.0.0.1:5000 --parar MT-03 --apos 20
```

O simulador imprime uma linha por sinal: `201 gravado` é posição aceita, `202 descartado` é o MT-99, que não está inscrito, e `200 duplicado` é um pacote que ele reenvia de propósito (R8). O `--parar MT-03 --apos 20` corta os sinais do MT-03 depois de 20 s: ele fica atrasado depois de 60 s sem sinal e perdido depois de 120 s. No teste no Linux, a Coruja (MT-03) ficou atrasada aos 63 s e perdida aos 121 s.

**6. No navegador**, abra http://127.0.0.1:5000, entre como `organizador` com a senha do passo 3 e vá em Operações → Operação Bravo → Abrir mapa. Você deve ver cinco setas se movendo, o painel de operadores ao lado e o contador de descartados subindo por causa do MT-99.

**Para desligar**, aperte Ctrl+C nos dois terminais. **Para recomeçar do zero**, apague `instance/meshtracker.db` e rode o seed de novo.

### Valores que você gera ou descobre

O app não traz senha nem token no código: tudo isto você cria ou define na primeira execução. Rode os comandos abaixo na raiz do repositório, com o ambiente virtual ativo.

| Valor | De onde vem | Onde fica | Se perdeu |
|---|---|---|---|
| Token do gateway (`MESHTRACKER_TOKEN`) | Você gera, no passo 2 | Só na variável de ambiente de cada terminal. Não vai para o banco nem para arquivo | Leia do terminal ou do app em execução (abaixo). Se não achar, gere outro e reinicie o app e o simulador |
| Senha de `organizador` e `observador` | O seed gera e imprime uma vez, ou você define antes do seed | Só o hash, em `instance/meshtracker.db` | Não dá para recuperar. Crie outro usuário ou recomece do zero |
| Login e papel dos usuários | O seed (`organizador` e `observador`) ou o comando `criar-usuario` | Tabela `usuario` do banco | Liste com o comando abaixo |
| Chave de sessão do Flask | O app cria sozinho na primeira execução | `instance/.secret_key` | Nada a fazer. Se o arquivo for apagado, o app cria outra e as sessões abertas deixam de valer |
| Número de cada operação | O seed numera na ordem: Alfa 1, Bravo 2, Charlie 3 | Banco | Aparece no endereço da página, como em `/operacoes/2/mapa` |

**Ver o token que o terminal tem:**

```bash
echo "${MESHTRACKER_TOKEN:-vazio}"
```

**Ver o token que o app em execução está usando** (só no Linux, no mesmo usuário que subiu o app). Serve quando você perdeu o terminal onde gerou o token:

```bash
tr '\0' '\n' < /proc/$(pgrep -fx 'python src/app.py')/environ | grep '^MESHTRACKER_TOKEN=' | cut -d= -f2
```

Sem saída, o app subiu sem token. Se você subiu com `--porta`, troque o padrão do `pgrep` pela linha inteira, por exemplo `'python src/app.py --porta 5001'`.

**Conferir se o app aceita o token do seu terminal:**

```bash
curl -s -o /dev/null -w "%{http_code}\n" http://127.0.0.1:5000/api/v1/situacao -H "Authorization: Bearer $MESHTRACKER_TOKEN"
```

200 (ou 404, se nenhuma operação estiver em curso) quer dizer que o token vale. 401 quer dizer que o terminal e o app têm valores diferentes, ou que o app subiu sem token.

**Listar os usuários e os papéis:**

```bash
python -c "import sqlite3; [print(l, p) for l, p in sqlite3.connect('instance/meshtracker.db').execute('select login, papel from usuario')]"
```

A saída é uma linha por usuário (`organizador organizador`, `observador observador`). As senhas não aparecem, porque o banco só guarda o hash.

**Escolher as senhas em vez de aceitar as geradas** (antes do seed, com no mínimo 8 caracteres cada). Nesse caso o seed não imprime senha nenhuma:

```bash
export MESHTRACKER_SENHA_ORGANIZADOR="escolha-uma-senha"
export MESHTRACKER_SENHA_OBSERVADOR="escolha-outra-senha"
python src/demo_seed.py
```

**Criar outro usuário** (papel `organizador` ou `observador`; o comando pede a senha duas vezes, e ela não aparece na tela):

```bash
python src/app.py criar-usuario ana.lima observador
```

**Perdi a senha do organizador.** Não há como lê-la. Você tem duas saídas: criar outro usuário organizador com o comando acima, ou recomeçar do zero, o que apaga operadores, operações e sinais. O `criar-usuario` não pede login, então só quem tem acesso ao shell da máquina consegue usá-lo.

### Tutorial no Windows (PowerShell)

Os mesmos seis passos, com a sintaxe do PowerShell:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python -m pytest -q

$env:MESHTRACKER_TOKEN = python -c "import secrets; print(secrets.token_urlsafe(24))"
$env:MESHTRACKER_TOKEN
python src/demo_seed.py
python src/app.py
```

No terminal 2, ative o ambiente, defina `$env:MESHTRACKER_TOKEN = "o-mesmo-token"` e rode `python src/simulador.py --url http://127.0.0.1:5000 --parar MT-03 --apos 20`. Se o PowerShell recusar o `Activate.ps1`, rode antes `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`. No Git Bash, a ativação é `source .venv/Scripts/activate`. Os comandos da seção "Valores que você gera ou descobre" que usam `/proc` e `pgrep` só existem no Linux.

### Para mexer no layout e no front

| Tela | Endereço | Arquivos |
|---|---|---|
| Login | `/login` | `src/templates/login.html` |
| Operadores | `/operadores` | `src/templates/operadores.html` |
| Operações | `/operacoes` | `src/templates/operacoes.html` |
| Uma operação (inscrição, recusas, transições) | `/operacoes/3` (Charlie) | `src/templates/operacao.html` |
| Mapa ao vivo | `/operacoes/2/mapa` (Bravo) | `src/templates/mapa.html`, `src/static/js/mapa.js`, `src/static/css/mapa.css` |
| Moldura comum (menu, seletor de tema, mensagens) | todas | `src/templates/base.html`, `src/templates/_mensagens.html`, `src/static/css/app.css`, `src/static/js/tema.js` |

- O visual segue o [`DESIGN.md`](DESIGN.md): tokens, tabela de estados, componentes e a seção "Como levar para o Figma". O contexto do produto (usuário, modo de cada superfície, o que não pode aparecer) está no [`PRODUCT.md`](PRODUCT.md). O CSS fica em `app.css` (base, moldura e páginas comuns) e `mapa.css`, sem framework, e as fontes (Archivo e Chivo Mono) em `src/static/vendor/fonts/`. O app não tem build de front-end: o que você salva é o que o navegador recebe.
- **Tema:** o padrão é o modo Sistema (as telas seguem o esquema claro ou escuro do sistema, e o mapa fica sempre escuro). O seletor na moldura troca para Claro ou Escuro, e a escolha fica guardada no navegador.
- **Mudou CSS ou JS:** recarregue a página com Ctrl+F5. **Mudou um template:** pare o app (Ctrl+C) e suba de novo, porque ele roda sem o modo de depuração.
- Para ver a tela do observador, entre com o usuário `observador` numa janela anônima.
- Os prints de todas as telas, do organizador e do observador, em 1440 e 390 de largura, estão em [docs/design/telas/](docs/design/telas/), com o `LEIAME.md` que explica como importá-los no Figma. Os prints da Aula 14 ficam em `docs/evidencias/` como histórico. Os slides ficam em `docs/apresentacao/` e abrem direto no navegador (setas para navegar, N para as notas); sirva a pasta `docs/`, e não `docs/apresentacao/`, para as imagens carregarem.
- Depois de qualquer mudança, rode `python -m pytest -q`. Alguns testes conferem o HTML: o observador não pode ver formulários, todo formulário leva o `csrf_token` e nenhum texto vindo do servidor entra no mapa por `innerHTML`.

## Como regenerar o Caderno e o Kit

O Caderno (PDF) e o Kit (Excel) são gerados por scripts em `scripts/`. O Caderno precisa do LibreOffice Writer (`sudo apt install libreoffice-writer`) e os dois, de um ambiente virtual:

```
python3 -m venv .venv
.venv/bin/pip install -r scripts/requirements.txt
.venv/bin/python scripts/preencher_kit.py
.venv/bin/python scripts/gerar_caderno.py
```

O modelo do Kit precisa estar na pasta pai do repositório, com o nome padrão (`Kit_Artefatos_Aula_10_Jornada_do_Conhecimento_Ciclo_2_CEUB_v1.2.xlsx`), ou ser indicado com `--modelo CAMINHO`.

## Estrutura

```
README.md
PRODUCT.md                                usuário, propósito, modos das superfícies e o que não pode aparecer
DESIGN.md                                 identidade visual: tokens, estados, componentes e Figma
docs/
  Caderno_Aula7_MeshTracker_Central.pdf   caderno de dinâmicas preenchido
  Kit_Aula10_MeshTracker_Central.xlsx     kit de artefatos da Aula 10 preenchido
  proposta.md                             proposta de uma página (Ficha 8)
  backlog.md                              escopo, regras, fluxo e critérios de aceite (Ficha 6)
  dinamicas.md                            método, matriz de decisão e pitch
  historias.md                            histórias de usuário e critérios de aceitação (Ficha 13)
  hipoteses-e-incrementos.md              hipóteses, incrementos e go/no-go (Fichas 11 e 12)
  api.md                                  contrato da API /api/v1, com exemplos em curl
  guia-de-reproducao.md                   do clone ao mapa com o simulador
  adr/
    ADR-001-perfil-e-inscricao.md         perfil permanente separado da inscrição
    ADR-002-stack-flask-sqlite.md         Flask e SQLite no lugar da stack MEVN
    ADR-003-gateway-por-http.md           sinais do gateway por HTTP no lugar de MQTT
  evidencias/                             prints, tempos e revisão de segurança (Aula 14 e v1/)
  design/telas/                           prints das telas para o Figma e recortes para o deck
  apresentacao/                           roteiros (5 min e Demo Day) e slides (suíço e briefing)
requirements.txt                          dependências para instalar, testar e rodar
requirements-dev.txt                      bandit e pip-audit, para a revisão de segurança
scripts/                                  gerador do Caderno e do Kit
src/
  app.py                                  create_app(), servidor e comando criar-usuario
  config.py                               variáveis de ambiente
  paginas.py  api.py                      rotas das páginas e da API (sem regra de negócio)
  auth.py                                 login, papéis (R10) e token do gateway (R11)
  servicos.py                             regras de negócio R1 a R9
  repositorio.py  db.py  schema.sql       todo o SQL, conexão e esquema do SQLite
  simulador.py                            operadores simulados, só pela API
  demo_seed.py                            dados da demo
  templates/  static/                     páginas Jinja, CSS, mapa.js, tema.js, Leaflet e fontes
tests/                                    pytest: serviços, páginas, API, simulador, segurança e roteiro
```

## Projetos relacionados

- **MeshTracker:** firmware para ESP32-S3 com GPS e rede mesh LoRa de 433 MHz.
- **operational-command:** aplicação web para gerir operações. A demo é independente: não integra nem reaproveita código do operational-command (ADR-002).
