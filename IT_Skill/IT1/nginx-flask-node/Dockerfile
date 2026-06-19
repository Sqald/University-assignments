# syntax=docker/dockerfile:1
FROM nginx:alpine

RUN apk --update-cache add python3 python3-dev py3-pip nodejs npm yarn
RUN pip install Flask requests --break-system-packages 

COPY ./5000-run-flask.sh /docker-entrypoint.d/5000-run-flask.sh
COPY ./nginx-default.conf /etc/nginx/conf.d/default.conf
COPY ./app_flask/. /app

RUN chmod +x /docker-entrypoint.d/5000-run-flask.sh

WORKDIR /node_app
COPY ./app/. .
RUN yarn install
EXPOSE 80