pipeline {
    agent any

    options {
        timestamps()
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out Terraform project from GitHub'
                checkout scm
            }
        }

        stage('Terraform Version') {
            steps {
                echo 'Checking Terraform installation'
                sh 'terraform --version'
            }
        }
    }
}