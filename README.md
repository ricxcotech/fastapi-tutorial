# FastAPI app (dockerised)

This repository contains a small FastAPI application and Docker configuration to build and run it using Docker Compose.

Usage

Build and run (detached):

```bash
# from the repo root
docker compose up --build -d

# view logs
docker compose logs -f api

# stop
docker compose down
```

The app will be available at http://localhost:8000/ and the OpenAPI docs at http://localhost:8000/docs

Development

The provided `docker-compose.yml` mounts the project directory into the container for easier development. If you prefer to run without the mount (production-like), remove the `volumes` entry from the `api` service.
