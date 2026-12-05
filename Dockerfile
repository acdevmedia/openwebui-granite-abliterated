# The base tag names the runtime versions and moves with base fixes: rebuild to pick them up.
FROM ghcr.io/acdevmedia/openwebui-base:vllm-0.34.0-owui-0.13.5
LABEL org.opencontainers.image.source="https://github.com/acdevmedia/openwebui-granite-abliterated"
COPY model.yaml /opt/owui/model.yaml
RUN /opt/owui/bin/owui-manifest validate /opt/owui/model.yaml && \
    /opt/owui/bin/owui-manifest vllm-args --check /opt/owui/model.yaml
