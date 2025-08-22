#!/bin/sh
set -e

# Ensure all necessary dirs exist
mkdir -p /www/dav /tmp

# Start lighttpd
exec lighttpd -D -f /etc/lighttpd/lighttpd.conf
