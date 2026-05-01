pipeline {
agent any

```
environment {
    AWS_DEFAULT_REGION = "ap-south-1"
}

stages {

    stage('Checkout') {
        steps {
            git branch: 'master', url: 'https://github.com/GopiStarkk/terraform-3tier-project.git'
        }
    }

    stage('Terraform Init') {
        steps {
            sh 'terraform init'
        }
    }

    stage('Terraform Validate') {
        steps {
            sh 'terraform validate'
        }
    }

    stage('Terraform Plan') {
        steps {
            withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws-creds']]) {
                sh 'terraform plan -out=tfplan'
            }
        }
    }

    stage('Approval') {
        steps {
            input message: 'Approve Terraform Apply?'
        }
    }

    stage('Terraform Apply') {
        steps {
            withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws-creds']]) {
                sh 'terraform apply -auto-approve tfplan'
            }
        }
    }
}

post {
    success {
        echo 'Deployment Successful 🚀'
    }
    failure {
        echo 'Deployment Failed ❌'
    }
}
```

}
