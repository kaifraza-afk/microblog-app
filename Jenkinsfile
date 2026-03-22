pipeline {
    agent any
    environment {
        DOCKERHUB_CREDENTIALS = credentials('dockerhub-id')
        IMAGE_NAME = "yourdockerhubusername/microblog-app"
    }
    stages {
        stage('Checkout') {
            steps { git 'https://github.com/yourusername/microblog-app.git' }
        }
        stage('Build Docker Image') {
            steps { script { docker.build("${IMAGE_NAME}:latest") } }
        }
        stage('Push Docker Image') {
            steps { script {
                docker.withRegistry('', 'DOCKERHUB_CREDENTIALS') {
                    docker.image("${IMAGE_NAME}:latest").push()
                }
            }}
        }
    }
}