#!/bin/bash
# API Examples - примеры использования Interview API

# Установите переменную с адресом вашего сервера
# Для локального сервера:
SERVER="http://localhost:8080"

# Для развёрнутого на Render.com:
# SERVER="https://interview-api-xxxx.onrender.com"

echo "==================================================================="
echo "Interview API - Примеры использования"
echo "==================================================================="
echo "Сервер: $SERVER"
echo ""

# ========== Пример 1: Проверка статуса сервера ==========
echo "1️⃣  ПРОВЕРКА СТАТУСА СЕРВЕРА"
echo "──────────────────────────────────────────────────────────────────"
echo "Запрос:"
echo "GET /interview/health"
echo ""
echo "Ответ:"
curl -s -X GET "$SERVER/interview/health"
echo ""
echo ""

# ========== Пример 2: Вход с корректными данными ==========
echo "2️⃣  ВХОД С КОРРЕКТНЫМИ ДАННЫМИ"
echo "──────────────────────────────────────────────────────────────────"
echo "Запрос:"
echo "POST /interview/login"
echo "Body: {\"login\":\"testuser\",\"passkey\":\"testpass\"}"
echo ""
echo "Ответ:"
LOGIN_RESPONSE=$(curl -s -X POST "$SERVER/interview/login" \
  -H "Content-Type: application/json" \
  -d '{"login":"testuser","passkey":"testpass"}')

echo "$LOGIN_RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$LOGIN_RESPONSE"
echo ""

# Извлекаем sessionId для следующих примеров
SESSION_ID=$(echo "$LOGIN_RESPONSE" | grep -o '"sessionId":"[^"]*"' | cut -d'"' -f4)
echo "Полученный sessionId: $SESSION_ID"
echo ""
echo ""

# ========== Пример 3: Получение информации о пользователе ==========
if [ ! -z "$SESSION_ID" ]; then
  echo "3️⃣  ПОЛУЧЕНИЕ ИНФОРМАЦИИ О ПОЛЬЗОВАТЕЛЕ"
  echo "──────────────────────────────────────────────────────────────────"
  echo "Запрос:"
  echo "GET /interview/getInfo?sessionId=$SESSION_ID"
  echo ""
  echo "Ответ:"
  curl -s -X GET "$SERVER/interview/getInfo?sessionId=$SESSION_ID" \
    | python3 -m json.tool 2>/dev/null || \
    curl -s -X GET "$SERVER/interview/getInfo?sessionId=$SESSION_ID"
  echo ""
  echo ""
fi

# ========== Пример 4: Вход с разными пользователями ==========
echo "4️⃣  ВХОД С ДРУГИМИ ПОЛЬЗОВАТЕЛЯМИ"
echo "──────────────────────────────────────────────────────────────────"

echo "Пользователь: admin (пароль: admin123)"
ADMIN_RESPONSE=$(curl -s -X POST "$SERVER/interview/login" \
  -H "Content-Type: application/json" \
  -d '{"login":"admin","passkey":"admin123"}')

echo "$ADMIN_RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$ADMIN_RESPONSE"
echo ""

ADMIN_SESSION=$(echo "$ADMIN_RESPONSE" | grep -o '"sessionId":"[^"]*"' | cut -d'"' -f4)

if [ ! -z "$ADMIN_SESSION" ]; then
  echo "Информация администратора:"
  curl -s -X GET "$SERVER/interview/getInfo?sessionId=$ADMIN_SESSION" \
    | python3 -m json.tool 2>/dev/null || \
    curl -s -X GET "$SERVER/interview/getInfo?sessionId=$ADMIN_SESSION"
fi
echo ""
echo ""

# ========== Пример 5: Вход с неверными данными ==========
echo "5️⃣  ВХОД С НЕВЕРНЫМИ ДАННЫМИ (ошибка 401)"
echo "──────────────────────────────────────────────────────────────────"
echo "Запрос:"
echo "POST /interview/login"
echo "Body: {\"login\":\"wronguser\",\"passkey\":\"wrongpass\"}"
echo ""
echo "Ответ:"
curl -s -w "\nHTTP Status: %{http_code}\n" -X POST "$SERVER/interview/login" \
  -H "Content-Type: application/json" \
  -d '{"login":"wronguser","passkey":"wrongpass"}' \
  | python3 -m json.tool 2>/dev/null || \
  curl -s -w "\nHTTP Status: %{http_code}\n" -X POST "$SERVER/interview/login" \
  -H "Content-Type: application/json" \
  -d '{"login":"wronguser","passkey":"wrongpass"}'
echo ""
echo ""

# ========== Пример 6: Получение информации с неверным sessionId ==========
echo "6️⃣  ПОЛУЧЕНИЕ ИНФОРМАЦИИ С НЕВЕРНЫМ SESSIONID (ошибка 401)"
echo "──────────────────────────────────────────────────────────────────"
echo "Запрос:"
echo "GET /interview/getInfo?sessionId=invalid_session_id_123"
echo ""
echo "Ответ:"
curl -s -w "\nHTTP Status: %{http_code}\n" -X GET "$SERVER/interview/getInfo?sessionId=invalid_session_id_123" \
  | python3 -m json.tool 2>/dev/null || \
  curl -s -w "\nHTTP Status: %{http_code}\n" -X GET "$SERVER/interview/getInfo?sessionId=invalid_session_id_123"
echo ""
echo ""

# ========== Пример 7: Swagger UI ==========
echo "7️⃣  SWAGGER UI ДОКУМЕНТАЦИЯ"
echo "──────────────────────────────────────────────────────────────────"
echo "Откройте в браузере интерактивную документацию API:"
echo "$SERVER/swagger-ui.html"
echo ""
echo "OpenAPI JSON спецификация:"
echo "$SERVER/api-docs"
echo ""
echo "==================================================================="
echo "✅ Примеры использования завершены!"
echo "==================================================================="