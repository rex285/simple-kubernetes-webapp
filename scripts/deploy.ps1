# Simple K8s Deployment Script
Write-Host "Starting Kubernetes deployment..." -ForegroundColor Green

# Check if kubectl is available
try {
    kubectl version --client
} catch {
    Write-Error "kubectl not found. Please install kubectl first."
    exit 1
}

# Apply deployment
Write-Host "Applying deployment..." -ForegroundColor Yellow
kubectl apply -f .\manifests\deployment.yaml

# Apply service
Write-Host "Applying service..." -ForegroundColor Yellow
kubectl apply -f .\manifests\service.yaml

# Wait for deployment to be ready
Write-Host "Waiting for deployment to be ready..." -ForegroundColor Yellow
kubectl rollout status deployment/simple-webapp-deployment

# Get service information
Write-Host "
Deployment completed! Getting service information..." -ForegroundColor Green
kubectl get services
kubectl get pods

Write-Host "
To access your application, use the EXTERNAL-IP from the service output" -ForegroundColor Cyan
Write-Host "If using Docker Desktop, you can access via: http://localhost" -ForegroundColor Cyan
