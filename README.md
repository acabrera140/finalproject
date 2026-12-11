# DevOps Final Project

## Student Information
Name: Andreas Cabrera

## Project Overview
This project demonstrates the development, build, and deployment
of a Spring Boot application using DevOps tools and Kubernetes.

The application displays a Hello World message and connects
to a MySQL database. Jenkins is used for the CI/CD pipeline,
and Nexus Repository is used to store Maven artifacts.

## Technologies Used

- Ubuntu Linux
- Oracle VM VirtualBox
- Java 17
- Spring Boot
- Maven
- Git and GitHub
- Docker
- Kubernetes
- Minikube
- Jenkins
- Sonatype Nexus Repository
- MySQL

## Project Files

- src/ - Spring Boot application source code
- pom.xml - Maven project configuration
- Jenkinsfile - Jenkins CI/CD pipeline
- Dockerfile - Docker image configuration
- jenkins-deployment.yaml - Jenkins deployment
- nexus-deployment.yaml - Nexus deployment
- mysql-deployment.yaml - MySQL deployment
- mysql-configmap.yaml - MySQL ConfigMap
- app-deployment.yaml - Spring Boot deployment
- service.yaml - Application Kubernetes Service
- pv.yaml - Persistent Volume configuration
- pvc.yaml - Persistent Volume Claim configuration
- deploy.sh - Automated deployment script
- README.md - Project documentation

## Prerequisites

The following software must be installed before deployment:

- Java
- Git
- Docker
- Minikube
- kubectl

## Installation and Deployment

Clone the GitHub repository:

```bash
git clone https://github.com/acabrera140/finalproject.git
cd finalproject
```

Make the deployment script executable:

```bash
chmod +x deploy.sh
```

Run the automated deployment script:

```bash
./deploy.sh
```

Enter a MySQL password if prompted.

For a new installation, Jenkins and Nexus must also be
configured manually, including the Jenkins pipeline and
Nexus repository credentials.

## Jenkins CI/CD Pipeline

The Jenkins pipeline retrieves the source code from GitHub,
builds the Spring Boot application using Maven, publishes
the Maven artifact to Nexus, and archives the build artifact.

The pipeline was successfully executed and verified through
the Jenkins console output.

## Nexus Repository

Nexus Repository stores the Maven build artifacts.
The application SNAPSHOT artifact was successfully uploaded
to the maven-snapshots repository.

## MySQL Database

MySQL runs inside the Kubernetes cluster.
The database is named finalproject.

A Kubernetes Secret stores the database password, while
a ConfigMap provides the database name.

The Spring Boot application successfully connects to MySQL.

## Persistent Storage

Persistent Volume Claims provide storage for Jenkins,
Nexus, and MySQL.

An additional Persistent Volume and Persistent Volume Claim
were created and successfully bound.

## Accessing the Services

Run the following command to obtain the Minikube IP address:

```bash
minikube ip
```

The following addresses were used in the project environment:

Application: http://192.168.49.2:30082

Jenkins: http://192.168.49.2:30080

Nexus: http://192.168.49.2:30081

Replace the IP address if your Minikube IP is different.

## Verification

The Kubernetes resources can be verified using:

```bash
kubectl get nodes
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get pv
kubectl get pvc
kubectl get configmaps
kubectl get secrets
```

Test the Spring Boot application:

```bash
curl http://$(minikube ip):30082
```

Expected output:

Hello World! DevOps Final Project - Andreas Cabrera

## Security

Database passwords are stored using Kubernetes Secrets.
Nexus credentials are managed through Jenkins Credentials.
Passwords and personal access tokens should not be committed
to the GitHub repository.

## Conclusion

The DevOps final project successfully integrates GitHub,
Jenkins, Maven, Nexus, Docker, Kubernetes, and MySQL.

The application was successfully built, deployed, and
accessed through a web browser. The automated deployment
script was also successfully tested in the project environment.
