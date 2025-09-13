# Cleanup Script
Write-Host "Cleaning up Kubernetes resources..." -ForegroundColor Yellow

# Delete deployment and service
kubectl delete -f .\manifests\deployment.yaml
kubectl delete -f .\manifests\service.yaml

# Verify cleanup
Write-Host "
Checking remaining resources..." -ForegroundColor Green
kubectl get pods
kubectl get services
kubectl get deployments

Write-Host "
Cleanup completed!" -ForegroundColor Green
