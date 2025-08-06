#!/bin/bash

# Скрипт для проверки переменных окружения

echo "Environment Check..."
errors=0

# Проверка APP_VERSION
if [ -z "$APP_VERSION" ]; then
  echo "[ERROR] Переменная APP_VERSION не установлена."
  errors=$((errors + 1))
elif [ "$APP_VERSION" != "v1.0-release" ]; then
  echo "[WARNING] Установлена неактуальная версия APP_VERSION: $APP_VERSION. Ожидалась v1.0-release."
else
  echo "[OK] APP_VERSION установлена в значение: $APP_VERSION"
fi

# Проверка CONFIG_PATH
if [ -z "$CONFIG_PATH" ]; then
  echo "[ERROR] Переменная CONFIG_PATH не установлена."
  errors=$((errors + 1))
else
  echo "[OK] CONFIG_PATH установлена в значение: $CONFIG_PATH"
fi

# Итог
if [ $errors -eq 0 ]; then
  echo "Environment check passed! ✅"
else
  echo "Обнаружены ошибки в настройке окружения. ❌"
fi

