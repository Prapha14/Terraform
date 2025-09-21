#!/bin/bash
# Simple user-data: install nginx and a small index page
yum update -y
amazon-linux-extras install -y nginx1
systemctl enable nginx
cat > /usr/share/nginx/html/index.html <<'EOF'
<html>
<head><title>3-tier demo</title></head>
<body>
<h1>Hello from app server: $(hostname)</h1>
</body>
</html>
EOF
systemctl start nginx