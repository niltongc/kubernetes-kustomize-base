#!/usr/bin/env bash
set -e

: "${ENVIRONMENT:=dev}"
: "${ENVIRONMENT_LOWER:=${ENVIRONMENT,,}}"
: "${POD_NAME:=unknown-pod}"

envsubst '${POD_NAME} ${ENVIRONMENT} ${ENVIRONMENT_LOWER}' \
  < /usr/share/nginx/html/index.html.template \
  > /usr/share/nginx/html/index.html

exec nginx -g 'daemon off;'