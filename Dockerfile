# dch-s200-web-control
FROM alpine:3
LABEL maintainer="luis@cuarentaydos.com"
EXPOSE 9867
RUN apk add --no-cache nodejs npm tini
COPY webcontrol /app
RUN cd /app && npm install --omit=dev --no-audit --no-fund && apk del npm
COPY entrypoint.sh /
ENTRYPOINT ["/sbin/tini", "-g", "--", "/entrypoint.sh"]
