FROM python:3.14-slim
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*
RUN useradd --create-home appuser
COPY app.py /app/app.py
USER appuser
CMD ["python", "/app/app.py"]
