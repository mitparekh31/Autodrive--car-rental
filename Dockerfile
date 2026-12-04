FROM python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /app/data /app/media

EXPOSE 8000

CMD ["sh", "-c", "python manage.py migrate --noinput && python seed_fleet.py && python manage.py runserver 0.0.0.0:8000"]
