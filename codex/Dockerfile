FROM ubuntu:24.04

ARG ARCH=amd64
WORKDIR /usr/local/bin

RUN apt-get update && apt-get install -y curl git nodejs npm \
    && npm install -g @openai/codex