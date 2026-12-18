#!/bin/bash

set -e

echo "Starting Flask application..."

systemctl daemon-reload
systemctl restart flask-app

echo "Waiting for application startup..."

for i in {1..30}; do
    if curl -fsS http://localhost:8000/health; then
        echo "Application is healthy!"
        exit 0
    fi

    sleep 2
done

echo "ERROR: Flask application failed to start."

journalctl -u flask-app --no-pager -n 50

exit 1

