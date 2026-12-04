#!/bin/sh
set -eu

template=/etc/nginx/nginx.conf.default.template
config=/etc/nginx/nginx.conf.default

if [ "${API_BACKEND_URL+x}" ]; then
    while IFS= read -r line || [ -n "$line" ]; do
        while :; do
            case "$line" in
                *'${API_BACKEND_URL}'*)
                    printf '%s%s' "${line%%'${API_BACKEND_URL}'*}" "$API_BACKEND_URL"
                    line=${line#*'${API_BACKEND_URL}'}
                    ;;
                *)
                    printf '%s\n' "$line"
                    break
                    ;;
            esac
        done
    done < "$template" > "$config"
else
    cp "$template" "$config"
fi

exec "$@"
