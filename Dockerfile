
FROM python:3.11-slim AS builder

WORKDIR /build

# Update build tools to secure versions
RUN python -m pip install --no-cache-dir --upgrade setuptools wheel

COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.11-slim

WORKDIR /app

# Update tools in the final image too
RUN python -m pip install --no-cache-dir --upgrade setuptools wheel \
    && useradd -m -u 10001 appuser

COPY --from=builder /install /usr/local
COPY app.py .

USER appuser

EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health', timeout=3)"]

CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]
