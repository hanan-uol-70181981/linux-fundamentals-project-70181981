#!/bin/bash
echo "Building Docker image..."
docker build -t hanan-portfolio .
echo "Stopping old container..."
docker stop hanan-portfolio || true
docker rm hanan-portfolio || true
echo "Starting new container..."
docker run -d --name hanan-portfolio -p 8080:80 hanan-portfolio
echo "Deployed! Open http://localhost:8080"
