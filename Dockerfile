FROM python:3.11-slim AS builder
WORKDIR /app
COPY setup.py ./
COPY main.py ./
RUN pip install --no-cache-dir --user .

FROM python:3.11-slim
ENV PYTHONUNBUFFERED=1
WORKDIR /app
RUN useradd -u 1001 -m nonroot
COPY --from=builder /root/.local /home/nonroot/.local
COPY main.py ./
ENV PATH=/home/nonroot/.local/bin:$PATH
EXPOSE 8080
USER nonroot
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "main:app"]