FROM alpine:latest

RUN apk add --no-cache nodejs npm python3 py3-pip unzip && \
    pip3 install --upgrade pip && \
    pip3 install awscli --upgrade

RUN npm install --global cdktf-cli@latest

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
