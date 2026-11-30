pipeline {
    agent any
    triggers { pollSCM('H/2 * * * *') }
    environment {
        IMAGE = 'lokendrapandit22/my-nginx'
    }
    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Build Image') {
            steps {
                sh 'docker build -t $IMAGE:${BUILD_NUMBER} -t $IMAGE:latest .'
            }
        }
        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds',
                                 usernameVariable: 'DH_USER', passwordVariable: 'DH_PASS')]) {
                    sh '''
                        echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin
                        docker push $IMAGE:${BUILD_NUMBER}
                        docker push $IMAGE:latest
                        docker logout
                    '''
                }
            }
        }
        stage('Run Container') {
            steps {
                sh '''
                    docker rm -f my-nginx || true
                    docker run -d --name my-nginx -p 80:80 $IMAGE:${BUILD_NUMBER}
                '''
            }
        }
        stage('Verify') {
            steps { sh 'sleep 3 && curl -s http://localhost' }
        }
    }
}
