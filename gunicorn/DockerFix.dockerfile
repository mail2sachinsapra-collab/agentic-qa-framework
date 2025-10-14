FROM python:3.13
WORKDIR /app
COPY . .
RUN pip install gunicorn flask
CMD ["gunicorn", "app:app", "--bind", "0.0.0.0:8000"]