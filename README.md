# Networking Lab: Subnetting with k3d

[cite_start]This lab accompanies the **TCP/IP Subnetting** presentation. [cite: 3]

## Concepts
1. [cite_start]**The Formula:** Number of assignable IPs = $2^h - 2$. [cite: 54]
2. [cite_start]**The Goal:** Visualize why "borrowing bits" for a network prefix decreases the number of available hosts. [cite: 69]

## Exercise 1: The Failure
Run `./scripts/01-fail-exhaustion.sh`. 
* **Observation:** The cluster fails to start. 
* **Reasoning:** In a `/30`, you only have 2 assignable IPs. [cite_start]The Docker Gateway and the K8s Server consume both, leaving 0 for the Agent. 

## Exercise 2: The Solution
Run `./scripts/02-success-calculated.sh`.
* **Calculation:** We need IPs for 1 Gateway, 1 Server, and 5 Agents (7 total). 
* [cite_start]**Result:** We use a `/28` ($2^4 - 2 = 14$ IPs).