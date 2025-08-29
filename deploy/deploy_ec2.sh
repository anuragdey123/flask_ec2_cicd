#!/bin/bash
# deploy_ec2.sh: runs on EC2 to load Docker image tar, stop old container, and run new one
set -e
IMAGE_TAR="$1"
IMAGE_TAG="$2"
APP_PORT=5000
CONTAINER_NAME=flask_app

echo "Loading image from $IMAGE_TAR..."
sudo docker load -i "$IMAGE_TAR"

echo "Stopping old container (if any)..."
sudo docker rm -f "$CONTAINER_NAME" || true

echo "Running new container..."
sudo docker run -d --name "$CONTAINER_NAME" -p ${APP_PORT}:5000 "$IMAGE_TAG"

echo "Cleanup..."
rm -f "$IMAGE_TAR"

echo "Deployment finished. App should be available on port ${APP_PORT}."
