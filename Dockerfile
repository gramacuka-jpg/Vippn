FROM alpine:latest
RUN apk add --no-cache bash curl nginx tzdata openrc
RUN mkdir -p /etc/init.d
RUN bash -c "$(curl -L https://raw.githubusercontent.com/mhsanaei/3x-ui/master/install.sh)" <<< "y"
RUN sed -i 's/webBasePath=""/webBasePath="\/managepanel"/g' /etc/x-ui/x-ui.db || true
COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 8080
CMD ["/start.sh"]
