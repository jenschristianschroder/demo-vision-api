#!/bin/bash
set -e

config=$(< /etc/nginx/default.conf.template)
if [[ ${API_BACKEND_URL+x} ]]; then
    config=${config//'${API_BACKEND_URL}'/"$API_BACKEND_URL"}
fi
printf '%s\n' "$config" > /etc/nginx/nginx.conf.default
exec "$@"
