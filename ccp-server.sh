#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PY="${PYTHON_PATH:-$ROOT/.venv/bin/python}"
PID_FILE="/tmp/cheat-clip-pro-backend.pid"
LOG_FILE="/tmp/cheat-clip-pro-backend.log"
HOST="${HOST:-0.0.0.0}"
PORT="${PORT:-8000}"

read_pid() {
  [[ -f "$PID_FILE" ]] || return 1
  local value
  value="$(cat "$PID_FILE" 2>/dev/null || true)"
  [[ "$value" =~ ^[0-9]+$ ]] || return 1
  printf '%s' "$value"
}

is_running() {
  local pid
  pid="$(read_pid)" || return 1
  kill -0 "$pid" 2>/dev/null
}

status() {
  if is_running; then
    local pid
    pid="$(read_pid)"
    echo "RUNNING (PID $pid)"
    echo "API:  http://127.0.0.1:$PORT"
    echo "Docs: http://127.0.0.1:$PORT/docs"
    echo "Log:  $LOG_FILE"
  else
    echo "STOPPED"
    rm -f "$PID_FILE"
  fi
}

start() {
  [[ -f "$ROOT/backend/main.py" ]] || { echo "ERROR: backend/main.py tidak ditemukan di $ROOT"; exit 1; }
  [[ -x "$PY" ]] || { echo "ERROR: Python venv tidak ditemukan/eksekusi: $PY"; echo "Buat venv dan install backend/requirements.txt terlebih dahulu."; exit 1; }

  "$PY" -c 'import fastapi, uvicorn, httpx; import backend.main' || {
    echo "ERROR: dependency backend belum lengkap atau backend.main gagal diimpor."
    echo "Jalankan: .venv/bin/python -m pip install -r backend/requirements.txt"
    exit 1
  }

  if is_running; then
    echo "Backend sudah berjalan."
    status
    return
  fi
  rm -f "$PID_FILE"

  if command -v curl >/dev/null 2>&1 && curl -fsS --max-time 2 "http://127.0.0.1:$PORT/docs" -o /dev/null; then
    echo "ERROR: port $PORT sudah melayani HTTP; periksa proses yang menggunakan port tersebut."
    exit 1
  fi

  cd "$ROOT"
  nohup env PYTHONPATH="$ROOT" HOST="$HOST" PORT="$PORT" "$PY" -m uvicorn backend.main:app --host "$HOST" --port "$PORT" >>"$LOG_FILE" 2>&1 </dev/null &
  local pid=$!
  printf '%s\n' "$pid" > "$PID_FILE"

  for _ in {1..15}; do
    if ! kill -0 "$pid" 2>/dev/null; then
      echo "ERROR: backend berhenti saat startup. Log terakhir:"
      tail -n 60 "$LOG_FILE" || true
      rm -f "$PID_FILE"
      exit 1
    fi
    if command -v curl >/dev/null 2>&1 && curl -fsS --max-time 2 "http://127.0.0.1:$PORT/docs" -o /dev/null; then
      echo "Backend berhasil berjalan."
      status
      return
    fi
    sleep 1
  done
  echo "Backend sedang start atau belum merespons. Periksa: bash ccp-server.sh logs"
  status
}

stop() {
  if ! is_running; then
    echo "Backend sudah berhenti."
    rm -f "$PID_FILE"
    return
  fi
  local pid
  pid="$(read_pid)"
  kill "$pid" 2>/dev/null || true
  for _ in {1..10}; do
    kill -0 "$pid" 2>/dev/null || { rm -f "$PID_FILE"; echo "Backend dihentikan."; return; }
    sleep 1
  done
  kill -KILL "$pid" 2>/dev/null || true
  rm -f "$PID_FILE"
  echo "Backend dihentikan."
}

logs() {
  touch "$LOG_FILE"
  tail -n 60 "$LOG_FILE"
}

case "${1:-}" in
  start) start ;;
  status) status ;;
  logs) logs ;;
  stop) stop ;;
  *)
    echo "Penggunaan: bash ccp-server.sh {start|status|logs|stop}"
    exit 2
    ;;
esac
