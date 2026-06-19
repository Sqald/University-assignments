# syntax=docker/dockerfile:1
FROM python:3-alpine
WORKDIR /app
RUN pip install --break-system-packages Flask requests redis pymysql
COPY ./python/. .
ENV FLASK_DEBUG=1
ENTRYPOINT ["flask"]
CMD ["--app", "hello", "run", "--host=0.0.0.0"]
EXPOSE 5000
