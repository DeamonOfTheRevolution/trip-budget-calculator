#!/bin/sh
# Проверка результата сборки. Любая ошибка приводит к ненулевому коду возврата.
set -eu
 
DIST=${BUILD_DIR:-dist}
VERSION=$(cat VERSION)
PASSED=0
FAILED=0
 
check_file() {
  name=$1
  file=$2
  if [ -f "$file" ]; then
    echo "[ OK ] $name"
    PASSED=$((PASSED + 1))
  else
    echo "[FAIL] $name"
    FAILED=$((FAILED + 1))
  fi
}
 
check_text() {
  name=$1
  file=$2
  value=$3
  if grep -Fq "$value" "$file"; then
    echo "[ OK ] $name"
    PASSED=$((PASSED + 1))
  else
    echo "[FAIL] $name"
    FAILED=$((FAILED + 1))
  fi
}
 
check_file "HTML-страница создана" "$DIST/index.html"
check_file "Таблица стилей скопирована" "$DIST/styles.css"
check_file "JavaScript скопирован" "$DIST/app.js"
check_file "Метаданные сборки созданы" "$DIST/build-info.txt"
check_text "В HTML подставлена версия" "$DIST/index.html" "$VERSION"
check_text "В HTML присутствует форма" "$DIST/index.html" 'budget-form'
check_text "В JS реализован расчёт" "$DIST/app.js" 'calculateBudget'
if grep -Fq '{{' "$DIST/index.html"; then
  echo "[FAIL] В HTML остались метки шаблона"
  FAILED=$((FAILED + 1))
else
  echo "[ OK ] В HTML нет меток шаблона"
  PASSED=$((PASSED + 1))
fi
 
echo "Проверок пройдено: $PASSED; ошибок: $FAILED"
if [ "$FAILED" -ne 0 ]; then
  exit 1
fi
echo "Все проверки успешно пройдены."
