FROM alpine:edge

ARG ARCH=amd64
WORKDIR /usr/local/bin

# Install bash
RUN apk update && apk add bash

# Intall gcloud
RUN apk add curl python3
RUN curl https://dl.google.com/dl/cloudsdk/release/google-cloud-sdk.tar.gz > /tmp/google-cloud-sdk.tar.gz
RUN mkdir -p /usr/local/bin/gcloud \
    && tar -C /usr/local/bin/gcloud -xvf /tmp/google-cloud-sdk.tar.gz \
    && /usr/local/bin/gcloud/google-cloud-sdk/install.sh --quiet
ENV PATH=$PATH:/usr/local/bin/gcloud/google-cloud-sdk/bin
RUN rm -f /tmp/google-cloud-sdk.tar.gz

# Install git
RUN apk add git git-crypt

# Install terraform 
ARG PRODUCT=terraform
ARG TF_VERSION=1.10.3
 
RUN apk add --update --virtual .deps --no-cache gnupg && \
    cd /tmp && \
    wget https://releases.hashicorp.com/${PRODUCT}/${TF_VERSION}/${PRODUCT}_${TF_VERSION}_linux_${ARCH}.zip && \
    wget https://releases.hashicorp.com/${PRODUCT}/${TF_VERSION}/${PRODUCT}_${TF_VERSION}_SHA256SUMS && \
    wget https://releases.hashicorp.com/${PRODUCT}/${TF_VERSION}/${PRODUCT}_${TF_VERSION}_SHA256SUMS.sig && \
    wget -qO- https://www.hashicorp.com/.well-known/pgp-key.txt | gpg --import && \
    gpg --verify ${PRODUCT}_${TF_VERSION}_SHA256SUMS.sig ${PRODUCT}_${TF_VERSION}_SHA256SUMS && \
    grep ${PRODUCT}_${TF_VERSION}_linux_${ARCH}.zip ${PRODUCT}_${TF_VERSION}_SHA256SUMS | sha256sum -c && \
    unzip /tmp/${PRODUCT}_${TF_VERSION}_linux_${ARCH}.zip -d /tmp && \
    mv /tmp/${PRODUCT} /usr/local/bin/${PRODUCT} && \
    rm -f /tmp/${PRODUCT}_${TF_VERSION}_linux_${ARCH}.zip ${PRODUCT}_${TF_VERSION}_SHA256SUMS ${TF_VERSION}/${PRODUCT}_${TF_VERSION}_SHA256SUMS.sig && \
    apk del .deps

# Install kubectl
RUN curl -LO "https://storage.googleapis.com/kubernetes-release/release/$(curl -s https://storage.googleapis.com/kubernetes-release/release/stable.txt)/bin/linux/${ARCH}/kubectl"
RUN chmod +x ./kubectl

# Install helm
ARG HELM_VERSION=v3.16.4

RUN wget https://get.helm.sh/helm-${HELM_VERSION}-linux-${ARCH}.tar.gz -O - | tar -xz && \
    mv linux-${ARCH}/helm /usr/local/bin/helm && \
    chmod +x /usr/local/bin/helm && \
    rm -rf linux-${ARCH}

# Install sshuttle
RUN apk add iptables
RUN apk add openssh
RUN apk add sshuttle --repository=http://dl-cdn.alpinelinux.org/alpine/edge/testing/

# Install gke-gcloud-auth-plugin
RUN gcloud components install gke-gcloud-auth-plugin