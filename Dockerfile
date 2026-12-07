FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

ARG TARGETARCH
COPY .build/linux-$TARGETARCH/kasa_exporter /bin/kasa_exporter

EXPOSE      9498
USER        nobody
ENTRYPOINT  [ "/bin/kasa_exporter" ]
