pipeline {

    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/mahammadbasha009/Infra_CICD.git'
            }
        }

        stage('Terraform Init') {
            steps {
                dir('terraform') {
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir('terraform') {
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('terraform') {
                    sh 'terraform plan'
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('terraform') {
                    sh 'terraform apply -auto-approve'
                }
            }
        }

        stage('Update Inventory') {
            steps {
                sh 'bash scripts/update_inventory.sh'
            }
        }

        stage('Copy SSH Key') {
            steps {
                sh 'bash scripts/copy_key.sh'
            }
        }

        stage('Ansible Ping') {
            steps {
                sh 'ansible all -i ansible/inventory.ini -m ping'
            }
        }

        stage('Deploy Apache') {
            steps {
                sh 'ansible-playbook -i ansible/inventory.ini ansible/install-apache.yml'
            }
        }

    }

    post {

        success {
            echo "Infrastructure Deployment Successful"
        }

        failure {
            echo "Deployment Failed"
        }

    }

}