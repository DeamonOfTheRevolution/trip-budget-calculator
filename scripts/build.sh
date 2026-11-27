#!/bin/sh
# Формирование готовой версии приложения.
set -eu
 
APP_VERSION=$(cat VERSION)
BUILD_NUMBER=${BUILD_NUMBER:-local}
BUILD_DATE=$(date '+%d.%m.%Y %H:%M')
BUILD_DIR=${BUILD_DIR:-dist}
 
echo "Версия: $APP_VERSION"
echo "Номер сборки: $BUILD_NUMBER"
 
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"
 
sed \
  -e "s/{{VERSION}}/$APP_VERSION/g" \
  -e "s/{{BUILD_NUMBER}}/$BUILD_NUMBER/g" \
  -e "s/{{BUILD_DATE}}/$BUILD_DATE/g" \
  src/index.template.html > "$BUILD_DIR/index.html"
 
cp src/styles.css "$BUILD_DIR/styles.css"
cp src/app.js "$BUILD_DIR/app.js"
 
cat > "$BUILD_DIR/build-info.txt" <<EOF
application=trip-budget-calculator
version=$APP_VERSION
build=$BUILD_NUMBER
date=$BUILD_DATE
EOF
 
echo "Сборка завершена. Файлов: $(find "$BUILD_DIR" -type f | wc -l)"
