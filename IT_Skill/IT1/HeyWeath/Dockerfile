# syntax=docker/dockerfile:1
FROM ubuntu:24.04
WORKDIR /weather/
RUN apt-get update && apt-get install -y python3 wget unzip python3-requests
RUN wget http://play.cabocha.net/py.zip
RUN unzip py.zip
WORKDIR /weather/py
ENTRYPOINT ["/bin/bash", "-c", "python3 getWeather.py \"$@\"", "--"]
CMD ["1000014"]