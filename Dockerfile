FROM alpine:3.23

LABEL maintainer "NoEnv"
LABEL version "8.19.0"
LABEL description "Curl as Docker Image"

ARG version="8.19.0-r0"

RUN apk add --no-cache --purge --clean-protected -u ca-certificates curl=$version \
 && rm -rf /var/cache/apk/*

CMD [ "curl", "-h" ]
