FROM alpine:3.18

RUN apk update && apk add --no-cache \
    texlive-full \
    imagemagick \
    bash \
    font-noto-emoji \
    rsvg-convert

WORKDIR /proposal
