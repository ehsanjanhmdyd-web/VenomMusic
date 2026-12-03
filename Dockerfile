FROM python:3.12-slim

# Python settings
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

# System dependencies
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ffmpeg \
       unzip \
       gcc \
       libc6-dev \
       git \
       curl \
       procps \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Application directory
WORKDIR /app

# Copy project files
COPY . /app/

# Install Deno
ENV DENO_INSTALL=/usr/local/deno

RUN mkdir -p "$DENO_INSTALL" \
    && curl -fsSL https://deno.land/install.sh | sh

ENV PATH="$DENO_INSTALL/bin:$PATH"

# Upgrade pip and install Python dependencies
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Start VenomX
CMD ["python3", "-m", "VenomX"]
