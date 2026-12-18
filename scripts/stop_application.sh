#!/bin/bash

set -e

echo "Stopping Flask application..."

if systemctl is-active --quiet flask-app; then
    systemctl stop flask-app
    echo "Flask application stopped."
else
    echo "Flask application is not running."
fi

exit 0

