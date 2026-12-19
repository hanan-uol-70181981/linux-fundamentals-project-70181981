#!/bin/bash
# deploy.sh - Builds image, restarts container, calls healthcheck
set -e
cd ~/linux-fundamentals-project-70181981 || { echo "Error: project folder not found" >&2; exit 1; }
docker build -t mysite:1.0 . || { echo "Error: docker build failed" >&2; exit 1; }
docker stop hanan-portfolio 2>/dev/null || true
docker rm hanan-portfolio 2>/dev/null || true
docker run -d --name hanan-portfolio --restart unless-stopped -p 80:80 mysite:1.0 || { echo "Error: docker run failed" >&2; exit 1; }
sleep 2
./scripts/healthcheck.sh
exit 0
