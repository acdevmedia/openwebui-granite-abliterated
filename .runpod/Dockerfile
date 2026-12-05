# Hub builds use the release image.
FROM ghcr.io/acdevmedia/openwebui-granite-abliterated:4.1
COPY .runpod/handler.py /opt/owui/scripts/handler.py
ENV PORT=8081 PORT_HEALTH=8082
EXPOSE 8081 8082
