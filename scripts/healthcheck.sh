#!/bin/bash
if curl -s http://localhost:8080/health.txt | grep -q "OK"; then
  echo "Website is UP - OK"
else
  echo "Website is DOWN"
fi
