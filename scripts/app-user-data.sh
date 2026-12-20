#!/bin/bash
set -euo pipefail
DB_HOST='REPLACE_WITH_RDS_ENDPOINT'
SECRET_ARN='REPLACE_WITH_SECRET_ARN'
AWS_REGION='us-east-1'
dnf install -y python3-pip
id p1app >/dev/null 2>&1 || useradd -r -M -s /sbin/nologin p1app
mkdir -p /opt/p1app
python3 -m venv /opt/p1app/venv
/opt/p1app/venv/bin/pip install 'boto3>=1.34,<2' 'PyMySQL[rsa]>=1.1,<2'
curl -fsS --retry 4 https://truststore.pki.rds.amazonaws.com/global/global-bundle.pem \
  -o /opt/p1app/rds-ca.pem
cat >/opt/p1app/app.py <<'PY'
import json, os, socket, time, threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import boto3, pymysql
sm = boto3.client('secretsmanager', region_name=os.environ['AWS_REGION'])
lock = threading.Lock()
cache = [0, None]
def credentials():
    with lock:
        if time.monotonic() >= cache[0] or cache[1] is None:
            value = sm.get_secret_value(SecretId=os.environ['SECRET_ARN'])
            cache[:] = [time.monotonic()+60, json.loads(value['SecretString'])]
        return cache[1]
class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/health':
            return self.reply(200, {'status': 'healthy'})
        if self.path != '/':
            return self.reply(404, {'status': 'not found'})
        try:
            s = credentials()
            conn = pymysql.connect(host=os.environ['DB_HOST'], port=3306,
                user=s['username'], password=s['password'], database='portfolio',
                connect_timeout=5, read_timeout=5, write_timeout=5,
                ssl_ca='/opt/p1app/rds-ca.pem', ssl_verify_cert=True,
                ssl_verify_identity=True)
            with conn:
                with conn.cursor() as cur:
                    cur.execute('SELECT 1')
                    ok = cur.fetchone()[0] == 1
                    cur.execute("SHOW SESSION STATUS LIKE 'Ssl_cipher'")
                    cipher = cur.fetchone()[1]
            return self.reply(200 if ok and cipher else 503, {
                'project': 'AWS three-tier portfolio lab',
                'app_node': socket.gethostname(),
                'database': 'connected' if ok else 'failed',
                'database_tls': bool(cipher)})
        except Exception as exc:
            print('DB check failed:', type(exc).__name__, flush=True)
            return self.reply(503, {'database': 'unavailable'})
    def reply(self, code, payload):
        data = json.dumps(payload, indent=2).encode()
        self.send_response(code)
        self.send_header('Content-Type', 'application/json')
        self.send_header('Cache-Control', 'no-store')
        self.send_header('Content-Length', str(len(data)))
        self.end_headers()
        self.wfile.write(data)
ThreadingHTTPServer(('0.0.0.0', 8080), Handler).serve_forever()
PY
cat >/etc/systemd/system/p1app.service <<UNIT
[Unit]
Description=Portfolio demo application
After=network-online.target
Wants=network-online.target
[Service]
User=p1app
Environment=DB_HOST=${DB_HOST}
Environment=SECRET_ARN=${SECRET_ARN}
Environment=AWS_REGION=${AWS_REGION}
ExecStart=/opt/p1app/venv/bin/python /opt/p1app/app.py
Restart=on-failure
RestartSec=3
NoNewPrivileges=true
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable --now p1app
