# theoffice.cat

Personal CV and website for **Raúl Gilabert Gámez** ([https://theoffice.cat](https://theoffice.cat)), built with Hugo (`CA` default at `/`, `ES` at `/es/`, `EN` at `/en/`) and served via Nginx in Docker.

## Editing Content

- **CV entries**: Edit `data/cv_ca.yaml`, `data/cv_es.yaml`, and `data/cv_en.yaml`.
- **Posts**: Add `.ca.md`, `.es.md`, or `.en.md` files under `content/posts/`.

## Local Preview & Docker Build

```bash
# Local Hugo server (optional, if Hugo is installed)
hugo server -D

# Build and run with Docker
docker build -t theofficecat-hugo .
docker run --rm -p 8080:80 theofficecat-hugo
```
