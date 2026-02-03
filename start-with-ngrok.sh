#!/bin/bash

echo "🍎 Запуск Mini App с ngrok для Telegram..."
echo ""

# Проверка Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js не установлен!"
    echo "   Установите: brew install node"
    exit 1
fi

# Проверка ngrok
if ! command -v ngrok &> /dev/null; then
    echo "❌ ngrok не установлен!"
    echo ""
    echo "Установите ngrok:"
    echo "  brew install ngrok"
    echo ""
    echo "Или скачайте с: https://ngrok.com/download"
    exit 1
fi

# Проверка зависимостей
if [ ! -d "node_modules" ]; then
    echo "📦 Устанавливаю зависимости..."
    npm install
    echo ""
fi

echo "🚀 Запускаю сервер на порту 3000..."
echo ""

# Запуск сервера в фоне
npm start &
SERVER_PID=$!

# Ждем немного, чтобы сервер запустился
sleep 2

echo "🌐 Запускаю ngrok туннель..."
echo ""
echo "⚠️  ВАЖНО: Скопируйте HTTPS URL из ngrok и используйте его в @BotFather"
echo "   Команда в BotFather: /newapp"
echo ""
echo "   Для остановки нажмите Ctrl+C"
echo ""

# Запуск ngrok
ngrok http 3000

# При остановке ngrok, останавливаем и сервер
kill $SERVER_PID 2>/dev/null
