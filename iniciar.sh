#!/usr/bin/env bash
#
# iniciar.sh: sobe o MeshTracker Central para a demo.
#
# O que faz, nesta ordem:
#   1. usa o .venv (se ele não existir, cria e instala o requirements.txt);
#   2. usa o MESHTRACKER_TOKEN do seu ambiente ou gera um novo;
#   3. cria os dados da demo, só se o banco estiver vazio;
#   4. sobe o app e, depois, o simulador (o MT-03 para aos 20 s e fica perdido
#      em uns 2 minutos);
#   5. fica em primeiro plano. Ctrl+C encerra o app e o simulador.
#
# Uso: ./iniciar.sh [--zerar] [--porta N] [--sem-simulador] [-h]
#
#   --zerar          apaga instance/meshtracker.db e recria os dados da demo
#                    (pergunta antes, se houver terminal)
#   --porta N        porta do app (padrão: 5000)
#   --sem-simulador  sobe só o app
#
# Variáveis que você pode definir antes: MESHTRACKER_TOKEN,
# MESHTRACKER_SENHA_ORGANIZADOR e MESHTRACKER_SENHA_OBSERVADOR (mínimo de
# 8 caracteres; valem só quando o banco é criado), MESHTRACKER_DB.
# Os logs ficam em instance/logs/.

set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$RAIZ"

PORTA=5000
ZERAR=0
SIMULADOR=1

uso() {
  sed -n '2,/^$/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//; s/^#$//'
}

while [ $# -gt 0 ]; do
  case "$1" in
    --zerar) ZERAR=1 ;;
    --sem-simulador) SIMULADOR=0 ;;
    --porta)
      [ $# -ge 2 ] || { echo "--porta precisa de um número." >&2; exit 2; }
      PORTA="$2"
      shift
      ;;
    -h|--help) uso; exit 0 ;;
    *) echo "Opção desconhecida: $1" >&2; uso >&2; exit 2 ;;
  esac
  shift
done

case "$PORTA" in
  ''|*[!0-9]*) echo "--porta precisa ser um número, recebi '$PORTA'." >&2; exit 2 ;;
esac

porta_aberta() {
  (exec 3<>"/dev/tcp/127.0.0.1/$1") 2>/dev/null
}

PIDS=()
encerrar() {
  trap - EXIT
  if [ "${#PIDS[@]}" -gt 0 ]; then
    for pid in "${PIDS[@]}"; do
      kill "$pid" 2>/dev/null || true
    done
    wait 2>/dev/null || true
    echo
    echo "Encerrado: app e simulador parados."
  fi
}
trap encerrar EXIT
trap 'exit 130' INT TERM

# --- 1. Ambiente virtual ----------------------------------------------------
if [ ! -x .venv/bin/python ]; then
  echo ">> Criando o .venv e instalando as dependências (só na primeira vez)..."
  python3 -m venv .venv
  .venv/bin/python -m pip install -q -r requirements.txt
fi
PY="$RAIZ/.venv/bin/python"

# --- 2. Porta livre (antes de qualquer coisa destrutiva) -----------------------
if porta_aberta "$PORTA"; then
  echo "A porta $PORTA já está em uso. Encerre o que roda nela ou use --porta N." >&2
  exit 1
fi

# --- 3. Token do gateway ----------------------------------------------------
if [ -z "${MESHTRACKER_TOKEN:-}" ]; then
  MESHTRACKER_TOKEN="$("$PY" -c 'import secrets; print(secrets.token_urlsafe(24))')"
fi
export MESHTRACKER_TOKEN

# --- 4. Banco e dados da demo -----------------------------------------------
BANCO="${MESHTRACKER_DB:-$RAIZ/instance/meshtracker.db}"
mkdir -p "$RAIZ/instance/logs"

if [ "$ZERAR" -eq 1 ] && [ -e "$BANCO" ]; then
  if [ -t 0 ]; then
    read -r -p "Apagar $BANCO e recomeçar do zero? [s/N] " resposta
    case "$resposta" in
      s|S|sim|SIM) ;;
      *) echo "Cancelado. Nada foi apagado."; exit 1 ;;
    esac
  fi
  rm -f "$BANCO" "$BANCO-wal" "$BANCO-shm" "$BANCO-journal"
  echo ">> Banco apagado."
fi

SENHAS_NOVAS=0
if SAIDA_SEED="$("$PY" src/demo_seed.py 2>&1)"; then
  SENHAS_NOVAS=1
  echo ">> Dados da demo criados."
  printf '%s\n' "$SAIDA_SEED" | sed '/^Próximos passos:/,$d'
elif grep -q "já tem dados" <<<"$SAIDA_SEED"; then
  echo ">> O banco já tem dados: mantido como está (use --zerar para recomeçar)."
else
  echo "$SAIDA_SEED" >&2
  exit 1
fi

# --- 5. App -----------------------------------------------------------------
LOG_APP="instance/logs/app.log"
LOG_SIM="instance/logs/simulador.log"
export PYTHONUNBUFFERED=1

"$PY" src/app.py --porta "$PORTA" >"$LOG_APP" 2>&1 &
APP_PID=$!
PIDS+=("$APP_PID")

pronto=0
for _ in $(seq 1 50); do
  if porta_aberta "$PORTA"; then pronto=1; break; fi
  if ! kill -0 "$APP_PID" 2>/dev/null; then break; fi
  sleep 0.3
done
if [ "$pronto" -ne 1 ]; then
  echo "O app não subiu. Últimas linhas de $LOG_APP:" >&2
  tail -n 15 "$LOG_APP" >&2
  exit 1
fi

# --- 6. Simulador -----------------------------------------------------------
if [ "$SIMULADOR" -eq 1 ]; then
  "$PY" src/simulador.py --url "http://127.0.0.1:$PORTA" --parar MT-03 --apos 20 \
    >"$LOG_SIM" 2>&1 &
  PIDS+=("$!")
fi

# --- 7. Resumo --------------------------------------------------------------
echo
echo "MeshTracker Central no ar: http://127.0.0.1:$PORTA"
if [ "$SENHAS_NOVAS" -eq 0 ]; then
  echo "Login: organizador e observador. As senhas deste banco não podem ser lidas;"
  echo "se não souber, rode com --zerar."
fi
if [ "$SIMULADOR" -eq 1 ]; then
  echo "Simulador ligado: o MT-03 para aos 20 s e vira 'perdido' depois de uns 2 min."
  echo "Abra: Operações > Operação Bravo > Abrir mapa."
else
  echo "Simulador desligado (--sem-simulador)."
fi
echo
echo "Para o terminal da demo (curl e pytest), cole:"
echo "  export MESHTRACKER_TOKEN=\"$MESHTRACKER_TOKEN\""
echo
echo "Logs: $LOG_APP e $LOG_SIM"
echo "Ctrl+C encerra tudo."

wait "$APP_PID" || {
  echo "O app parou. Veja $LOG_APP." >&2
  exit 1
}
