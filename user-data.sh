#!/bin/bash
set -euxo pipefail

dnf install -y httpd
systemctl enable --now httpd

cat > /var/www/html/index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>AWS VPC Project</title>
</head>
<body>
  <h1>My AWS VPC Project</h1>
  <p>Web server deployed successfully!</p>
</body>
</html>
HTML
