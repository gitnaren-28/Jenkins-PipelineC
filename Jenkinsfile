
pipeline {
    agent any

    parameters {
        string(
            name: 'AWS_PROFILE',
            defaultValue: 'jenkins-sso',
            description: 'AWS CLI SSO profile configured on the Jenkins agent'
        )

        string(
            name: 'AWS_REGION',
            defaultValue: 'us-east-1',
            description: 'AWS region for the S3 bucket'
        )
    }

    environment {
        TF_IN_AUTOMATION  = 'true'
        TF_INPUT          = 'false'
        TF_VAR_aws_region = "${params.AWS_REGION}"
        AWS_PROFILE       = "${params.AWS_PROFILE}"
        AWS_REGION        = "${params.AWS_REGION}"
        AWS_DEFAULT_REGION = "${params.AWS_REGION}"
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo 'Building the application'
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests'
            }
        }

        stage('Terraform Init') {
            steps {
                dir('terraform') {
                    script {
                        if (isUnix()) {
                            sh 'aws sts get-caller-identity'
                            sh 'terraform init -input=false'
                        } else {
                            bat 'aws sts get-caller-identity'
                            bat 'terraform init -input=false'
                        }
                    }
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir('terraform') {
                    script {
                        if (isUnix()) {
                            sh 'terraform validate'
                        } else {
                            bat 'terraform validate'
                        }
                    }
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('terraform') {
                    script {
                        if (isUnix()) {
                            sh 'terraform plan -input=false -out=tfplan'
                        } else {
                            bat 'terraform plan -input=false -out=tfplan'
                        }
                    }
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('terraform') {
                    script {
                        if (isUnix()) {
                            sh 'terraform apply -input=false tfplan'
                        } else {
                            bat 'terraform apply -input=false tfplan'
                        }
                    }
                }
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully!'
        }

        failure {
            echo 'Pipeline failed. Please check the console output.'
        }

        always {
            echo 'Jenkins pipeline execution finished.'
        }
    }
}
