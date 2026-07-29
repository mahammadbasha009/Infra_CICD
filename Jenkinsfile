pipeline {

    agent any

    stages {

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