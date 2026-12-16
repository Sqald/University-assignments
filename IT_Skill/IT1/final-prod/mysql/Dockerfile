# syntax=docker/dockerfile:1
FROM mysql:8.0
WORKDIR /
COPY ./db.sql /docker-entrypoint-initdb.d/10-db.sql
ENV FLASK_DEBUG=1