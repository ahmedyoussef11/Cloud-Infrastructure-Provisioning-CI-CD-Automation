#!/bin/bash
# Update and install dependencies
apt-get update -y
apt-get install docker.io docker-compose git -y
systemctl start docker
systemctl enable docker

# Clone the repository (Replace YOUR_GITHUB_USERNAME with your actual username)
git clone https://github.com/YOUR_GITHUB_USERNAME/cloud-infra-automation.git /home/ubuntu/project

# Start Monitoring Services
cd /home/ubuntu/project/monitoring
docker-compose up -d

# Start the Web Application
# Note: Ensure your Docker Hub image is public, or replace with a generic nginx image for testing
docker run -d -p 80:80 YOUR_DOCKERHUB_USERNAME/cloud-app:latest
