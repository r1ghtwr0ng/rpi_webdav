FROM alpine:latest

LABEL maintainer=" rightwrong@protonmail.com"
LABEL description="Lighttpd WebDAV server (with basic auth) for Alpine"

# Install lighttpd + required modules
RUN apk add --no-cache \
    lighttpd \
    lighttpd-mod_auth \
    lighttpd-mod_webdav \
    openssl \
    && mkdir -p /var/run/lighttpd \
    && mkdir -p /etc/lighttpd/conf.d \
    && mkdir -p /www/dav

# Copy configs + entrypoint
COPY lighttpd.conf /etc/lighttpd/lighttpd.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod 500 /entrypoint.sh

# Expose webdav dir as a mount
# User must mount: -v ./webdav.user:/config/webdav.user:ro
RUN mkdir -p /config

EXPOSE 80

CMD ["/entrypoint.sh"]
