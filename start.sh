#!/bin/bash
sed -i "s|\$PORT|8080|g" /etc/nginx/nginx.conf.template
cp /etc/nginx/nginx.conf.template /etc/nginx/nginx.conf
x-ui &
nginx -g "daemon off;"
