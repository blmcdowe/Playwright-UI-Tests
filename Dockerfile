FROM python:3.11-slim

WORKDIR /app

# Install system deps first (Playwright needs these)
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Copy only requirements first (for caching)
COPY requirements.txt .

# Install Python deps
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

# Install Playwright browsers
RUN playwright install chromium --with-deps

# Copy the rest of the project
COPY . .

# Default command
CMD ["pytest", "-s", "docker_test9_test.py"]