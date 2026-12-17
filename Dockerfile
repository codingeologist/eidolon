FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Install the package with the API extra (fastapi, uvicorn, psycopg-pool).
COPY pyproject.toml README.md ./
COPY src ./src
RUN pip install ".[api]"

# The HTML UIs are served from "/" by the app; they are not part of the installed package.
# index.html = default UI, lcars.html = LCARS-themed UI (selected via INDEX_HTML, e.g. in docker-compose.yml).
COPY index.html lcars.html /app/

ENV INDEX_HTML=/app/index.html \
    HOST=0.0.0.0 \
    PORT=8000

RUN useradd --system --no-create-home app
USER app

EXPOSE 8000
CMD ["eidolon-api"]
