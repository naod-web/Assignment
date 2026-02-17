FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Optional: add these flags for better import handling in nested structure
CMD ["python", "-m", "pytest", "--import-mode=importlib", "--rootdir=/app", "-v"]