FROM nginx@sha256:de707b1306d43065f013aa76e07e2730dc380dd813e45cfd4d36a3cd54fc195d
COPY deploy/aws/nginx.conf /etc/nginx/nginx.conf
COPY frontend/build/web/ /usr/share/nginx/html/
ENTRYPOINT ["nginx", "-g", "daemon off;"]
