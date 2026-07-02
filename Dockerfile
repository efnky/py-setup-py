FROM python:3.12-slim AS builder
WORKDIR /app
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
COPY setup.py ./
RUN pip install --no-cache-dir .

FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1
ENV PATH="/opt/venv/bin:$PATH"
WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
COPY main.py ./
EXPOSE 8080
USER 1001
CMD ["gunicorn", "main:app", "--bind", "0.0.0.0:8080"]