#!/bin/sh
set -eu

image=${1:?Pass the built SPA image name}
url='http://backend:3001/path?a=1&b=$value'
config=$(docker run --rm -e "API_BACKEND_URL=$url" "$image" /bin/cat /etc/nginx/nginx.conf.default)
printf '%s\n' "$config" | grep -F "proxy_pass $url;" >/dev/null
printf '%s\n' "$config" | grep -F 'try_files $uri $uri/ /index.html;' >/dev/null

config=$(docker run --rm "$image" /bin/cat /etc/nginx/nginx.conf.default)
printf '%s\n' "$config" | grep -F 'proxy_pass ${API_BACKEND_URL};' >/dev/null

config=$(docker run --rm -e API_BACKEND_URL= "$image" /bin/cat /etc/nginx/nginx.conf.default)
printf '%s\n' "$config" | grep -F 'proxy_pass ;' >/dev/null
