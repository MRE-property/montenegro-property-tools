# Montenegro Property Tools — static site served by nginx
# https://montenegroestates.com
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="Montenegro Property Tools"
LABEL org.opencontainers.image.description="Free offline calculators for buying & renting property in Montenegro (transfer tax, notary fees, rental yield). By Montenegro Estates."
LABEL org.opencontainers.image.url="https://montenegroestates.com"
LABEL org.opencontainers.image.source="https://montenegroestates.com"
LABEL org.opencontainers.image.authors="Montenegro Estates (Absolute Estate EU)"
LABEL org.opencontainers.image.licenses="MIT"

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -q -O /dev/null http://localhost/ || exit 1
