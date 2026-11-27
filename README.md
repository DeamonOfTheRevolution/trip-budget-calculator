# Калькулятор бюджета поездки
 
Небольшое браузерное приложение для предварительной оценки бюджета поездки.
 
## Использование
Откройте `src/index.template.html` в браузере для просмотра исходного макета.
Для готовой версии запустите `./scripts/build.sh`, затем откройте
`dist/index.html`.
 
## Сборка и проверки
- `./scripts/build.sh` — создаёт каталог dist;
- `./scripts/test.sh` — проверяет собранный дистрибутив;
- `./scripts/analyze.sh` — выполняет статические проверки;
- `./scripts/deploy.sh staging` — копирует файлы в deploy/staging.
 
## CI/CD
Конвейер Jenkins описан в `Jenkinsfile`. В Jenkins создайте Pipeline
с определением Pipeline script from SCM, укажите Git URL репозитория,
ветку `*/main` и путь `Jenkinsfile`.
