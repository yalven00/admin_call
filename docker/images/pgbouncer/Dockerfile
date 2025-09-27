# Image
FROM edoburu/pgbouncer

USER root

RUN set -xe && \
    apk update && \
    # Iperf3
    apk --no-cache add iperf3 && \
    # Clear cache
    rm -rf /var/cache/apk/*

USER postgres

ARG DB_PORT
EXPOSE ${DB_PORT}
