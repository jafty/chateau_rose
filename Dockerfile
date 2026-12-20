FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    DJANGO_SETTINGS_MODULE=chateaurose.settings \
    PORT=8000

WORKDIR /app

COPY requirements.txt .

RUN pip install --upgrade pip && pip install -r requirements.txt

COPY . .

RUN python manage.py collectstatic --noinput

EXPOSE 8000

CMD ["/bin/sh", "-c", "python manage.py migrate && exec gunicorn chateaurose.wsgi:application --bind 0.0.0.0:${PORT:-8000} --workers 1 --threads 2 --max-requests 200 --max-requests-jitter 50 --timeout 60 --access-logfile - --error-logfile -"]
