pipeline {
    agent {
        node {
            label 'docker-local-robot'
        }
    }

    triggers {
        pollSCM('* * * * *')
    }

    stages {
        stage('Build') {
            steps {
                echo "Building..."
                sh '''
                    python3 --version
                    pip --version
                    python3 -m venv venv
                    . venv/bin/activate
                    pip install --upgrade pip
                    pip install -r requirements.txt
                '''
            }
        }

        stage('Test') {
            steps {
                echo "Testing..."
                sh '''
                    . venv/bin/activate
                    robot --outputdir results .
                '''
            }
        }

        stage('Deliver') {
            steps {
                echo 'Deliver...'
                sh '''
                    echo "doing delivery stuff."
                '''
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'results/**', allowEmptyArchive: true
            cleanWs()
        }
    }
}
