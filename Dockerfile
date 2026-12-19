# Static site served by Caddy (used for Railway deploys)
FROM caddy:2-alpine
COPY . /srv
EXPOSE 8080
CMD caddy file-server --root /srv --listen :${PORT:-8080}
