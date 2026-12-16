FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY nginx.conf /etc/nginx/conf.d/default.conf
# .dockerignore admits media and nginx.conf only. Leave files owned by root
# and reject symlinks that might point outside the web root.
COPY . /usr/share/nginx/html/
RUN cd /usr/share/nginx/html \
    && rm nginx.conf \
    && test -z "$(find . -type l)" \
    && test -n "$(find . -type f)"

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/health || exit 1
