FROM alpine:latest


RUN apk update
RUN apk add python3 py3-pip

RUN pip3 install --break-system-packages octodns octodns-googlecloud

ENV GOOGLE_APPLICATION_CREDENTIALS=/creds.json

COPY ./entrypoint.sh /entrypoint.sh

ENTRYPOINT sh /entrypoint.sh
