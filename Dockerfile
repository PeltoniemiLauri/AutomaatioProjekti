FROM nginx:stable-alpine

ARG COMMIT_SHA=local

COPY index.html /usr/share/nginx/html/index.html

RUN printf '%s\n' "$COMMIT_SHA" > /usr/share/nginx/html/version.txt

EXPOSE 80