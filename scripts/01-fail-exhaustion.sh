#!/bin/bash
# Lab 1: Prove that 2^h - 2 limits our growth.
# Subnet: /30 | h = 2 | IPs = 2. 

echo "Creating a tiny network (10.0.5.0/30)..."
docker network create --subnet=10.0.5.0/30 tiny-net

echo "Attempting to create a cluster with 1 server and 1 agent..."
echo "Logic: 1 Gateway + 1 Server + 1 Agent = 3 IPs. (Limit is 2)."

# This will fail because k3d cannot assign an IP to the agent.
k3d cluster create failure-lab \
  --network tiny-net \
  --servers 1 \
  --agents 1 \
  --wait