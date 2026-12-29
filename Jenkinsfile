
pipeline {
    agent any

    stages {

        stage('Clone Repository') {
            steps {
                echo 'Downloading source code from GitHub...'
                git branch: 'main',
                    url: 'https://github.com/kasinath43/jenkins-docker-ci.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image...'
                sh 'docker build -t jenkins-python-app:latest .'
            }
        }

        stage('Test Docker Container') {
            steps {
                echo 'Running application inside Docker...'
                sh 'docker run --rm jenkins-python-app:latest'
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Jenkins Docker CI pipeline completed!'
        }

        failure {
            echo 'FAILURE: Jenkins Docker CI pipeline failed!'

            emailext(
                to: 'at5127805@gmail.com',
                subject: 'Jenkins Pipeline Failed',
                body: 'The Jenkins Docker CI pipeline has failed. Please check the Jenkins Console Output.'
            )
        }
    }
}
