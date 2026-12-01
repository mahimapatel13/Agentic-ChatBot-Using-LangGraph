FROM python:3.11-slim

# Prevent Python cache files and enable immediate container logs
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
    PIP_NO_CACHE_DIR=1


WORKDIR /app

# build-essential supports packages that require compilation
# libgompl is commonly required by faiss-cpu
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# copy requirements first for Docker build caching
COPY requirements.txt .

# Install Python Dependencies
RUN python -m pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy the complete project
COPY . .

EXPOSE 8501

CMD ["streamlit", "run", "app.py", \
        "--server.port=8501", \
        "--server.address=0.0.0.0", \
        "--server.headless=true", \
        "--server.gatherUsageStats=false"]