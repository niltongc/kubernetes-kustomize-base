FROM nginx:alpine

RUN apk add --no-cache bash gettext

RUN rm -rf /usr/share/nginx/html/*

COPY index.html /usr/share/nginx/html/index.html.template

COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80

CMD ["/docker-entrypoint.sh"]