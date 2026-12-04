FROM alpine:latest

# Добавляем openrc и создаем папку /etc/init.d, чтобы установщик 3x-ui не падал
RUN apk add --no-cache bash curl nginx tzdata openrc
RUN mkdir -p /etc/init.d

# Устанавливаем 3x-ui
RUN bash -c "$(curl -L https://raw.githubusercontent.com/mhsanaei/3x-ui/master/install.sh)" <<< "y"

# Меняем путь панели на /managepanel
RUN sed -i 's/webBasePath=""/webBasePath="\/managepanel"/g' /etc/x-ui/x-ui.db || true

# Копируем конфиги
COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080
CMD ["/start.sh"]
