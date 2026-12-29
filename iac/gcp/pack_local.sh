#!/bin/bash

IMAGE_NAME=${IMAGE_NAME:-iac-gcp}
echo "IMAGE_NAME: "$IMAGE_NAME

IMAGE_TAG=${IMAGE_TAG:-latest}
echo "IMAGE_TAG: "$IMAGE_TAG

# docker build --no-cache --disable-content-trust=true -t $IMAGE_NAME:${IMAGE_TAG} -f ./Dockerfile .
docker build \
  --build-arg TF_VERSION=1.10.4 \
  --build-arg HELM_VERSION=v3.17.0 \
  -t ${IMAGE_NAME}:${IMAGE_TAG} -f ./Dockerfile .