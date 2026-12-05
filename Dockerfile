# Base: openwebui-base commit and digest are recorded in base.lock.
FROM ghcr.io/acdevmedia/openwebui-base@sha256:4691639d5716e681b02a9824e13d31b973786564fb6f579ca5081aae4dd8907d
LABEL org.opencontainers.image.source="https://github.com/acdevmedia/openwebui-granite-abliterated"
COPY model.yaml /opt/owui/model.yaml
RUN /opt/owui/bin/owui-manifest validate /opt/owui/model.yaml && \
    /opt/owui/bin/owui-manifest vllm-args --check /opt/owui/model.yaml
