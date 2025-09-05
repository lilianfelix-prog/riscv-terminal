FROM ubuntu:20.04

ENV APP_HOME=/app
ENV DEBIAN_FRONTEND=noninteractive
ENV FORCE_UNSAFE_CONFIGURE=1
WORKDIR $APP_HOME

# Install minimal build dependencies for buildroot
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    make \
    file \
    wget \
    cpio \
    unzip \
    rsync \
    bc \
    libncurses-dev \
    && rm -rf /var/lib/apt/lists/*


    
WORKDIR $APP_HOME/buildroot

