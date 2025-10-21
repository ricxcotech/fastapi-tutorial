FROM python:3.11-slim

# Keep image small and install build deps only when needed
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /usr/src/app

# Install runtime dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Ensure Python can import from the project root
ENV PYTHONPATH=/usr/src/app

# Expose port
EXPOSE 8000

# Default command - run uvicorn serving the FastAPI app in app/main.py
# We use module path 'app.main:app' which is the common pattern when the
# application package is in the 'app' folder.
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
