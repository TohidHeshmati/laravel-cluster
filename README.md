# 🚀 Local Development Guide (Kind + K8s)

## 🏗 Setup Environment
1. **Create Cluster:** `kind create cluster --config kind-config.yaml --name interview-cluster`
2. **Build Image:** `docker build -t interview-api:v1 .`
3. **Load Image:** `kind load docker-image interview-api:v1 --name interview-cluster`
4. **Deploy:** `helm upgrade --install interview-api charts/interview-chart`

## 🔄 Development Lifecycle (The Rebuild)
Whenever you change code, run:
```bash
docker build -t interview-api:v1 .
kind load docker-image interview-api:v1 --name interview-cluster
kubectl rollout restart deployment interview-api-interview-chart


useful commands:
```bash
kubectl get pods


Database Tunnel: kubectl port-forward svc/mysql 3307:3306

Check Logs: kubectl logs -f -l app.kubernetes.io/name=interview-chart


🔍 Debugging & Logs

• Tail Logs: `kubectl logs -f -l app.kubernetes.io/name=interview-chart`

update values:
helm upgrade --install interview-api ./charts/interview-chart -f charts/interview-chart/values.yaml
or
helm upgrade interview-api ./charts/interview-chart


to run the tests:
php artisan test --env=testing