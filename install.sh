#!/bin/bash

echo "🍎 Установка зависимостей для Фрукты Дома..."

# Проверка Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js не установлен!"
    echo ""
    echo "Установите Node.js одним из способов:"
    echo "1. Через Homebrew: brew install node"
    echo "2. Скачайте с https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js найден: $(node --version)"
echo "✅ npm найден: $(npm --version)"
echo ""

# Установка зависимостей
echo "📦 Устанавливаю зависимости..."
npm install

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Все зависимости установлены!"
    echo ""
    echo "Для запуска сервера выполните:"
    echo "  npm start"
    echo ""
    echo "Или для разработки с автоперезагрузкой:"
    echo "  npm run dev"
else
    echo "❌ Ошибка при установке зависимостей"
    exit 1
fi
