pipeline {
    agent any

    stages {
        // Étape 1 : Checkout du code
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        // Étape 2 : Build
        stage('Build') {
            steps {
                bat 'mvn clean compile'
            }
        }

        // Étape 3 : Test
        stage('Test') {
            steps {
                bat 'mvn test'
            }
        }

        // Étape 4 : Package
        stage('Package') {
            steps {
                bat 'mvn package -DskipTests'
            }
        }

        // Étape 5 : Archiver le .jar
        stage('Archive') {
            steps {
                archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
            }
        }

        // Étape 6 : Quality Gate (vérification supplémentaire)
        stage('Quality Gate') {
            steps {
                bat 'mvn verify'
            }
        }
    }

    // Publication des résultats de tests (toujours exécuté)
    post {
        always {
            junit 'target/surefire-reports/*.xml'
        }
    }
}