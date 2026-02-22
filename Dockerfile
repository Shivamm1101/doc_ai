# =========================
# 1. Base Python Image
# =========================
FROM python:3.11-slim

# Avoid interactive prompts and Python bytecode
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    DJANGO_SETTINGS_MODULE=backend.settings \
    CHROMA_DISK_PATH=/chroma

# =========================
# 2. Install system dependencies
# =========================
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    curl \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# =========================
# 3. Set work directory
# =========================
WORKDIR /app

# Copy only requirements first for caching
COPY requirements.txt /app/

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy full project
COPY . /app/

# =========================
# 4. Collect static files
# =========================
RUN python manage.py collectstatic --noinput || true

# =========================
# 5. Create Chroma storage directory
# =========================
RUN mkdir -p /chroma

# =========================
# 6. Expose Django port
# =========================
EXPOSE 8000

# =========================
# 7. Start Command (Gunicorn)
# =========================
# Using JSON array syntax for proper signal handling
CMD ["gunicorn", "backend.wsgi:application", "--bind", "0.0.0.0:8000", "--timeout", "200", "--workers", "3", "--threads", "2"]
