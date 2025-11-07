FROM python:3.10-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy code and model
COPY . .

# Expose port expected by many hosts
ENV PORT 8080
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "predict:app", "--workers", "1", "--threads", "4"]
