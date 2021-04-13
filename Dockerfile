FROM registry.digg.se:5051/digg/mkdocs AS builder

WORKDIR /mkdocs

COPY . .

RUN python3 -m mkdocs build --site-dir /tmp/dist/ --config-file mkdocs.yml


FROM registry.digg.se:5051/digg/nginx

COPY --from=builder --chown=1001 /tmp/dist/ .
