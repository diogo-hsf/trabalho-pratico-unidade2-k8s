k3d cluster create guess-game \
  --port "8080:30080@loadbalancer"

echo "cluster criado. aguardando nodes ficarem prontos..."
kubectl wait --for=condition=Ready nodes --all --timeout=60s
