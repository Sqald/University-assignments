# syntax=docker/dockerfile:1
FROM alpine:3
RUN apk add --no-cache figlet
RUN apk add --no-cache --repository=https://dl-cdn.alpinelinux.org/alpine/edge/testing cowsay figlet
ENTRYPOINT ["ash", "-c", "figlet \"$@\" | cowsay -n"]
CMD ["Hello Figlet"]