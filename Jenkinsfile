pipeline {
  agent any
 
  options {
    buildDiscarder(logRotator(numToKeepStr: '10'))
    timeout(time: 15, unit: 'MINUTES')
    disableConcurrentBuilds()
  }
 
  parameters {
    choice(
      name: 'DEPLOY_ENV',
      choices: ['staging', 'production'],
      description: 'Каталог-назначение для имитации развёртывания'
    )
    booleanParam(
      name: 'RUN_TESTS',
      defaultValue: true,
      description: 'Выполнять проверки собранного приложения'
    )
  }
 
  environment {
    APP_NAME = 'trip-budget-calculator'
    BUILD_DIR = 'dist'
  }
 
  stages {
    stage('Подготовка') {
      steps {
        echo "Подготовка сборки #${env.BUILD_NUMBER}"
        sh 'chmod +x scripts/*.sh'
        sh 'rm -rf dist deploy *.tar.gz'
      }
    }
 
    stage('Сборка') {
      steps {
        echo 'Формирование дистрибутива приложения'
        sh './scripts/build.sh'
      }
    }
 
    stage('Тестирование') {
      when {
        expression { return params.RUN_TESTS }
      }
      steps {
        echo 'Проверка собранного дистрибутива'
        sh './scripts/test.sh'
      }
    }
 
    stage('Статический анализ') {
      steps {
        echo 'Проверка исходных файлов'
        sh './scripts/analyze.sh'
      }
    }
 
    stage('Упаковка') {
      steps {
        sh 'tar -czf ${APP_NAME}-${BUILD_NUMBER}.tar.gz dist'
        archiveArtifacts artifacts: '*.tar.gz, dist/**', fingerprint: true
      }
    }
 
    stage('Развёртывание') {
      steps {
        echo "Имитация развёртывания: ${params.DEPLOY_ENV}"
        sh './scripts/deploy.sh "$DEPLOY_ENV"'
        archiveArtifacts artifacts: 'deploy/**', fingerprint: true
      }
    }
  }
 
  post {
    always {
      echo "Сборка #${env.BUILD_NUMBER}: ${currentBuild.currentResult}"
    }
    success {
      echo "Конвейер успешно завершён. Окружение: ${params.DEPLOY_ENV}"
    }
    failure {
      echo 'Конвейер остановлен из-за ошибки. Проверьте Console Output.'
    }
  }
}
