#!/bin/bash

# Простой запуск без Node.js (только frontend)

echo "🍎 Запуск простого сервера для просмотра..."

cd public

if command -v python3 &> /dev/null; then
    echo "✅ Запускаю Python сервер на http://localhost:8000"
    echo "   Откройте в браузере: http://localhost:8000"
    echo ""
    echo "   Для остановки нажмите Ctrl+C"
    echo ""
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "✅ Запускаю Python сервер на http://localhost:8000"
    echo "   Откройте в браузере: http://localhost:8000"
    echo ""
    echo "   Для остановки нажмите Ctrl+C"
    echo ""
    python -m SimpleHTTPServer 8000
else
    echo "❌ Python не найден!"
    echo "   Установите Python или используйте Node.js версию"
    exit 1
fi
