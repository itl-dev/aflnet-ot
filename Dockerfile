FROM ubuntu:24.04

RUN apt-get -y update && \
    apt-get -y install sudo \
    git \
    apt-utils \
    build-essential \
    openssl \
    clang \
    graphviz-dev \
    libcap-dev

ARG USERNAME=me

RUN useradd -m -s /bin/bash ${USERNAME} && \
    echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

ENV LLVM_CONFIG="llvm-config-18"

COPY --chown=${USERNAME} . /home/${USERNAME}/AFLNet-OT
WORKDIR /home/${USERNAME}/AFLNet-OT

RUN make clean all && \
    cd llvm_mode && \
    make

ENV AFLNET="/home/${USERNAME}/AFLNet-OT"
ENV PATH="${PATH}:${AFLNET}"
ENV AFL_PATH="${AFLNET}"
ENV AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1 \
    AFL_SKIP_CPUFREQ=1
ENV WORKDIR="/home/${USERNAME}"

USER ${USERNAME}