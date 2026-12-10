# SPA Dockerfile — multi-stage (Node → nginx)
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci
COPY . .
RUN npm run build

FROM mcr.microsoft.com/azurelinux/base/nginx:1.30.6-2-azl3.0.20261120
RUN version="$(rpm -q --qf '%{VERSION}-%{RELEASE}' nginx)" \
    && printf '%s\n%s\n' 1.30.6-2 "$version" | sort -V -c \
    && nginx -v \
    && cp /etc/nginx/mime.types.default /etc/nginx/mime.types \
    && ln -sf /dev/stdout /var/log/nginx/access.log \
    && ln -sf /dev/stderr /var/log/nginx/error.log
COPY nginx.conf /etc/nginx/default.conf.template
COPY nginx-entrypoint.sh /usr/local/bin/nginx-entrypoint.sh
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
ENTRYPOINT ["/bin/bash", "/usr/local/bin/nginx-entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]
