// Sample Jenkins Pipeline
pipeline {
  agent any
  stages {
    stage('Checkout'){ steps{ checkout scm } }
    stage('Terraform'){
      steps{
        dir('terraform'){
          sh 'terraform init'
          sh 'terraform apply -auto-approve'
        }
      }
    }
    stage('Configure'){
      steps{
        sh 'ansible-playbook -i ansible/inventory.ini ansible/install-apache.yml'
      }
    }
  }
}
