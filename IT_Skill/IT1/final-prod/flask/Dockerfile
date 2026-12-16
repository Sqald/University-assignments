# syntax=docker/dockerfile:1
FROM python:3-alpine
WORKDIR /app
RUN pip install --break-system-packages Flask pymysql cryptography
COPY ./python/. .
ENV FLASK_DEBUG=1
ENTRYPOINT ["flask"]
CMD ["--app", "webprod", "run", "--host=0.0.0.0"]
EXPOSE 5000
