FROM ghcr.io/hugomods/hugo:exts AS builder

WORKDIR /src
COPY . /src
RUN rm -rf public && hugo --minify

FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /src/public /usr/share/nginx/html
EXPOSE 80
