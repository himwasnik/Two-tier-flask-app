FROM python:3.9-slim

WORKDIR /app

# Copy requirements first to leverage Docker cache
COPY app/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copy the entire app directory
COPY app/ .

EXPOSE 5000

CMD ["python", "app.py"]