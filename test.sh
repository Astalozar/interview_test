#!/bin/bash
# Скрипт для локального тестирования API

echo "=== Тестирование Interview API ==="
echo ""

# 1. Проверка здоровья сервера
echo "1. Проверка здоровья сервера..."
curl -X GET "http://localhost:8080/interview/health"
echo -e "\n"

# 2. Вход с корректными данными
echo "2. Вход с логином 'testuser' и паролем 'testpass'..."
SESSION=$(curl -s -X POST "http://localhost:8080/interview/login" \
  -H "Content-Type: application/json" \
  -d '{"login":"testuser","passkey":"testpass"}' | grep -o '"sessionId":"[^"]*"' | cut -d'"' -f4)
echo "Полученный sessionId: $SESSION"
echo ""

# 3. Получение информации о пользователе
if [ ! -z "$SESSION" ]; then
  echo "3. Получение информации о пользователе..."
  curl -X GET "http://localhost:8080/interview/getInfo?sessionId=$SESSION"
  echo -e "\n"
fi

# 4. Попытка входа с неверными данными
echo "4. Попытка входа с неверными данными..."
curl -X POST "http://localhost:8080/interview/login" \
  -H "Content-Type: application/json" \
  -d '{"login":"wronguser","passkey":"wrongpass"}'
echo -e "\n"

# 5. Попытка получить информацию с неверным sessionId
echo "5. Попытка получить информацию с неверным sessionId..."
curl -X GET "http://localhost:8080/interview/getInfo?sessionId=invalid_session"
echo -e "\n"

echo "=== Тестирование завершено ==="