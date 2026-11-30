pipeline {
    agent any
    triggers {
        pollSCM('H/2 * * * *')
    }
    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Build Image') {
            steps { sh 'docker build -t my-nginx:${BUILD_NUMBER} .' }
        }
        stage('Run Container') {
            steps {
                sh '''
                    docker rm -f my-nginx || true
                    docker run -d --name my-nginx -p 80:80 my-nginx:${BUILD_NUMBER}
                '''
            }
        }
        stage('Verify') {
            steps { sh 'sleep 3 && curl -s http://localhost' }
        }
    }
}
