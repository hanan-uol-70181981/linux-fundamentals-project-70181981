#!/bin/bash
# healthcheck.sh - Checks /health.txt returns 200
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/health.txt)
DATE=$(date '+%Y-%m-%d %H:%M:%S')
if [ "$CODE" = "200" ]; then
  echo "$DATE - OK - Health check passed, code $CODE" >> ~/linux-fundamentals-project-70181981/health.log
  echo "Health OK - 200"
  exit 0
else
  echo "$DATE - FAIL - Health check failed, code $CODE" >> ~/linux-fundamentals-project-70181981/health.log
  echo "Error: Health check failed, code $CODE" >&2
  exit 1
fi
