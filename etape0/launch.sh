#!/usr/bin/env bash
set -euo pipefail

# Supprimer tous les conteneurs et le réseau du TP
for c in http script data; do
  docker rm -f "$c" 2>/dev/null || true
done

docker network rm tp3net 2>/dev/null || true
echo " Environnement nettoyé."

