pipeline {
    agent any

    options {
    timestamps()
    skipDefaultCheckout(true)
}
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