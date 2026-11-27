#!/bin/sh
# Упрощённый статический анализ исходных файлов.
set -eu
 
echo "Проверка обязательных исходных файлов..."
for file in src/index.template.html src/styles.css src/app.js scripts/build.sh scripts/test.sh scripts/deploy.sh; do
  if [ ! -s "$file" ]; then
    echo "ОШИБКА: отсутствует или пуст файл $file"
    exit 1
  fi
done
 
echo "Поиск незавершённых TODO/FIXME..."
if grep -nE 'TODO|FIXME' src/*; then
  echo "ОШИБКА: найдены незавершённые пометки"
  exit 1
fi
 
echo "Проверка возможных секретов..."
if grep -nEi '(password|api[_-]?key|secret)[[:space:]]*=' src/*; then
  echo "ОШИБКА: возможное попадание секрета в исходный код"
  exit 1
fi
 
echo "Статический анализ завершён успешно."
