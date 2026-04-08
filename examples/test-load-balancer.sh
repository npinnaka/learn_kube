#!/bin/bash

# Simple script to test Kubernetes LoadBalancer and demonstrate traffic distribution.
# It makes multiple requests and shows the response from different pods.

echo "Hitting LoadBalancer at http://localhost..."
echo "Press Ctrl+C to stop."
echo "------------------------------------------"

while true; do
  curl -s http://localhost
  sleep 0.2
done
