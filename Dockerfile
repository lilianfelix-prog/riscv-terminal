FROM ubuntu:20.04

ENV APP_HOME=/app
ENV DEBIAN_FRONTEND=noninteractive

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
    && rm -rf /var/lib/apt/lists/*

COPY ./mini-rv32ima $APP_HOME/mini-rv32ima

RUN cd $APP_HOME/mini-rv32ima && make testdlimage

WORKDIR $APP_HOME/mini-rv32ima/mini-rv32ima

ENTRYPOINT ["./mini-rv32ima", "-f", "DownloadedImage"]

