#
# docker build -t ghcr.io/bouncmpe/cuda-miniconda3 containers/cuda-miniconda3/
# docker run -it --rm --gpus=all ghcr.io/bouncmpe/cuda-default
#
FROM nvidia/cuda:12.2.0-devel-ubuntu22.04

ARG CONDA_VERSION=latest

LABEL maintainer="Dogan Ulus"

ENV LANG=C.UTF-8 LC_ALL=C.UTF-8

RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
        git \
        wget \
        bzip2 \
        procps \
        libglib2.0-0 \
        libsm6 \        
        libxext6 \        
        libxrender1 \
        ca-certificates \
        openssh-client \
    && apt-get autoremove -y && apt-get clean -y && rm -rf /var/lib/apt/lists/* 

RUN wget --quiet https://repo.continuum.io/miniconda/Miniconda3-${CONDA_VERSION}-Linux-x86_64.sh -O /tmp/miniconda.sh \
    && /bin/bash /tmp/miniconda.sh -b -p /opt/conda \
    && ln -s /opt/conda/etc/profile.d/conda.sh /etc/profile.d/conda.sh \
    && echo ". /opt/conda/etc/profile.d/conda.sh" >> ~/.bashrc \
    && echo "conda activate base" >> ~/.bashrc \
    && find /opt/conda/ -follow -type f -name '*.a' -delete \
    && find /opt/conda/ -follow -type f -name '*.js.map' -delete \
    && /opt/conda/bin/conda clean -afy \
    && rm -rf /tmp/*

ENV PATH="/opt/conda/bin:${PATH}"

COPY environment.yml /opt/conda/
RUN conda env create -f /opt/conda/environment.yml && conda clean -afy 

CMD ["/bin/bash"]
