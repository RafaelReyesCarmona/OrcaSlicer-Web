FROM ghcr.io/linuxserver/baseimage-selkies:debiantrixie

ENV TITLE="OrcaSlicer" \
    GDK_BACKEND=x11 \
    PIXELFLUX_WAYLAND=false

RUN apt-get update && apt-get install -y --no-install-recommends \
    libegl1 \
    libgl1 \
    libgl1-mesa-dri \
    libgtk-3-0 \
    libwebkit2gtk-4.1-0 \
 && rm -rf /var/lib/apt/lists/*

 COPY OrcaSlicer.AppImage /tmp/OrcaSlicer.AppImage
 RUN chmod +x /tmp/OrcaSlicer.AppImage \
  && cd /opt \
  && /tmp/OrcaSlicer.AppImage --appimage-extract \
  && mv /opt/squashfs-root /opt/orcaslicer \
  && chown -R root:root /opt/orcaslicer \
  && chmod -R a+rX /opt/orcaslicer \
  && chmod +x /opt/orcaslicer/AppRun \
  && rm -f /tmp/OrcaSlicer.AppImage


RUN mkdir -p /defaults
 COPY autostart /defaults/autostart
 RUN chmod 755 /defaults/autostart
