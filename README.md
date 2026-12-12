# DCH-S200-web-control image

> **Archived.** This repository is no longer maintained.

[Docker container for DCH-S200-web-control](https://github.com/mtflud/DCH-S220-Web-Control/)

## Build

1. Clone with the submodule: `git clone --recursive https://github.com/ldotlopez/DCH-S200-docker.git`
   (or run `git submodule update --init` in an existing clone)
2. Build docker image: `docker build -t dch-s200-web-control .`

npm modules are installed inside the image during the build.

## Run

```
docker run \
  -p 9867:5000 \
  -e SIREN_PASSWORD=123456 \
  -e SIREN_IP_ADDRESS=siren.local \
  -e WEBHOOK_USERNAME=admin \
  -e WEBHOOK_PASSWORD=pass \
  -e WEBHOOK_PORT=5000 \
  dch-s200-web-control
```

`WEBHOOK_PORT` defaults to `9867`.

## Test

This command
```
curl \
 -u admin:pass \
 "http://127.0.0.1:9867/?type=status"
```

Should return:
```
{"status":"OK","message":"Successfully processed","isPlaying":false}
```
