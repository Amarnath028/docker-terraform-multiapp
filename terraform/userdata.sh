#!/bin/bash
set -e

# Update system
yum update -y

# Install Docker and Git
yum install -y docker git
systemctl start docker
systemctl enable docker

# Add ec2-user to docker group
usermod -aG docker ec2-user

# Clone repository
cd /home/ec2-user
git clone ${gitlab_repo} app
cd app

# Build and run Java app
cd apps/java
docker build -t java-app .
docker run -d -p 8080:8080 --name java-app --restart unless-stopped java-app

# Build and run Python app
cd ../python
docker build -t python-app .
docker run -d -p 8081:8081 --name python-app --restart unless-stopped python-app

# Build and run Go app
cd ../go
docker build -t go-app .
docker run -d -p 8082:8082 --name go-app --restart unless-stopped go-app

# Build and run Node.js app
cd ../node
docker build -t node-app .
docker run -d -p 8083:8083 --name node-app --restart unless-stopped node-app

# Set ownership
chown -R ec2-user:ec2-user /home/ec2-user/app

echo "All applications deployed successfully!" > /home/ec2-user/deployment-status.txt
