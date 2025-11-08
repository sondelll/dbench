FROM docker.io/debian:stable

WORKDIR /dbench

RUN apt update

RUN apt install -y wget bison flex make gcc pkg-config libssl-dev libelf-dev cpio procps bc time xz-utils

RUN wget https://gitlab.com/knurd42/kcbench/-/raw/master/kcbench
RUN chmod +x ./kcbench


ENTRYPOINT [ "./kcbench" "-i 2"]
