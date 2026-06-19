#!/bin/sh
/usr/bin/flask --app /app/hello.py run --port=5000 --debug &
cd /node_app && yarn run dev &
