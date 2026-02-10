#!/bin/bash
# Lab 2: Using the formulas to succeed.
# Requirement: 1 Server + 5 Agents + 1 Gateway = 7 IPs.
# Math: 2^4 - 2 = 14 assignable IPs (/28 prefix).

echo "Creating a properly sized network (10.0.10.0/28)..."
docker network create --subnet=10.0.10.0/28 success-net

k3d cluster create success-lab \
  --network success-net \
  --servers 1 \
  --agents 5 \
  --wait

echo "Cluster Created! Inspecting Node IPs..."
kubectl get nodes -o wide