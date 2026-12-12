# OrcaSlicer Web (Post-Processing Preview MOD)

Contenedor Docker (`linux/amd64`) con acceso vía navegador web (basado en **LinuxServer Selkies** sobre Debian Trixie) para probar la modificación de **OrcaSlicer 2.6.0-dev** que permite previsualizar el resultado de los *scripts* de post-procesado en el visor 3D con cualquier impresora (no solo Bambu Lab).

- **Repositorio del mod:** [RafaelReyesCarmona/OrcaSlicer_Post-processing_view](https://github.com/RafaelReyesCarmona/OrcaSlicer_Post-processing_view)

---

## Estructura del repositorio

```text
.
├── compose.yml          # Definición del servicio para Docker Compose
├── Dockerfile           # Construcción de la imagen sobre baseimage-selkies:debiantrixie
├── autostart            # Script de arranque automático de OrcaSlicer en el escritorio virtual
├── OrcaSlicer.AppImage  # Compilación Linux x86_64 del fork (no incluida si se usa imagen precompilada)
└── config/              # Carpeta persistente para perfiles, impresoras y ajustes (se crea al arrancar)
```

---

## Opción 1: Usar la imagen ya montada (recomendado)

Si no quieres compilar ni construir la imagen localmente, puedes descargarla directamente desde **GitHub Container Registry (GHCR)**.

1. Descarga el archivo `compose.yml` de este repositorio o crea una carpeta con el siguiente contenido:

```yaml
services:
  orcaslicer:
    image: ghcr.io/rafaelreyescarmona/orcaslicer-post-processing-web:latest
    platform: linux/amd64
    container_name: orcaslicer-selkies
    environment:
      - PUID=1000
      - PGID=1000
      - TZ=Europe/Madrid
      # Opcional: habilitar usuario y contraseña de acceso web
      # - CUSTOM_USER=admin
      # - PASSWORD=cambiar_esta_clave
    shm_size: "1gb"
    ports:
      - "127.0.0.1:3000:3000"
      - "127.0.0.1:3001:3001"
    # Descomentar en hosts Linux con GPU Intel/AMD para aceleración por hardware:
    # devices:
    #   - /dev/dri:/dev/dri
    volumes:
      - ./config:/config
    restart: unless-stopped
```

2. Levanta el contenedor:

```bash
docker compose up -d
```

3. Abre en tu navegador:
   **`https://localhost:3001`**
   *(Acepta el aviso de certificado autofirmado en el navegador; Selkies requiere HTTPS para habilitar WebCodecs).*

### Actualizar a una nueva versión de la imagen

```bash
docker compose pull
docker compose up -d
docker image prune -f
```

---

## Opción 2: Construir la imagen en local desde este repositorio

Si vas a generar la imagen a partir de tu propio binario `OrcaSlicer.AppImage`:

1. Clona este repositorio y coloca el binario `OrcaSlicer.AppImage` (`x86_64`) en la raíz del proyecto junto a `Dockerfile`, `compose.yml` y `autostart`.
2. Asegura el bloque `build: .` en `compose.yml` y ejecuta:

```bash
docker compose up -d --build
```

3. Accede desde el navegador a **`https://localhost:3001`**.

---

## Notas de uso y seguridad

- **Transferencia de archivos (`.stl`, `.3mf`, `.gcode`):** Puedes arrastrar archivos directamente sobre la ventana del navegador o usar el menú lateral izquierdo de Selkies para subir y descargar ficheros desde `/config/Desktop`.
- **Persistencia:** Todos tus perfiles de impresora, filamentos y *scripts* de post-procesado se guardan en la carpeta local `./config`.
- **Exposición en red:** Por defecto los puertos están enlazados a `127.0.0.1` (solo acceso local). Si vas a acceder desde otro equipo o red externa, define `CUSTOM_USER` y `PASSWORD` en `compose.yml` y colócalo detrás de un *proxy* inverso con certificado válido.

## Licencia

Este proyecto distribuye una compilación derivada de **OrcaSlicer**, sujeta a la licencia **GNU Affero General Public License v3.0 (AGPL-3.0)**.
