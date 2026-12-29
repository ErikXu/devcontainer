#!/bin/bash

IMAGE_NAME=${IMAGE_NAME:-codex}
echo "IMAGE_NAME: "$IMAGE_NAME

IMAGE_TAG=${IMAGE_TAG:-latest}
echo "IMAGE_TAG: "$IMAGE_TAG

# docker build --no-cache --disable-content-trust=true -t $IMAGE_NAME:${IMAGE_TAG} -f ./Dockerfile .
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} -f ./Dockerfile .