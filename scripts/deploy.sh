#!/bin/sh
# Имитация развёртывания: копирование дистрибутива в локальный каталог.
set -eu
 
ENVIRONMENT=${1:-staging}
case "$ENVIRONMENT" in
  staging|production) ;;
  *) echo "Неизвестное окружение: $ENVIRONMENT"; exit 2 ;;
esac
 
SOURCE=${BUILD_DIR:-dist}
TARGET="deploy/$ENVIRONMENT"
 
if [ ! -d "$SOURCE" ]; then
  echo "ОШИБКА: сначала необходимо выполнить сборку"
  exit 1
fi
 
rm -rf "$TARGET"
mkdir -p "$TARGET"
cp -R "$SOURCE"/. "$TARGET"/
 
test -s "$TARGET/index.html"
echo "Развёртывание в '$ENVIRONMENT' выполнено: $TARGET"
