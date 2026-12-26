# jellyfin-amd - Docker mod for Jellyfin

This mod adds the Mesa Rusticl OpenCL runtime (`mesa-opencl-icd`) needed for hardware tone mapping via OpenCL on AMD GPUs to the LinuxServer Jellyfin container (`latest` tag). It also makes `jellyfin-ffmpeg` use the distro's libdrm instead of its bundled older copy, which Rusticl needs.

This is a fork of [linuxserver/docker-mods](https://github.com/linuxserver/docker-mods) branch `jellyfin-amd`, updated for Ubuntu 26.04 based Jellyfin images (Mesa 26, Rusticl) and Radeon GPUs like the 780M (gfx1103). The old 2023 setup (ROCm 5.4.1 repo, kisak PPA, `rocm-opencl-runtime`, extra mesa packages) is gone; Ubuntu's Mesa Rusticl is used instead.

To enable, add the following to the Jellyfin container:

- Device mapping for `/dev/dri` (Rusticl uses the render node; `/dev/kfd` is optional and no longer required):
  - docker-compose:
    ```yaml
        devices:
          - /dev/dri:/dev/dri
    ```
  - docker cli
    ```sh
    --device /dev/dri:/dev/dri
    ```
- Environment variables:
  - `DOCKER_MODS=ghcr.io/edivad1999/docker-mods:jellyfin-amd`
  - `RUSTICL_ENABLE=radeonsi` (required: without it Rusticl lists no OpenCL device)
  - docker-compose:
    ```yaml
        environment:
          - DOCKER_MODS=ghcr.io/edivad1999/docker-mods:jellyfin-amd
          - RUSTICL_ENABLE=radeonsi
    ```
  - docker cli
    ```sh
    -e DOCKER_MODS=ghcr.io/edivad1999/docker-mods:jellyfin-amd \
    -e RUSTICL_ENABLE=radeonsi
    ```

If adding multiple mods, enter them in an array separated by `|`, such as `DOCKER_MODS=ghcr.io/edivad1999/docker-mods:jellyfin-amd|linuxserver/mods:jellyfin-mod2`

The mod is applied on container start: it appends `mesa-opencl-icd` to `/mod-repo-packages-to-install.list` (LinuxServer's package-install init installs it before Jellyfin starts), and removes the bundled `libdrm*.so*` from `/usr/lib/jellyfin-ffmpeg/lib` so both ffmpeg and Rusticl load the system libdrm.

## Settings in Jellyfin
Under server administration in `Server > Playback` the `Hardware acceleration` can be set to `Video Acceleration API (VAAPI)` and the `VA API Device` has to be set to `/dev/dri/renderD128`.
