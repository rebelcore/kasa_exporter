FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

ARG TARGETARCH
COPY .build/linux-$TARGETARCH/kasa_exporter /bin/kasa_exporter

EXPOSE      9498
USER        nobody
ENTRYPOINT  [ "/bin/kasa_exporter" ]
