# syntax=docker/dockerfile:1

FROM scratch

LABEL maintainer="edivad1999"
LABEL org.opencontainers.image.source="https://github.com/edivad1999/docker-mods"
LABEL org.opencontainers.image.description="Docker mod adding Mesa Rusticl OpenCL for AMD tone mapping to LinuxServer Jellyfin"

# copy local files
COPY root/ /
