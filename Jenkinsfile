pipeline {
    agent any

    stages {
        stage('Checkout Code') {
            steps {
                // Jenkins automatically checks out the code, but we can be explicit
                checkout scm
            }
        }

        stage('Setup Permissions') {
            steps {
                echo 'Setting executable permissions...'
                sh 'chmod +x monitor.sh'
            }
        }

        stage('Execute Script') {
            steps {
                echo 'Running the health check script...'
                sh './monitor.sh'
            }
        }
    }
}
