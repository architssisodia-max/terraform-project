#!/bin/bash

sudo apt-get update
sudo apt-get install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx

sudo sh -c 'cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Welcome to Nginx</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f6f8; text-align: center; padding-top: 60px;">

  <h1 style="color: #e74c3c; font-size: 42px; font-weight: bold;">
    🌈 Hello Ankit!
  </h1>

  <h1 style="color: #2c3e50;">🚀 Welcome to Nginx</h1>

  <p style="font-size: 18px; color: #555;">
    Your Nginx server is up and running successfully.
  </p>

  <hr style="width: 40%; margin: 30px auto;">

  <p style="color: #777;">
    Deployed on <strong>EC2</strong><br>
    Powered by <strong>Ubuntu</strong>
  </p>

  <p style="margin-top: 40px; font-size: 14px; color: #999;">
    Server Time: <script>document.write(new Date().toLocaleString())</script>
  </p>

</body>
</html>
EOF'
