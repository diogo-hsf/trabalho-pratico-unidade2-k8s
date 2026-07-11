# Guess Game - Kubernetes (k3d)

Reimplementação do jogo de adivinhação em Kubernetes usando k3d.

## URL pra acessar

```
http://localhost:8080
```

## Pré-requisitos

- k3d
- kubectl

## Subindo o ambiente

**1. Cria o cluster:**
```bash
bash k8s/cluster-create.sh
```

**2. Aplica os manifestos:**
```bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/postgres/
kubectl apply -f k8s/backend/
kubectl apply -f k8s/frontend/
```

**3. Aguarda os pods subirem:**
```bash
kubectl get pods -n guess-game -w
```

Quando todos estiverem `Running`, acessa `http://localhost:8080`.

## Componentes

| Componente | Tipo | Descrição |
|---|---|---|
| `namespace` | Namespace | Isola todos os recursos no namespace `guess-game` |
| `postgres` | Deployment + Service | Banco PostgreSQL com volume persistente (PVC) |
| `backend` | Deployment + Service | API Flask. Escalado automaticamente pelo HPA |
| `backend-hpa` | HorizontalPodAutoscaler | Mantém entre 1 e 5 réplicas, escala quando CPU > 50% |
| `frontend` | Deployment + Service (NodePort) | React servido por nginx, que também faz proxy de `/api/*` para o backend |
| `postgres-pvc` | PersistentVolumeClaim | Volume de 1Gi para persistir os dados do banco |
| `backend-config` | ConfigMap | Variáveis de ambiente do backend (DB_HOST, DB_NAME, etc) |
| `backend-secret` | Secret | Senha do banco |
| `frontend-nginx-config` | ConfigMap | Config do nginx: serve os estáticos e faz proxy de `/api/*` para o `backend-svc` |

## Removendo tudo

```bash
kubectl delete namespace guess-game
k3d cluster delete guess-game
```
