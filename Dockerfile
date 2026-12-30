
FROM FROM python:invalid-version

WORKDIR /app

COPY app.py .

CMD ["python", "app.py"]
