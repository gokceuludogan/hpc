FROM ubuntu:20.04

ARG VERSION=master

RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install \
    sudo \
    git \
    make \
    curl \
    ssh-import-id \    
    && apt-get autoremove -y && apt-get clean -y && rm -rf /var/lib/apt/lists/* 

RUN git clone -b ${VERSION} https://github.com/NVIDIA/deepops.git /workspaces/deepops/

RUN groupadd bouncmpe -g 1000 \
    && useradd -ms /bin/bash bouncmpe -g 1000 -u 1000 \
    && printf "bouncmpe:bouncmpe" | chpasswd \
    && printf "bouncmpe ALL= NOPASSWD: ALL\\n" >> /etc/sudoers

USER bouncmpe
WORKDIR /home/bouncmpe

RUN curl -sL bit.ly/nvdeepops | bash -s -- ${VERSION}
