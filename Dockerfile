FROM nginx:stable-alpine

# łatki bezpieczeństwa Alpine, które nie trafiły jeszcze do obrazu bazowego
RUN apk upgrade --no-cache

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY html/ /usr/share/nginx/html/

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
