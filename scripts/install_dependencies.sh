#!/bin/bash

set -e

APP_DIR="/opt/flask-app"

echo "Installing Flask application dependencies..."

mkdir -p "$APP_DIR"

python3 -m venv "$APP_DIR/venv"

"$APP_DIR/venv/bin/pip" install --upgrade pip

"$APP_DIR/venv/bin/pip" install \
    -r "$APP_DIR/requirements.txt"

cat > /etc/systemd/system/flask-app.service <<EOF
[Unit]
Description=Flask Application
After=network.target

[Service]
User=root
WorkingDirectory=$APP_DIR
ExecStart=$APP_DIR/venv/bin/gunicorn \
    --workers 2 \
    --bind 0.0.0.0:8000 \
    app:app
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable flask-app

echo "Dependencies installed successfully."

exit 0

