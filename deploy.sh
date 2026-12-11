#!/bin/bash

set -e

cd "$(dirname "$0")"

echo "Starting DevOps Final Project deployment..."

echo "Starting Minikube..."
minikube start

echo "Checking Kubernetes cluster..."
kubectl get nodes

echo "Checking MySQL Secret..."
if ! kubectl get secret mysql-secret >/dev/null 2>&1; then
    read -rsp "Enter MySQL password: " MYSQL_PASSWORD
    echo
    kubectl create secret generic mysql-secret \
        --from-literal=password="$MYSQL_PASSWORD"
    unset MYSQL_PASSWORD
fi

echo "Creating persistent storage..."
kubectl apply -f pv.yaml
kubectl apply -f pvc.yaml

echo "Deploying Jenkins..."
kubectl apply -f jenkins-deployment.yaml

echo "Deploying Nexus..."
kubectl apply -f nexus-deployment.yaml

echo "Deploying MySQL..."
kubectl apply -f mysql-configmap.yaml
kubectl apply -f mysql-deployment.yaml

echo "Waiting for MySQL..."
kubectl rollout status deployment/mysql --timeout=300s

echo "Building Spring Boot application..."
chmod +x mvnw
./mvnw clean package -DskipTests

echo "Building Docker image..."
docker build -t finalproject:1.0 .

echo "Loading Docker image into Minikube..."
minikube image load finalproject:1.0

echo "Deploying Spring Boot application..."
kubectl apply -f app-deployment.yaml
kubectl apply -f service.yaml

echo "Waiting for deployments..."
kubectl rollout status deployment/jenkins --timeout=300s
kubectl rollout status deployment/nexus --timeout=300s
kubectl rollout status deployment/finalproject --timeout=300s

echo "Verifying Kubernetes resources..."
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get pv
kubectl get pvc
kubectl get configmaps
kubectl get secrets

echo "Deployment completed successfully!"
echo "Application: http://$(minikube ip):30082"
echo "Jenkins: http://$(minikube ip):30080"
echo "Nexus: http://$(minikube ip):30081"
