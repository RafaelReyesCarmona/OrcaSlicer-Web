# OrcaSlicer Web (Post-Processing Preview MOD)

## Guía para mantener y publicar nuevas versiones de la imagen

Cuando se publique una nueva compilación en [RafaelReyesCarmona/OrcaSlicer_Post-processing_view](https://github.com/RafaelReyesCarmona/OrcaSlicer_Post-processing_view):

### 1. Autenticarse en GitHub Container Registry (GHCR)

Crea un *Personal Access Token (classic)* en GitHub con el permiso **`write:packages`** e inicia sesión:

```bash
export CR_PAT=TU_TOKEN_DE_GITHUB
echo \$CR_PAT | docker login ghcr.io -u RafaelReyesCarmona --password-stdin
```

*(En PowerShell de Windows)*:
```powershell
\$env:CR_PAT = "TU_TOKEN_DE_GITHUB"
echo \$env:CR_PAT | docker login ghcr.io -u RafaelReyesCarmona --password-stdin
```

### 2. Construir y etiquetar la nueva versión

Sustituye el archivo `OrcaSlicer.AppImage` por la nueva compilación y ejecuta el *build* etiquetando tanto la versión concreta como `latest`:

```bash
docker build --no-cache --platform linux/amd64 \
  -t ghcr.io/rafaelreyescarmona/orcaslicer-post-processing-web:2.6.0-dev \
  -t ghcr.io/rafaelreyescarmona/orcaslicer-post-processing-web:latest .
```

### 3. Publicar en GHCR

```bash
docker push ghcr.io/rafaelreyescarmona/orcaslicer-post-processing-web:2.6.0-dev
docker push ghcr.io/rafaelreyescarmona/orcaslicer-post-processing-web:latest
```

> **Nota sobre visibilidad:** La primera vez que subas el paquete, entra en tu perfil de GitHub -> **Packages** -> `orcaslicer-post-processing-web` -> **Package settings** y cámbialo a **Public** para que cualquiera pueda descargarlo con `docker compose pull` sin iniciar sesión.

---

