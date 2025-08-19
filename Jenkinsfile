pipeline {
  agent any
  
  environment {
    IMAGE_NAME = "mod4-sprint-app"
    IMAGE_TAG = "latest"
    APP_PORT = "9090"   // Cambia aquí el puerto externo si quieres
    CONTAINER_NAME = "demo-ci-cd"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build') {
      steps {
        sh 'mvn -B clean compile'
      }
    }

    stage('Test') {
      steps {
        sh 'mvn -B test'
      }
      post {
        always {
          junit '**/target/surefire-reports/*.xml'
        }
      }
    }

    stage('Package') {
      steps {
        sh 'mvn -B package -DskipTests'
      }
      post {
        success {
          archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
        }
      }
    }

    stage('Build Docker Image') {
      steps {
        sh "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} ."
      }
    }

    stage('Run Container') {
      steps {
        sh "docker rm -f ${CONTAINER_NAME} || true"
        sh "docker run -d --name ${CONTAINER_NAME} -p ${APP_PORT}:8080 ${IMAGE_NAME}:${IMAGE_TAG}"
      }
    }

    // Opcional: si deseas subir a tu ACR (descomenta cuando tengas credenciales configuradas en Jenkins)
    /*
    stage('Push to Registry') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'acr-credentials', usernameVariable: 'ACR_USER', passwordVariable: 'ACR_PASS')]) {
          sh "echo $ACR_PASS | docker login pruebaregistrytito.azurecr.io -u $ACR_USER --password-stdin"
          sh "docker tag ${IMAGE_NAME}:${IMAGE_TAG} pruebaregistrytito.azurecr.io/${IMAGE_NAME}:${IMAGE_TAG}"
          sh "docker push pruebaregistrytito.azurecr.io/${IMAGE_NAME}:${IMAGE_TAG}"
        }
      }
    }
    */
  }
}
