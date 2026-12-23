FROM python:3.12-slim

# Pull in OS security updates published since the base image was built.
# Docker caches this layer: build with --pull --no-cache to refresh it.
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY backsweep.py review.html ./

ENTRYPOINT ["python", "/app/backsweep.py"]
CMD ["--help"]
