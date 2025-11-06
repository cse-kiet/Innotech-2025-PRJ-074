#!/usr/bin/env bash
# ==========================================
# 🚀 FraudShield Backend Runner (Custom)
# ==========================================

APP_NAME="FraudShield Backend"
APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_PATH="$APP_DIR/venv"
LOG_FILE="$APP_DIR/backend.log"
FASTAPI_APP="src/fastapi_service:app"
PORT=8001

echo "=========================================="
echo "🚀 Starting $APP_NAME..."
echo "📁 Working Directory: $APP_DIR"
echo "=========================================="

# ------------------------------------------
# 1️⃣ Activate virtual environment
# ------------------------------------------
if [ -d "$VENV_PATH" ]; then
  echo "🔹 Activating virtual environment..."
  # shellcheck disable=SC1091
  if [ -f "$VENV_PATH/Scripts/activate" ]; then
    source "$VENV_PATH/Scripts/activate"
  elif [ -f "$VENV_PATH/bin/activate" ]; then
    source "$VENV_PATH/bin/activate"
  else
    echo "❌ Could not find activate script in venv. Exiting."
    exit 1
  fi
else
  echo "⚠️ No virtual environment found at $VENV_PATH"
  echo "Creating new one..."
  python -m venv venv
  source venv/Scripts/activate || source venv/bin/activate
fi

# ------------------------------------------
# 2️⃣ Install dependencies (if needed)
# ------------------------------------------
if [ -f "requirements.txt" ]; then
  echo "🔹 Installing dependencies (if missing)..."
  pip install -q -r requirements.txt
else
  echo "⚠️ No requirements.txt found, skipping dependency check."
fi

# ------------------------------------------
# 3️⃣ Start FastAPI app
# ------------------------------------------
echo "🔹 Starting FastAPI on port $PORT..."
echo "🔹 Logs will also be written to $LOG_FILE"
echo "=========================================="

uvicorn "$FASTAPI_APP" --host 0.0.0.0 --port "$PORT" --reload | tee "$LOG_FILE"
