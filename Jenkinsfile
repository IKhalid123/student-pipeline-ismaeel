pipeline {
    agent any
    environment {
        AWS_PROFILE = 'ismaeel_sso_session'
        AWS_REGION  = 'eu-west-2'
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
                echo 'Code pulled from Git'
            }
        }
        stage('Validate') {
            steps {
                sh 'python3 -m pytest tests/ -v'
                sh 'terraform init -backend=false'
                sh 'terraform validate'
                echo 'Validation passed'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform init -input=false'
                sh 'terraform plan -input=false -out=tfplan'
            }
        }

        stage('Terraform Apply') {
            when {
                expression {
                    return env.GIT_BRANCH in ['origin/main', 'main']
                }
            }
            steps {

                sh 'terraform apply -auto-approve tfplan'

                echo 'Infrastructure deployed to AWS!'
            }
        }

        stage('Smoke Test') {
             when {
                expression {
                    return env.GIT_BRANCH in ['origin/main', 'main']
                }
            }
            steps {
                sh '''
                    echo "Triggering pipeline smoke test..."
                    STATE_MACHINE_ARN=$(terraform output -raw state_machine_arn)
                    aws stepfunctions start-execution \\
                      --state-machine-arn $STATE_MACHINE_ARN \\
                      --region $AWS_REGION \\
                      --profile $AWS_PROFILE
                    echo "Step Functions started — pipeline is running!"
                '''
            }
        }
    }

    post {
        success { echo 'Data pipeline infrastructure deployed!' }
        failure { echo 'Deployment failed — check Terraform logs' }
        always  { echo "Build #${env.BUILD_NUMBER} completed" }
    }
}