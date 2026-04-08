#!/bin/bash
# Simple script to run a local web server for the Kubernetes portal

# Check if python3 is installed
if command -v python3 &>/dev/null; then
    echo "Starting server at http://localhost:8000"
    echo "Press Ctrl+C to stop."
    python3 -m http.server 8000
# Check if python is installed
elif command -v python &>/dev/null; then
    echo "Starting server at http://localhost:8000"
    echo "Press Ctrl+C to stop."
    python -m SimpleHTTPServer 8000
else
    echo "Error: Python is not installed. Please install Python or use another web server."
    exit 1
fi
