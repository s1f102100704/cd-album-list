FROM python:3.13

WORKDIR /app
COPY . /app

ENV DJANGO_SETTINGS_MODULE=config.production
RUN pip install -r requirements.txt

RUN python manage.py collectstatic --noinput

EXPOSE 8000

CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:8000", "config.wsgi:application"]