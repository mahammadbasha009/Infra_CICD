pipeline {

    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/mahammadbasha009/Infra_CICD.git'
            }
        }

        stage('Infrastructure Deployment') {
            steps {
                bat 'call scripts\\deploy.bat'
            }
        }

    }

    post {

        success {
            echo 'Infrastructure Deployment Successful'
        }

        failure {
            echo 'Infrastructure Deployment Failed'
        }

    }

}