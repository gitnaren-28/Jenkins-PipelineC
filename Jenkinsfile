
pipeline {
    agent any

    parameters {
        string(name: 'AWS_PROFILE', defaultValue: 'jenkins-sso',
               description: 'AWS CLI SSO profile configured on the Jenkins agent')
        string(name: 'AWS_REGION', defaultValue: 'us-east-1',
               description: 'AWS region for the S3 bucket')
    }

    environment {
        TF_IN_AUTOMATION = 'true'
        TF_INPUT         = 'false'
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
                    sh 'aws sts get-caller-identity'
                    sh 'terraform init -input=false'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('terraform') {
                    sh 'terraform plan -input=false -out=tfplan'
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('terraform') {
                    sh 'terraform apply -input=false tfplan'
                }
            }
        }
    }
}
