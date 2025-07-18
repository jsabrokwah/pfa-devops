#!/bin/bash
sudo apt update -y
sudo apt install -y openjdk-17-jdk
mkdir -p /opt/app
cd /opt/app

# Example: pull JAR from S3 or copy from user (adjust as needed)
# aws s3 cp s3://your-bucket/pfa-backend.jar .

# Example JAR run
# nohup java -jar pfa-backend.jar > backend.log 2>&1 &

echo "Backend setup complete" > /opt/app/status.txt
