FROM alpine:latest

RUN apk add --no-cache \
    openssh-client \
    aws-cli \
    jq

ENV SSH_PORT=22

COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
