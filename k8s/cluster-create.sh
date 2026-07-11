#!/bin/bash
# cria o cluster k3d mapeando a porta 30080 do NodePort pro host
k3d cluster create guess-game \
  --port "8080:30080@loadbalancer"

echo "cluster criado. aguardando nodes ficarem prontos..."
kubectl wait --for=condition=Ready nodes --all --timeout=60s
