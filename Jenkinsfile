pipeline {
    agent any

    options {
    timestamps()
    skipDefaultCheckout(true)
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
        stage('Terraform Format Check') {
            steps {
                echo 'Checking Terraform formatting'
                sh 'terraform fmt -check -recursive'
    }
}
stage('Terraform Init') {
    steps {
        echo 'Initializing Terraform'

        withCredentials([
            string(credentialsId: 'aws-access-key-id', variable: 'AWS_ACCESS_KEY_ID'),
            string(credentialsId: 'aws-secret-access-key', variable: 'AWS_SECRET_ACCESS_KEY')
        ]) {
            dir('environments/dev') {
                withEnv(['AWS_DEFAULT_REGION=ap-south-1']) {
                    sh 'terraform init -input=false'
                }
            }
        }
    }
}

stage('Terraform Validate') {
    steps {
        echo 'Validating Terraform configuration'
        dir('environments/dev') {
            sh 'terraform validate'
        }
    }
}

stage('Checkov Security Scan') {
    steps {
        echo 'Scanning Terraform configuration for security issues'
        dir('environments/dev') {
            sh 'checkov -d . --framework terraform'
        }
    }
}
    }
}