FROM python:3.9-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

RUN mkdir -p static

COPY app/main_11.py .
COPY app/static/index13.html ./static/

EXPOSE 5000

CMD ["python", "main_11.py"]