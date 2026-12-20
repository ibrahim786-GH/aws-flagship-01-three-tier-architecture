#!/bin/bash
set -euo pipefail
APP_ALB='REPLACE_WITH_INTERNAL_ALB_DNS'
dnf install -y nginx
cat >/etc/nginx/nginx.conf <<'NGINX'
user nginx;
worker_processes auto;
error_log /var/log/nginx/error.log;
pid /run/nginx.pid;
events { worker_connections 1024; }
http {
    access_log /var/log/nginx/access.log;
    resolver 169.254.169.253 valid=30s ipv6=off;
    server {
        listen 80 default_server;
        location = /health { return 200 'web healthy'; }
        location / {
            set $backend INTERNAL_ALB_PLACEHOLDER;
            proxy_pass http://$backend;
            proxy_connect_timeout 5s;
            proxy_read_timeout 25s;
            add_header X-Web-Node $hostname always;
            proxy_set_header Host $host;
        }
    }
}
NGINX
sed -i "s/INTERNAL_ALB_PLACEHOLDER/${APP_ALB}/g" /etc/nginx/nginx.conf
nginx -t
systemctl enable --now nginx
